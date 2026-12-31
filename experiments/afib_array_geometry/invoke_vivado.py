"""Give batch Vivado a stable stdin handle under redirected Windows consoles."""
import subprocess
import sys

result=subprocess.run(sys.argv[1:],stdin=subprocess.DEVNULL)
sys.exit(result.returncode)
