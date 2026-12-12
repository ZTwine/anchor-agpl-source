# `PresetBrowser_getNumRows`

- **地址**：`0x1803f6ef0`
- **大小**：45 字节
- **模块**：ui

**地址**：`0x1803f6ef0`  
**范围**：`0x1803f6ef0` – `0x1803f6f1d`（45 字节）  
**伪代码行数**：4  
**模块**：`ui`  
**说明**：ListBox getNumRows


---

## 伪代码（Hex-Rays）

```c
__int64 __fastcall sub_1803F6EF0(__int64 a1)
{
  return (*(_QWORD *)(a1 + 3496) - *(_QWORD *)(a1 + 3488)) / 48LL;
}
```
