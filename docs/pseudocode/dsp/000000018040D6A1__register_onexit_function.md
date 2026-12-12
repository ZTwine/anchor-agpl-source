# _register_onexit_function

- **地址**：`0x18040d6a1`
- **大小**：6 字节
- **模块**：DspEngine

---

```c
// attributes: thunk
int __cdecl register_onexit_function(_onexit_table_t *Table, _onexit_t Function)
{
  return _register_onexit_function(Table, Function);
}
```
