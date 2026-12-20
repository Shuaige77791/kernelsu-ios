# KernelSU for iOS — UI-only Port (非官方)

A non-official, **UI-only** SwiftUI port of the [KernelSU](https://github.com/tiann/KernelSU) Manager
for iPhone/iPad. It replicates the look and layout of KernelSU Manager (Material 3 / Miuix style,
Chinese UI) with **local mock data** — there is **no root, no kernel module, no real su/log access**.
For demonstration / enjoyment only.

## 说明

- 基于 `tiann/KernelSU`（GPL-3.0）的界面与文案重写为 SwiftUI；仅复刻界面，不含任何 root / 内核功能。
- 所有页面数据（超级用户列表、模块列表、SU 日志、系统信息）均为本地模拟。
- 支持 iOS 16 及以上；自动适配浅色 / 深色模式。
- 页面：主页、超级用户、模块（含详情弹层）、设置、SU 日志、关于。

## 构建

仓库自带 GitHub Actions workflow（`.github/workflows/build.yml`），在 macOS runner 上：

1. `brew install xcodegen`
2. `xcodegen generate`（由 `project.yml` 生成 `KernelSUiOS.xcodeproj`）
3. `xcodebuild ... CODE_SIGNING_ALLOWED=NO build`
4. 打包 `Payload/KernelSUiOS.app` 为未签名 `KernelSU-iOS-unsigned.ipa` 并作为 artifact 上传。

本地 macOS 上也可以直接 `xcodegen generate && open KernelSUiOS.xcodeproj` 后自行签名运行。

## 签名安装

生成的 IPA 为未签名包，需要用 Impactor / AltStore / SideStore 等工具用个人 Apple ID 重签后安装。

## License

GPL-3.0-or-later（与上游 KernelSU 一致，见 `LICENSE`）。
