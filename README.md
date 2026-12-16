# StockGuard (C++)

原 StockGuard C# WinForms 工程的原生 Windows C++ 改写版。使用 Win32、Common Controls 和 WinHTTP，不依赖 .NET 运行时或第三方库。

## 功能

- 股票代码、持仓成本、买入日期录入与编辑；删除持仓。
- 东方财富公开接口获取实时报价和前复权日 K 线。
- 5 秒行情刷新；日线启动/手动刷新/超过 20 分钟时刷新。
- 成本 -3%、持仓最高价 -2%、最高收盘 -2%、MA5 和 MA10 监控阈值。
- 正常、关注、预警状态与盈亏显示；保留最近有效报价。
- JSON 持仓/设置保存在 `%LOCALAPPDATA%\StockGuard`。
- 窗口置顶、拖动、关闭到托盘、托盘恢复/退出。

行情接口为非官方公开接口，可能延迟、限流或调整；本程序不会连接券商或自动下单。

## Windows 编译

需要 Visual Studio 2022 C++ 桌面开发组件和 CMake。

```powershell
cmake -S . -B build -A x64
cmake --build build --config Release
```

生成文件：`build\Release\StockGuard.exe`。可使用 Visual Studio 的 CMake 打开本目录。

## 注意

版本保留了原项目的行情与计算口径。原 WinForms 表格界面改为原生 Win32 列表窗口；编辑持仓通过“编辑选中”按钮打开简洁输入框。北交所市场识别、除权场景复核等限制与原版一致。
