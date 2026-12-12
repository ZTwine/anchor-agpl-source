# __report_securityfailure

- **地址**：`0x18040bddc`
- **大小**：157 字节
- **模块**：dsp

---

```c
void __fastcall __noreturn _report_securityfailure(unsigned int a1)
{
  DWORD64 retaddr; // [rsp+28h] [rbp+0h]
  unsigned int v2; // [rsp+30h] [rbp+8h] BYREF

  v2 = a1;
  if ( IsProcessorFeaturePresent(ProcessorFeature: 0x17u) )
    __fastfail(v2);
  capture_current_context(ContextRecord: &ContextRecord);
  ContextRecord.Rip = retaddr;
  ContextRecord.Rsp = (DWORD64)&v2;
  qword_1836D6DD0 = retaddr;
  dword_1836D6DC0 = -1073740791;
  dword_1836D6DC4 = 1;
  dword_1836D6DD8 = 1;
  unk_1836D6DE0 = v2;
  _raise_securityfailure(ExceptionInfo: (struct _EXCEPTION_POINTERS *)&ExceptionInfo);
}
```
