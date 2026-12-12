# capture_current_context

- **地址**：`0x18040be7c`
- **大小**：112 字节
- **模块**：dsp

---

```c
struct _IMAGE_RUNTIME_FUNCTION_ENTRY *__fastcall capture_current_context(PCONTEXT ContextRecord)
{
  ULONG64 Rip; // rdi
  struct _IMAGE_RUNTIME_FUNCTION_ENTRY *result; // rax
  unsigned __int64 ImageBase; // [rsp+50h] [rbp+8h] BYREF
  unsigned __int64 EstablisherFrame; // [rsp+58h] [rbp+10h] BYREF
  PVOID HandlerData; // [rsp+60h] [rbp+18h] BYREF

  RtlCaptureContext(ContextRecord);
  Rip = ContextRecord->Rip;
  result = RtlLookupFunctionEntry(ControlPc: Rip, &ImageBase, HistoryTable: nullptr);
  if ( result != nullptr )
    return (struct _IMAGE_RUNTIME_FUNCTION_ENTRY *)RtlVirtualUnwind(
                                                     HandlerType: 0,
                                                     ImageBase,
                                                     ControlPc: Rip,
                                                     FunctionEntry: result,
                                                     ContextRecord,
                                                     &HandlerData,
                                                     &EstablisherFrame,
                                                     ContextPointers: nullptr);
  return result;
}
```
