import SwiftUI

struct SettingsView: View {
    @AppStorage("themeMode") private var themeMode: Int = 0
    @AppStorage("checkUpdate") private var checkUpdate: Bool = true
    @AppStorage("checkModuleUpdate") private var checkModuleUpdate: Bool = true
    @AppStorage("sucompat") private var sucompat: Bool = true
    @AppStorage("kernelUmount") private var kernelUmount: Bool = false
    @AppStorage("selinuxHide") private var selinuxHide: Bool = false
    @AppStorage("umountDefault") private var umountDefault: Bool = false

    @State private var mockAlert: String? = nil

    private var themeLabel: String {
        switch themeMode {
        case 1: return "浅色"
        case 2: return "深色"
        default: return "跟随系统"
        }
    }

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
                        Button("跟随系统") { themeMode = 0 }
                        Button("浅色") { themeMode = 1 }
                        Button("深色") { themeMode = 2 }
                    } label: {
                        MiuixArrowRow(title: "主题设置", summary: "自定义更多主题选项", trailingText: themeLabel)
                    }
                    .buttonStyle(.plain)

                    Menu {
                        Button("Miuix（HyperOS 风格）") { mockAlert = "界面模式：Miuix" }
                        Button("Material（Material 3 风格）") { mockAlert = "界面模式：Material" }
                    } label: {
                        MiuixArrowRow(title: "界面模式", summary: "选择管理器的界面风格", trailingText: "Miuix")
                    }
                    .buttonStyle(.plain)
                }

                MiuixCard {
                    MiuixArrowRow(title: "传统 SU 命令支持", summary: "允许通过 /system/bin/su 获取 Root 权限", trailingText: sucompat ? "启用（默认）" : "禁用")
                    MiuixSwitchRow(title: "内核级卸载模块", summary: "在内核给需要的应用卸载模块", isOn: $kernelUmount)
                    MiuixSwitchRow(title: "SELinux 隐藏", summary: "向未授权应用隐藏 SELinux 状态", isOn: $selinuxHide)
                    MiuixSwitchRow(title: "默认卸载模块", summary: "App Profile 中「卸载模块」的全局默认值", isOn: $umountDefault)
                }

                MiuixCard {
                    Button {
                        mockAlert = "App Profile 模板"
                    } label: {
                        MiuixArrowRow(title: "App Profile 模板", summary: "管理本地和在线的 App Profile 模板")
                    }
                    .buttonStyle(.plain)

                    NavigationLink {
                        SulogView()
                    } label: {
                        MiuixArrowRow(title: "KernelSU 日志", summary: "查看超级用户访问记录")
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
