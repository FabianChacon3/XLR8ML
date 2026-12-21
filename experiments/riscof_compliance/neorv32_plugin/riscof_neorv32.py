import os
import logging
from concurrent.futures import ThreadPoolExecutor, as_completed
import riscof.utils as utils
from riscof.pluginTemplate import pluginTemplate

logger = logging.getLogger()

class neorv32(pluginTemplate):
    __model__ = "neorv32"
    __version__ = "6232d44c"

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        config = kwargs.get('config')
        self.dut_exe = "/work/neorv32_riscof_tb"
        self.num_jobs = str(config.get('jobs', 1))
        self.pluginpath = os.path.abspath(config['pluginpath'])
        self.isa_spec = os.path.abspath(config['ispec'])
        self.platform_spec = os.path.abspath(config['pspec'])
        self.target_run = 'target_run' in config and config['target_run'] == '1'

    def initialise(self, suite, work_dir, archtest_env):
        self.work_dir = work_dir
        self.objdump_cmd = 'riscv64-unknown-elf-objdump -D {0} > {2};'
        self.compile_cmd = (
            'riscv64-unknown-elf-gcc -march={0} -mabi=ilp32 '
            '-static -mcmodel=medany -fvisibility=hidden -nostdlib -nostartfiles '
            '-T /work/env/link.ld -I /work/env -I ' + archtest_env + ' {1} -o {2} {3}'
        )

    def build(self, isa_yaml, platform_yaml):
        ispec = utils.load_yaml(isa_yaml)['hart0']
        self.xlen = ('64' if 64 in ispec['supported_xlen'] else '32')
        self.isa = 'rv32im_zicsr_zifencei'
        self.compile_cmd = self.compile_cmd + ' -D XLEN=' + self.xlen

    def _run_one(self, testname, testentry):
        test = testentry['test_path']
        test_dir = testentry['work_dir']
        elf = os.path.join(test_dir, 'my.elf')
        sig_file = os.path.join(test_dir, self.name[:-1] + ".signature")
        compile_macros = ' -D' + " -D".join(testentry['macros'])
        cmd = self.compile_cmd.format(testentry['isa'].lower(), test, elf, compile_macros)
        res = utils.shellCommand(cmd).run(cwd=test_dir)
        if res != 0:
            raise RuntimeError(f'Compile failed for {testname} (rc={res})')
        if not self.target_run:
            return
        # Convert ELF -> raw binary -> 32-bit hex lines for GHDL RAM
        bin_file = os.path.join(test_dir, 'mem.bin')
        hex_file = os.path.join(test_dir, 'mem.hex')
        res = utils.shellCommand(f'riscv64-unknown-elf-objcopy -O binary {elf} {bin_file}').run(cwd=test_dir)
        if res != 0:
            raise RuntimeError(f'objcopy failed for {testname} (rc={res})')
        with open(bin_file, 'rb') as bf:
            data = bf.read()
        while len(data) % 4 != 0:
            data += b'\x00'
        with open(hex_file, 'w') as hf:
            for i in range(0, len(data), 4):
                w = int.from_bytes(data[i:i+4], 'little')
                hf.write(f'{w:08x}\n')
        sim_cmd = (
            f'ghdl -r --std=08 --work=work -P/work/ghdl_build neorv32_riscof_tb '
            f'-gMEM_FILE={hex_file} -gSIG_FILE={sig_file} --ieee-asserts=disable --stop-time=20ms'
        )
        res = utils.shellCommand(sim_cmd).run(cwd='/work/ghdl_build')
        if res != 0:
            logger.error(f'GHDL failed for {testname} (rc={res})')
        elif os.path.exists(sig_file):
            # VHDL hwrite emits uppercase hex; Spike emits lowercase hex. RISCOF 1.25.3 compares case-sensitively.
            with open(sig_file, 'r') as sf:
                txt = sf.read().lower()
            with open(sig_file, 'w') as sf:
                sf.write(txt)

    def runTests(self, testList):
        workers = max(1, int(self.num_jobs))
        if workers == 1:
            for testname, testentry in testList.items():
                self._run_one(testname, testentry)
            return
        with ThreadPoolExecutor(max_workers=workers) as ex:
            futs = [ex.submit(self._run_one, tn, te) for tn, te in testList.items()]
            for fut in as_completed(futs):
                fut.result()
