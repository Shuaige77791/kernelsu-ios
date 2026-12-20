import SwiftUI

struct SettingsView: View {
    @Binding var tabSelection: KSUTab
    @AppStorage("themeMode") private var themeMode: Int = 0
    @AppStorage("checkUpdate") private var checkUpdate: Bool = true
    @AppStorage("checkModuleUpdate") private var checkModuleUpdate: Bool = true
    @AppStorage("uiModeIndex") private var uiModeIndex: Int = 0
    @AppStorage("suCompatMode") private var suCompatMode: Int = 0
    @AppStorage("kernelUmount") private var kernelUmount: Bool = false
    @AppStorage("selinuxHide") private var selinuxHide: Bool = false
    @AppStorage("sulogEnabled") private var sulogEnabled: Bool = false
    @AppStorage("adbRoot") private var adbRoot: Bool = false
    @AppStorage("shellSuAdbOnly") private var shellSuAdbOnly: Bool = false
    @AppStorage("softReboot") private var softReboot: Bool = false
    @AppStorage("umountDefault") private var umountDefault: Bool = false
    @AppStorage("webDebugging") private var webDebugging: Bool = false
    @AppStorage("autoJailbreak") private var autoJailbreak: Bool = false

    @State private var mockAlert: String? = nil

    private let suCompatOptions = ["启用（默认）", "禁用直到下次重启", "始终禁用"]

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixTopBar("设置") {
                    EmptyView()
                }

                MiuixCard {
                    MiuixSwitchRow(title: "检查更新", summary: "在应用启动后自动检查是否有最新版", isOn: $checkUpdate)
                    MiuixSwitchRow(title: "检查模块更新", summary: "在应用启动后自动检查模块更新", isOn: $checkModuleUpdate)
                }

                MiuixCard {
                    Menu {
                        Button("Miuix（HyperOS 风格）") { uiModeIndex = 0 }
                        Button("Material（Material 3 风格）") { uiModeIndex = 1; mockAlert = "Material 风格（界面演示中仅实现 Miuix 风格）" }
                    } label: {
                        MiuixArrowRow(title: "界面模式", summary: "选择管理器的界面风格", trailingText: uiModeIndex == 0 ? "Miuix" : "Material")
                    }
                    .buttonStyle(.plain)

                    NavigationLink {
                        ColorPaletteView()
                    } label: {
                        MiuixArrowRow(title: "主题设置", summary: "自定义更多主题选项", trailingText: themeMode == 1 ? "浅色" : (themeMode == 2 ? "深色" : "跟随系统"))
                    }
                    .buttonStyle(.plain)
                }

                MiuixCard {
                    NavigationLink {
                        TemplateListView()
                    } label: {
                        MiuixArrowRow(title: "App Profile 模板", summary: "管理本地和在线的 App Profile 模板")
                    }
                    .buttonStyle(.plain)
                }

                MiuixCard {
                    Menu {
                        ForEach(suCompatOptions.indices, id: \.self) { index in
                            Button(suCompatOptions[index]) { suCompatMode = index }
                        }
                    } label: {
                        MiuixArrowRow(title: "传统 SU 命令支持", summary: "允许通过 /system/bin/su 获取 Root 权限", trailingText: suCompatOptions[min(max(suCompatMode, 0), 2)])
                    }
                    .buttonStyle(.plain)

                    MiuixSwitchRow(title: "卸载模块（内核级）", summary: "在内核给需要的应用卸载模块", isOn: $kernelUmount)
                    MiuixSwitchRow(title: "SELinux 隐藏", summary: "向未授权应用隐藏 SELinux 状态", isOn: $selinuxHide)
                    MiuixSwitchRow(title: "SU 日志", summary: "将 Root 相关事件记录到 KernelSU 的 SU 日志文件中", isOn: $sulogEnabled)
                    MiuixSwitchRow(title: "ADB Root", summary: "以 Root 权限运行 adbd 守护进程", isOn: $adbRoot)
                    MiuixSwitchRow(title: "限制 Shell 仅可通过 ADB 获取 Root", summary: "授权 Shell 后的额外检查：仅由 adbd 或 KernelSU Root 进程启动的 shell 可获取 Root，防止应用提权到 shell 后进一步获取 Root", isOn: $shellSuAdbOnly)
                    MiuixSwitchRow(title: "使用软重启代替重启", summary: "安装、更新或开关模块时使用软重启代替完整重启", isOn: $softReboot)
                }

                MiuixCard {
                    MiuixSwitchRow(title: "默认卸载模块", summary: "App Profile 中「卸载模块」的全局默认值", isOn: $umountDefault)
                    MiuixSwitchRow(title: "WebView 调试", summary: "可用于调试 WebUI，请仅在需要时启用", isOn: $webDebugging)
                    MiuixSwitchRow(title: "自动越狱", summary: "开机检测到 Permissive SELinux 时自动使用 Magica 提权。需要授予本应用自启动权限！", isOn: $autoJailbreak)
                }

                MiuixCard {
                    Button {
                        mockAlert = "卸载 KernelSU"
                    } label: {
                        MiuixArrowRow(title: "卸载", summary: "卸载 KernelSU（临时卸载 / 永久卸载）")
                    }
                    .buttonStyle(.plain)

                    Button {
                        mockAlert = "发送日志"
                    } label: {
                        MiuixArrowRow(title: "发送日志", summary: "打包并发送日志以帮助开发者排查问题")
                    }
                    .buttonStyle(.plain)

                    NavigationLink {
                        AboutView()
                    } label: {
                        MiuixArrowRow(title: "关于", summary: "版本信息与开源许可")
                    }
                    .buttonStyle(.plain)
                }

                Text("KernelSU for iOS · UI 演示版 1.0\n非官方移植，仅界面展示，不含 Root 功能")
                    .font(.system(size: 12))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .multilineTextAlignment(.center)
                    .padding(.top, 4)
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 16)
        }
        .background(KSU.surface.ignoresSafeArea())
        .safeAreaInset(edge: .bottom, spacing: 0) {
            MiuixTabBar(selection: $tabSelection)
        }
        .toolbar(.hidden, for: .navigationBar)
        .alert("仅界面演示", isPresented: Binding(
            get: { mockAlert != nil },
            set: { if !$0 { mockAlert = nil } }
        )) {
            Button("好", role: .cancel) {}
        } message: {
            Text("模拟操作：\(mockAlert ?? "")。本应用仅展示界面，不会真正执行该操作。")
        }
    }
}
