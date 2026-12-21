import os
import logging
from concurrent.futures import ThreadPoolExecutor, as_completed
import riscof.utils as utils
from riscof.pluginTemplate import pluginTemplate

logger = logging.getLogger()

class spike(pluginTemplate):
    __model__ = "spike"
    __version__ = "1.1.1-dev"

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        config = kwargs.get('config')
        self.num_jobs = str(config.get('jobs', 1))
        self.pluginpath = os.path.abspath(config['pluginpath'])
        self.isa_spec = os.path.abspath(config['ispec'])
        self.platform_spec = os.path.abspath(config['pspec'])

    def initialise(self, suite, work_dir, archtest_env):
        self.work_dir = work_dir
        self.compile_cmd = (
            'riscv64-unknown-elf-gcc -march={0} -mabi=ilp32 '
            '-static -mcmodel=medany -fvisibility=hidden -nostdlib -nostartfiles '
            '-T /work/env/link.ld -I /work/spike_plugin/env -I ' + archtest_env + ' {1} -o {2} {3}'
        )

    def build(self, isa_yaml, platform_yaml):
        ispec = utils.load_yaml(isa_yaml)['hart0']
        self.xlen = ('64' if 64 in ispec['supported_xlen'] else '32')
        self.compile_cmd = self.compile_cmd + ' -D XLEN=' + self.xlen

    def _run_one(self, testname, testentry):
        test = testentry['test_path']
        test_dir = testentry['work_dir']
        elf = os.path.join(test_dir, 'ref.elf')
        sig_file = os.path.join(test_dir, self.name[:-1] + ".signature")
        compile_macros = ' -D' + " -D".join(testentry['macros'])
        cmd = self.compile_cmd.format(testentry['isa'].lower(), test, elf, compile_macros)
        res = utils.shellCommand(cmd).run(cwd=test_dir)
        if res != 0:
            raise RuntimeError(f'Spike compile failed for {testname} (rc={res})')
        spike_cmd = (
            f'spike --isa=rv32im_zicsr_zifencei '
            f'+signature={sig_file} +signature-granularity=4 {elf}'
        )
        res = utils.shellCommand(spike_cmd).run(cwd=test_dir)
        if res != 0:
            raise RuntimeError(f'Spike run failed for {testname} (rc={res})')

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
