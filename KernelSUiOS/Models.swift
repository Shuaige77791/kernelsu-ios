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
    var version: String = "1.0.0 (1)"
    var profileMode: Int = 0        // 0 默认, 1 模板, 2 自定义
    var namespace: Int = 0          // 0 继承, 1 全局, 2 独立
    var umountModules: Bool = false
    var groups: String = "无"
    var flags: String = "无"
    var capabilities: String = "无"
    var selinux: String = "u:r:untrusted_app:s0"

    static let mock: [SuperUserApp] = [
        SuperUserApp(name: "Termux", package: "com.termux", symbol: "terminal.fill", color: Color(red: 0.12, green: 0.12, blue: 0.12), granted: true, version: "0.118.1 (118)", umountModules: true, selinux: "u:r:su:s0"),
        SuperUserApp(name: "MT管理器", package: "bin.mt.plus", symbol: "folder.fill", color: Color(red: 0.20, green: 0.47, blue: 0.87), granted: true, custom: true, version: "2.17.0 (230101)", profileMode: 2, namespace: 2, selinux: "u:r:su:s0"),
        SuperUserApp(name: "网易云音乐", package: "com.netease.cloudmusic", symbol: "music.note", color: Color(red: 0.86, green: 0.16, blue: 0.18), granted: false, version: "9.2.10 (90210)"),
        SuperUserApp(name: "微信", package: "com.tencent.mm", symbol: "message.fill", color: Color(red: 0.13, green: 0.72, blue: 0.30), granted: false, version: "8.0.62 (3020)"),
        SuperUserApp(name: "蛋仔派对", package: "com.netease.party", symbol: "gamecontroller.fill", color: Color(red: 0.98, green: 0.56, blue: 0.14), granted: false, version: "1.0.210 (210)"),
        SuperUserApp(name: "酷安", package: "com.coolapk.market", symbol: "star.fill", color: Color(red: 0.62, green: 0.40, blue: 0.90), granted: false, version: "14.5.0 (14500)")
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
    var isMeta: Bool = false
    var hasWebUi: Bool = false

    static let mock: [KSUModule] = [
        KSUModule(name: "Zygisk Next", version: "1.3.2", author: "Dr-TSNG", summary: "为 KernelSU 提供完整的 Zygisk API 支持，让依赖 Zygisk 的模块正常运行。", symbol: "bolt.shield.fill", color: Color(red: 0.20, green: 0.47, blue: 0.87), enabled: true, isMeta: true, hasWebUi: true),
        KSUModule(name: "LSPosed (Zygisk)", version: "1.9.3", author: "LSPosed Developers", summary: "基于 Zygisk 的 Xposed 框架实现，修改应用行为而无需修改 APK。", symbol: "wrench.and.screwdriver.fill", color: Color(red: 0.13, green: 0.70, blue: 0.58), enabled: true, hasWebUi: true),
        KSUModule(name: "PlayIntegrityFix", version: "4.3", author: "chiteroman", summary: "修复 Play Integrity 检测，帮助设备通过 BASIC / DEVICE 认证。", symbol: "checkmark.seal.fill", color: Color(red: 0.98, green: 0.56, blue: 0.14), enabled: true, hasUpdate: true),
        KSUModule(name: "Tricky Store", version: "1.4.1", author: "5ec1cff", summary: "提供密钥认证与证书拦截能力，配合 PlayIntegrityFix 使用。", symbol: "key.fill", color: Color(red: 0.91, green: 0.30, blue: 0.24), enabled: true),
        KSUModule(name: "Shamiko", version: "1.2.5", author: "LSPosed", summary: "隐藏 Root 权限，配合 DenyList 使用，对目标应用隐藏模块挂载。", symbol: "eye.slash.fill", color: Color(red: 0.40, green: 0.40, blue: 0.46), enabled: false),
        KSUModule(name: "Systemless Hosts", version: "1.0", author: "KernelSU", summary: "系统无痕修改 hosts 文件，用于广告屏蔽或域名重定向。", symbol: "network", color: Color(red: 0.45, green: 0.32, blue: 0.80), enabled: false)
    ]
}

struct RepoRelease: Identifiable {
    let id = UUID()
    let version: String
    let tag: String
    let date: String
    let zipName: String
    let size: String
    let isLatest: Bool
}

struct RepoModule: Identifiable {
    let id: String
    let name: String
    let summary: String
    let authors: String
    let version: String
    let stars: Int
    let tags: [String]
    let installedVersion: String?
    let updateAvailable: Bool
    let isScript: Bool
    let license: String
    let homepage: String
    let sourceUrl: String
    let sourceCommit: String
    let readme: String
    let releases: [RepoRelease]
    let color: Color
    let symbol: String

    static let mock: [RepoModule] = [
        RepoModule(
            id: "zygisk-next",
            name: "Zygisk Next",
            summary: "独立的 Zygisk 实现，为 KernelSU / APatch 提供完整的 Zygisk API。",
            authors: "Dr-TSNG, 5ec1cff",
            version: "1.3.2",
            stars: 8421,
            tags: ["zygisk", "metamodule"],
            installedVersion: "1.3.2",
            updateAvailable: false,
            isScript: false,
            license: "GPL-3.0",
            homepage: "https://github.com/Dr-TSNG/ZygiskNext",
            sourceUrl: "https://github.com/Dr-TSNG/ZygiskNext",
            sourceCommit: "a3f9c2e7d1b04f6a8c2d",
            readme: "# Zygisk Next\n\n独立的 Zygisk 实现，支持 KernelSU、APatch 与 Magisk。\n\n## 特性\n- 支持 Zygisk API v4 / v5\n- 支持模块 WebUI\n- 强制 DenyList 与独立挂载命名空间",
            releases: [
                RepoRelease(version: "1.3.2", tag: "v1.3.2", date: "2026-11-28", zipName: "Zygisk-Next-1.3.2-release.zip", size: "3.2 MB", isLatest: true),
                RepoRelease(version: "1.3.1", tag: "v1.3.1", date: "2026-10-16", zipName: "Zygisk-Next-1.3.1-release.zip", size: "3.1 MB", isLatest: false)
            ],
            color: Color(red: 0.20, green: 0.47, blue: 0.87),
            symbol: "bolt.shield.fill"
        ),
        RepoModule(
            id: "lsposed",
            name: "LSPosed",
            summary: "基于 Zygisk 的 Xposed 框架实现，无需修改 APK 即可更改应用行为。",
            authors: "LSPosed Developers",
            version: "1.9.3",
            stars: 12630,
            tags: ["xposed", "zygisk"],
            installedVersion: "1.9.3",
            updateAvailable: false,
            isScript: false,
            license: "GPL-3.0",
            homepage: "https://github.com/LSPosed/LSPosed",
            sourceUrl: "https://github.com/LSPosed/LSPosed",
            sourceCommit: "7d21b6f9e4c8a1f0b3d6",
            readme: "# LSPosed\n\n模块化的 Xposed 框架，基于 Zygisk 运行。\n\n## 特性\n- 作用域隔离\n- 模块仓库\n- 支持 Android 17",
            releases: [
                RepoRelease(version: "1.9.3", tag: "v1.9.3", date: "2026-10-02", zipName: "LSPosed-v1.9.3-zygisk-release.zip", size: "2.4 MB", isLatest: true)
            ],
            color: Color(red: 0.13, green: 0.70, blue: 0.58),
            symbol: "wrench.and.screwdriver.fill"
        ),
        RepoModule(
            id: "playintegrityfix",
            name: "PlayIntegrityFix",
            summary: "修复 Play Integrity 检测，让设备通过 BASIC 和 DEVICE 完整性认证。",
            authors: "chiteroman, osm0sis",
            version: "4.4",
            stars: 4980,
            tags: ["integrity", "play"],
            installedVersion: "4.3",
            updateAvailable: true,
            isScript: false,
            license: "GPL-3.0",
            homepage: "https://github.com/chiteroman/PlayIntegrityFix",
            sourceUrl: "https://github.com/chiteroman/PlayIntegrityFix",
            sourceCommit: "9c04e1a7b2d8f3c6a1e0",
            readme: "# PlayIntegrityFix\n\n通过注入自定义 JSON 与设备指纹，修复 Google Play Integrity 认证。\n\n## 注意\n- 需要正常联网获取最新指纹\n- 配合 Tricky Store 可获得更强的认证结果",
            releases: [
                RepoRelease(version: "4.4", tag: "v4.4", date: "2026-12-05", zipName: "PlayIntegrityFix_v4.4.zip", size: "1.1 MB", isLatest: true),
                RepoRelease(version: "4.3", tag: "v4.3", date: "2026-11-09", zipName: "PlayIntegrityFix_v4.3.zip", size: "1.1 MB", isLatest: false)
            ],
            color: Color(red: 0.98, green: 0.56, blue: 0.14),
            symbol: "checkmark.seal.fill"
        ),
        RepoModule(
            id: "tricky-store",
            name: "Tricky Store",
            summary: "提供 Keystore 密钥认证与证书拦截能力，伪造设备 TEE 状态。",
            authors: "5ec1cff",
            version: "1.4.1",
            stars: 3120,
            tags: ["keystore", "integrity"],
            installedVersion: "1.4.1",
            updateAvailable: false,
            isScript: false,
            license: "AGPL-3.0",
            homepage: "https://github.com/5ec1cff/TrickyStore",
            sourceUrl: "https://github.com/5ec1cff/TrickyStore",
            sourceCommit: "4b18d7e0c9a2f5e8d3b1",
            readme: "# Tricky Store\n\n拦截 KeyStore 请求并返回有效证书链，使 Play Integrity 通过 STRONG 级别认证。\n\n## 用法\n将目标应用的 keybox 配置放入 data/adb/tricky_store/",
            releases: [
                RepoRelease(version: "1.4.1", tag: "v1.4.1", date: "2026-10-21", zipName: "Tricky-Store-v1.4.1-release.zip", size: "1.8 MB", isLatest: true)
            ],
            color: Color(red: 0.91, green: 0.30, blue: 0.24),
            symbol: "key.fill"
        ),
        RepoModule(
            id: "shamiko",
            name: "Shamiko",
            summary: "隐藏 Root 权限，对目标应用隐藏模块挂载与 Zygisk 痕迹。",
            authors: "LSPosed",
            version: "1.2.5",
            stars: 3650,
            tags: ["hide", "zygisk"],
            installedVersion: nil,
            updateAvailable: false,
            isScript: false,
            license: "GPL-3.0",
            homepage: "https://github.com/LSPosed/LSPosed.github.io",
            sourceUrl: "https://github.com/LSPosed/LSPosed.github.io",
            sourceCommit: "e0c7a2d9b4f1c8e6d5a3",
            readme: "# Shamiko\n\n配合 KernelSU 的「卸载模块」功能使用，隐藏挂载信息。",
            releases: [
                RepoRelease(version: "1.2.5", tag: "v1.2.5", date: "2026-09-30", zipName: "shamiko-v1.2.5-300-release.zip", size: "0.7 MB", isLatest: true)
            ],
            color: Color(red: 0.40, green: 0.40, blue: 0.46),
            symbol: "eye.slash.fill"
        ),
        RepoModule(
            id: "systemless-hosts",
            name: "Systemless Hosts",
            summary: "系统无痕修改 hosts 文件，用于广告屏蔽或域名重定向。",
            authors: "KernelSU",
            version: "1.0",
            stars: 1290,
            tags: ["hosts", "adblock"],
            installedVersion: nil,
            updateAvailable: false,
            isScript: true,
            license: "GPL-2.0",
            homepage: "https://github.com/tiann/KernelSU",
            sourceUrl: "https://github.com/tiann/KernelSU",
            sourceCommit: "c1d2e3f4a5b6c7d8e9f0",
            readme: "# Systemless Hosts\n\n通过 systemless 方式管理 /system/etc/hosts，不影响系统分区。",
            releases: [
                RepoRelease(version: "1.0", tag: "v1.0", date: "2026-08-12", zipName: "Systemless-Hosts-1.0.zip", size: "0.1 MB", isLatest: true)
            ],
            color: Color(red: 0.45, green: 0.32, blue: 0.80),
            symbol: "network"
        )
    ]
}

struct TemplateInfo: Identifiable {
    let id = UUID()
    var templateId: String
    var name: String
    var author: String
    var description: String
    var local: Bool
    var uid: String
    var gid: String
    var context: String
    var namespace: Int = 0
    var umountModules: Bool = false
    var groups: String = "无"
    var flags: String = "无"

    static let mock: [TemplateInfo] = [
        TemplateInfo(templateId: "default", name: "默认", author: "", description: "默认配置，不做任何额外改动。", local: false, uid: "1000", gid: "1000", context: "u:r:su:s0"),
        TemplateInfo(templateId: "raw", name: "原始应用", author: "KernelSU", description: "以原始 App 的 UID / GID 与 SELinux 上下文运行。", local: false, uid: "自身", gid: "自身", context: "u:r:untrusted_app:s0"),
        TemplateInfo(templateId: "system", name: "系统应用", author: "KernelSU", description: "以 system 用户与 system_app 域运行，适合需要系统权限的应用。", local: false, uid: "1000", gid: "1000", context: "u:r:system_app:s0"),
        TemplateInfo(templateId: "termux_profile", name: "Termux 专用", author: "me", description: "Termux 的 Root Profile：独立挂载命名空间并卸载模块。", local: true, uid: "0", gid: "0", context: "u:r:su:s0", namespace: 2, umountModules: true)
    ]

    static let empty = TemplateInfo(templateId: "", name: "", author: "", description: "", local: true, uid: "0", gid: "0", context: "u:r:su:s0")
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
