# __report_gsfailure

- **地址**：`0x18040bcf4`
- **大小**：211 字节
- **模块**：DspEngine

---

```c
void __cdecl __noreturn _report_gsfailure(uintptr_t StackCookie)
{
  DWORD64 retaddr; // [rsp+38h] [rbp+0h]
  DWORD64 v2; // [rsp+40h] [rbp+8h] BYREF

  v2 = StackCookie;
  if ( IsProcessorFeaturePresent(ProcessorFeature: 0x17u) )
    __fastfail(2u);
  capture_previous_context(ContextRecord: &ContextRecord);
  ContextRecord.Rip = retaddr;
  ContextRecord.Rsp = (DWORD64)&v2;
  qword_1836D6DD0 = retaddr;
  ContextRecord.Rcx = v2;
  dword_1836D6DC0 = -1073740791;
  dword_1836D6DC4 = 1;
  dword_1836D6DD8 = 1;
  unk_1836D6DE0 = 2;
  _raise_securityfailure(ExceptionInfo: (struct _EXCEPTION_POINTERS *)&ExceptionInfo);
}
```
