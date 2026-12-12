# __raise_securityfailure

- **地址**：`0x18040bcc0`
- **大小**：52 字节
- **模块**：DspEngine

---

```c
BOOL __fastcall _raise_securityfailure(struct _EXCEPTION_POINTERS *ExceptionInfo)
{
  HANDLE CurrentProcess; // rax

  SetUnhandledExceptionFilter(lpTopLevelExceptionFilter: nullptr);
  UnhandledExceptionFilter(ExceptionInfo);
  CurrentProcess = GetCurrentProcess();
  return TerminateProcess(hProcess: CurrentProcess, uExitCode: 0xC0000409);
}
```
