import SwiftUI

struct SettingsView: View {
    @AppStorage("themeMode") private var themeMode: Int = 0
    @AppStorage("pureBlack") private var pureBlack: Bool = false
    @AppStorage("checkUpdate") private var checkUpdate: Bool = true
    @AppStorage("checkModuleUpdate") private var checkModuleUpdate: Bool = true
    @AppStorage("predictiveBack") private var predictiveBack: Bool = true
    @AppStorage("swipeDismiss") private var swipeDismiss: Bool = true
    @AppStorage("sucompat") private var sucompat: Bool = true
    @AppStorage("kernelUmount") private var kernelUmount: Bool = false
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
            VStack(alignment: .leading, spacing: 12) {
                KSUTopBar(title: "设置")

                KSUSectionHeader("界面")

                KSUCard {
                    HStack(spacing: 14) {
                        Image(systemName: "palette")
                            .font(.system(size: 20))
                            .foregroundStyle(KSU.onSurfaceVariant)
                            .frame(width: 24)
                        Text("主题设置")
                            .font(.body)
                            .foregroundStyle(KSU.onSurface)
                        Spacer(minLength: 8)
                        Menu {
                            Button("跟随系统") { themeMode = 0 }
                            Button("浅色") { themeMode = 1 }
                            Button("深色") { themeMode = 2 }
                        } label: {
                            HStack(spacing: 4) {
                                Text(themeLabel)
                                Image(systemName: "chevron.up.chevron.down")
                                    .font(.caption2.weight(.semibold))
                            }
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(KSU.primary)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    KSUSeparator(inset: 54)
                    KSUToggleRow(title: "纯黑背景", subtitle: "深色模式下使用纯黑背景", systemImage: "moon.fill", isOn: $pureBlack)
                }

                KSUSectionHeader("功能")

                KSUCard {
                    KSUToggleRow(title: "检查更新", subtitle: "在应用启动后自动检查是否有最新版", systemImage: "arrow.triangle.2.circlepath", isOn: $checkUpdate)
                    KSUSeparator(inset: 54)
                    KSUToggleRow(title: "检查模块更新", subtitle: "启动后自动检查已安装模块的更新", systemImage: "shippingbox.fill", isOn: $checkModuleUpdate)
                    KSUSeparator(inset: 54)
                    KSUToggleRow(title: "预测性返回手势", subtitle: "启用对预测性返回手势的支持", systemImage: "arrow.uturn.backward", isOn: $predictiveBack)
                    KSUSeparator(inset: 54)
                    KSUToggleRow(title: "横移返回手势", subtitle: "从屏幕边缘横移返回上一页", systemImage: "arrow.left", isOn: $swipeDismiss)
                }

                KSUCard {
                    KSUToggleRow(title: "传统 SU 命令支持", subtitle: "允许通过 /system/bin/su 获取 Root 权限", systemImage: "terminal.fill", isOn: $sucompat)
                    KSUSeparator(inset: 54)
                    KSUToggleRow(title: "卸载模块（内核级）", subtitle: "在内核给需要的应用卸载模块", systemImage: "eye.slash.fill", isOn: $kernelUmount)
                    KSUSeparator(inset: 54)
                    KSUToggleRow(title: "默认卸载模块", subtitle: "App Profile 中「卸载模块」的全局默认值", systemImage: "square.stack.3d.up.fill", isOn: $umountDefault)
                }

                KSUSectionHeader("其他")

                KSUCard {
                    Button {
                        mockAlert = "App Profile 模板"
                    } label: {
                        KSUActionRow(systemImage: "doc.on.doc.fill", title: "App Profile 模板", subtitle: "管理本地和在线的 App Profile 模板")
                    }
                    .buttonStyle(.plain)

                    KSUSeparator(inset: 54)

                    NavigationLink {
                        SulogView()
                    } label: {
                        KSUActionRow(systemImage: "doc.text.magnifyingglass", title: "KernelSU 日志", subtitle: "查看超级用户访问记录")
                    }
                    .buttonStyle(.plain)

                    KSUSeparator(inset: 54)

                    NavigationLink {
                        AboutView()
                    } label: {
                        KSUActionRow(systemImage: "info.circle.fill", title: "关于", subtitle: "版本信息与开源许可")
                    }
                    .buttonStyle(.plain)
                }

                Text("KernelSU for iOS · UI 演示版 1.0\n非官方移植，仅界面展示，不含 Root 功能")
                    .font(.footnote)
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)
            }
            .padding(.horizontal, 16)
            .padding(.top, 2)
            .padding(.bottom, 16)
        }
        .background(KSU.background.ignoresSafeArea())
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
