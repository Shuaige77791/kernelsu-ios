import SwiftUI

// MARK: - Mock data models (UI only, no real root functionality)

struct SuperUserApp: Identifiable {
    let id = UUID()
    let name: String
    let package: String
    let symbol: String
    let color: Color
    var granted: Bool
    var custom: Bool = false

    static let mock: [SuperUserApp] = [
        SuperUserApp(name: "Termux", package: "com.termux", symbol: "terminal.fill", color: Color(red: 0.12, green: 0.12, blue: 0.12), granted: true),
        SuperUserApp(name: "MT管理器", package: "bin.mt.plus", symbol: "folder.fill", color: Color(red: 0.20, green: 0.47, blue: 0.87), granted: true, custom: true),
        SuperUserApp(name: "网易云音乐", package: "com.netease.cloudmusic", symbol: "music.note", color: Color(red: 0.86, green: 0.16, blue: 0.18), granted: false),
        SuperUserApp(name: "微信", package: "com.tencent.mm", symbol: "message.fill", color: Color(red: 0.13, green: 0.72, blue: 0.30), granted: false),
        SuperUserApp(name: "蛋仔派对", package: "com.netease.party", symbol: "gamecontroller.fill", color: Color(red: 0.98, green: 0.56, blue: 0.14), granted: false),
        SuperUserApp(name: "酷安", package: "com.coolapk.market", symbol: "star.fill", color: Color(red: 0.62, green: 0.40, blue: 0.90), granted: false)
    ]
}

struct KSUModule: Identifiable {
    let id = UUID()
    let name: String
    var version: String
    let author: String
    let summary: String
    let symbol: String
    let color: Color
    var enabled: Bool
    var hasUpdate: Bool = false

    static let mock: [KSUModule] = [
        KSUModule(name: "Zygisk Next", version: "1.3.2", author: "Dr-TSNG", summary: "为 KernelSU 提供完整的 Zygisk API 支持，让依赖 Zygisk 的模块正常运行。", symbol: "bolt.shield.fill", color: Color(red: 0.20, green: 0.47, blue: 0.87), enabled: true),
        KSUModule(name: "LSPosed (Zygisk)", version: "1.9.3", author: "LSPosed Developers", summary: "基于 Zygisk 的 Xposed 框架实现，修改应用行为而无需修改 APK。", symbol: "wrench.and.screwdriver.fill", color: Color(red: 0.13, green: 0.70, blue: 0.58), enabled: true),
        KSUModule(name: "PlayIntegrityFix", version: "4.3", author: "chiteroman", summary: "修复 Play Integrity 检测，帮助设备通过 BASIC / DEVICE 认证。", symbol: "checkmark.seal.fill", color: Color(red: 0.98, green: 0.56, blue: 0.14), enabled: true, hasUpdate: true),
        KSUModule(name: "Tricky Store", version: "1.4.1", author: "5ec1cff", summary: "提供密钥认证与证书拦截能力，配合 PlayIntegrityFix 使用。", symbol: "key.fill", color: Color(red: 0.91, green: 0.30, blue: 0.24), enabled: true),
        KSUModule(name: "Shamiko", version: "1.2.5", author: "LSPosed", summary: "隐藏 Root 权限，配合 DenyList 使用，对目标应用隐藏模块挂载。", symbol: "eye.slash.fill", color: Color(red: 0.40, green: 0.40, blue: 0.46), enabled: false),
        KSUModule(name: "Systemless Hosts", version: "1.0", author: "KernelSU", summary: "系统无痕修改 hosts 文件，用于广告屏蔽或域名重定向。", symbol: "network", color: Color(red: 0.45, green: 0.32, blue: 0.80), enabled: false)
    ]
}

struct SulogEntry: Identifiable {
    let id = UUID()
    let time: String
    let uid: String
    let app: String
    let type: String
    let detail: String

    static let mock: [SulogEntry] = [
        SulogEntry(time: "09:42:11", uid: "10421", app: "Termux", type: "Root execve", detail: "execve /data/data/com.termux/files/usr/bin/bash uid=0"),
        SulogEntry(time: "09:40:52", uid: "10218", app: "MT管理器", type: "授予 Root", detail: "ioctl: su request granted (pid 22104)"),
        SulogEntry(time: "09:38:27", uid: "10421", app: "Termux", type: "传统 SU", detail: "/system/bin/su -> /system/bin/sh (uid 10421 -> 0)"),
        SulogEntry(time: "09:35:03", uid: "0", app: "kernel", type: "守护进程重启", detail: "ksud daemon restarted, version 3.3.2"),
        SulogEntry(time: "09:31:46", uid: "10377", app: "Termux:Widget", type: "Root execve", detail: "execve /system/bin/id uid=0"),
        SulogEntry(time: "09:28:15", uid: "10218", app: "MT管理器", type: "Root execve", detail: "execve /system/bin/mount uid=0")
    ]
}
