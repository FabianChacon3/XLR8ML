"""Share the simulator lock with the PowerShell launcher on Windows."""
import ctypes
from ctypes import wintypes
from contextlib import contextmanager


@contextmanager
def simulator_lock():
    kernel=ctypes.WinDLL("kernel32",use_last_error=True)
    kernel.CreateMutexW.argtypes=(ctypes.c_void_p,wintypes.BOOL,wintypes.LPCWSTR)
    kernel.CreateMutexW.restype=wintypes.HANDLE
    kernel.WaitForSingleObject.argtypes=(wintypes.HANDLE,wintypes.DWORD)
    kernel.ReleaseMutex.argtypes=(wintypes.HANDLE,)
    kernel.CloseHandle.argtypes=(wintypes.HANDLE,)
    handle=kernel.CreateMutexW(None,False,"Local\\XLR8ML_Geometry_XSim")
    if not handle: raise ctypes.WinError(ctypes.get_last_error())
    try:
        result=kernel.WaitForSingleObject(handle,0xFFFFFFFF)
        if result not in (0,0x80): raise ctypes.WinError(ctypes.get_last_error())
        try: yield
        finally: kernel.ReleaseMutex(handle)
    finally:
        kernel.CloseHandle(handle)
