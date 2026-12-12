# ?cancel_current_task@Concurrency@@YAXXZ_1

- **地址**：`0x18040bf90`
- **大小**：32 字节
- **模块**：DspEngine

---

```c
void __fastcall __noreturn Concurrency::cancel_current_task()
{
  _QWORD pExceptionObject[5]; // [rsp+20h] [rbp-28h] BYREF

  sub_18001A090(a1: pExceptionObject);
  throw (std::bad_alloc *)pExceptionObject;
}
```
