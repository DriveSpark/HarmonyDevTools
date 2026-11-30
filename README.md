# HarmonyDevTools

HarmonyOS 应用内调试工具箱。点悬浮锤子可以查看日志、Crash、CPU、内存和设备信息，也可用标尺、取色器和布局边框检查界面。适用于 API 20 及以上的 Stage 应用。

<p>
  <img src="docs/images/toolbox.png" width="222" alt="工具箱和自定义工具分组">
  <img src="docs/images/environment.png" width="222" alt="自定义按钮打开的环境选择框">
  <img src="docs/images/logs.png" width="222" alt="按关键字筛选当前应用日志">
</p>

## 运行示例

Windows 安装 DevEco Studio 26 和 HarmonyOS SDK 后，在仓库根目录运行以下三条命令。

```powershell
.\build-har.ps1
.\example\build.ps1
.\example\build.ps1 -Release
```

`example` 是独立的应用工程，依赖上一步构建的二进制 HAR。内测包使用 `withTools`，进入首页可见锤子。生产包使用 `default`，应用里只有示例页。可在 DevEco Studio 单独打开 `example`，选择对应产品，同步后运行。[示例工程](./example)

## 接入自己的应用

1. 在工程级 Hvigor 配置中注册华为多目标插件，并给内测产品配置 `withTools` 目标和源码目录。示例启用了 `useNormalizedOHMUrl`。[工程配置](./example/build-profile.json5) · [插件版本](./example/hvigor/hvigor-config.json5) · [插件注册与 release 限制](./example/hvigorfile.ts) · [目标源码目录](./example/entry/build-profile.json5)
2. 把依赖放进模块级 `oh-package.json5` 的 `withToolsTargetDependencies`。本地 HAR 使用 `file:./libs/com.ttxz.devtools-0.0.1.har`，上架 OHPM 后可将值改成 `0.0.1`。[示例依赖](./example/entry/oh-package.json5)
3. 公共页面持有一个 `PageTools`，把前后台、返回键和销毁事件传给它。内测源码挂载工具箱，默认源码绘制空入口。构建使用工程级 `assembleHapSeq`。[公共页面](./example/entry/src/main/ets/pages/Index.ets) · [内测入口](./example/entry/src/withTools/ToolIntegration.ets) · [生产入口](./example/entry/src/main/ToolIntegration.ets) · [华为多目标构建指南](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/ide-customized-multi-targets-and-products-guides/)

## 添加自己的工具

在内测入口用同一个 `DevToolsController` 注册动作。工具箱收起后会执行 `onSelect`，适合打开应用自己的页面或弹窗。

```typescript
tools.register({
  id: 'demo.environment',
  title: '切换环境',
  group: '我的工具',
  onSelect: (): void => { this.chooseEnvironment(); }
});
```

相同 `id` 会替换原按钮。`register()` 返回一个注销函数。可选的 `icon` 接受宿主资源，例如 `$r('app.media.ic_environment')`。示例的环境选择只更新弹窗里的名称，实际切换逻辑由接入方提供。[完整示例](./example/entry/src/withTools/ToolIntegration.ets)

<details>
<summary>维护者发布</summary>

```powershell
node --test "tests/devtools-*.test.cjs"
.\build-har.ps1
ohpm prepublish .\build\outputs\release\com.ttxz.devtools-0.0.1.har
```

在 OpenHarmony 开源中心仓完成发布者配置，将公钥上传到账号，在本机配置发布码和私钥路径。预检通过后，执行 `ohpm publish .\build\outputs\release\com.ttxz.devtools-0.0.1.har`。审核通过后，可在中心仓搜索 `com.ttxz.devtools`。[OpenHarmony 开源中心仓](https://ohpm.openharmony.cn/) · [OHPM 发布说明](https://developer.huawei.com/consumer/cn/doc/harmonyOS-guides/ide-ohpm-publish/)

</details>

[Apache-2.0 许可证](./LICENSE) · [DoKit 图标来源](./devtools/src/main/resources/rawfile/devtools_artwork.txt) · [版本记录](./devtools/CHANGELOG.md)
