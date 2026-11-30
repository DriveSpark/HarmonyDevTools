# HarmonyDevTools

HarmonyOS 应用内调试工具箱。点悬浮锤子可以查看日志、Crash、CPU、内存和设备信息，也可用标尺、取色器和布局边框检查界面。适用于 API 20 及以上的 Stage 应用。

<p>
  <img src="https://raw.githubusercontent.com/DriveSpark/HarmonyDevTools/main/docs/images/toolbox.png" width="222" alt="工具箱和自定义工具分组">
  <img src="https://raw.githubusercontent.com/DriveSpark/HarmonyDevTools/main/docs/images/environment.png" width="222" alt="自定义按钮打开的环境选择框">
  <img src="https://raw.githubusercontent.com/DriveSpark/HarmonyDevTools/main/docs/images/logs.png" width="222" alt="按关键字筛选当前应用日志">
</p>

## 从中心仓安装

只打内测包的独立模块可以在模块目录运行以下命令。

```shell
ohpm install com.ttxz.devtools
```

如果内测包和生产包共用一个模块，请直接按下节配置 `withToolsTargetDependencies`，将依赖限定在内测目标。

## 只在内测包接入

1. 在应用工程注册华为多目标构建插件 `@ohos/hvigor-multi-target-package-plugin`，创建内测产品和目标 `withTools`，并将该目标的 `sourceRoots` 指向 `./src/withTools`。启用 `useNormalizedOHMUrl`。[完整可构建示例](https://github.com/DriveSpark/HarmonyDevTools/tree/main/example) · [华为多目标构建指南](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/ide-customized-multi-targets-and-products-guides/)
2. 在模块级 `entry/oh-package.json5` 添加以下依赖。本地接入时，把版本值改成 `file:./libs/com.ttxz.devtools-0.0.1.har`。

```json5
{
  "withToolsTargetDependencies": {
    "com.ttxz.devtools": "0.0.1"
  }
}
```

3. 公共页面通过 `entry/ToolIntegration` 挂载入口。在内测源码中创建控制器、传递前后台状态并处理返回键。默认源码提供空入口。执行 `ohpm install --all`，使用工程级 `assembleHapSeq` 分别构建 `withTools/debug` 和 `default/release`。生产包会排除工具箱的代码、图片和 HiLog 原生库。[公共页面](https://github.com/DriveSpark/HarmonyDevTools/blob/main/example/entry/src/main/ets/pages/Index.ets) · [完整内测入口](https://github.com/DriveSpark/HarmonyDevTools/blob/main/example/entry/src/withTools/ToolIntegration.ets) · [生产入口](https://github.com/DriveSpark/HarmonyDevTools/blob/main/example/entry/src/main/ToolIntegration.ets)

## 添加自定义按钮

在内测入口把动作注册到挂载 `DevToolsOverlay` 的同一个控制器。比如「我的工具 → 切换环境」可以打开宿主自己的环境选择页。

```typescript
tools.register({
  id: 'demo.environment',
  title: '切换环境',
  group: '我的工具',
  onSelect: (): void => { this.chooseEnvironment(); }
});
```

`id` 标识工具，`title` 和 `group` 决定显示名称与分组，`onSelect` 在面板收起后执行。传入 `icon: $r('app.media.ic_environment')` 可使用自己的图标。重复注册相同 `id` 会更新按钮。调用 `register()` 返回的函数可单独移除。页面销毁时调用 `tools.dispose()`。

需要采集应用日志时，在内测入口传入 `captureHiLog: true`。内置工具的顺序和显隐可在「更多 → 功能管理」中调整。

[Apache-2.0 许可证](https://github.com/DriveSpark/HarmonyDevTools/blob/main/LICENSE) · [DoKit 图标清单](https://github.com/DriveSpark/HarmonyDevTools/blob/main/devtools/src/main/resources/rawfile/devtools_artwork.txt) · [版本记录](https://github.com/DriveSpark/HarmonyDevTools/blob/main/devtools/CHANGELOG.md)
