import SwiftUI

struct AppProfileView: View {
    @Binding var apps: [SuperUserApp]
    let appID: UUID
    @State private var mockAlert: String? = nil

    private let modeTitles = ["默认", "模板", "自定义"]
    private let namespaceTitles = ["继承", "全局", "独立"]

    private var app: SuperUserApp? {
        apps.first(where: { $0.id == appID })
    }

    private var appBinding: Binding<SuperUserApp> {
        Binding(
            get: {
                apps.first(where: { $0.id == appID })
                    ?? SuperUserApp(name: "", package: "", symbol: "app", color: .gray, granted: false)
            },
            set: { newValue in
                if let index = apps.firstIndex(where: { $0.id == appID }) {
                    apps[index] = newValue
                }
            }
        )
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader("应用配置") {
                    Menu {
                        Button("启动应用") { mockAlert = "启动应用" }
                        Button("强制停止") { mockAlert = "强制停止" }
                        Button("重新启动") { mockAlert = "重新启动" }
                    } label: {
                        GlassIconLabel(systemImage: "ellipsis")
                    }
                }

                if let app = app {
                    MiuixCard {
                        HStack(spacing: 12) {
                            AppIconView(symbol: app.symbol, color: app.color, size: 48)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(app.name)
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundStyle(KSU.onSurface)
                                Text(app.version)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                                Text(app.package)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                            }
                            Spacer(minLength: 0)
                        }
                        .padding(.leading, 12)
                        .padding(.trailing, 16)
                        .padding(.vertical, 10)
                    }

                    MiuixCard {
                        MiuixSwitchRow(title: "超级用户", summary: "授予该应用 Root 权限", isOn: appBinding.granted)

                        Menu {
                            Button("默认") { appBinding.wrappedValue.profileMode = 0 }
                            Button("模板") { appBinding.wrappedValue.profileMode = 1 }
                            Button("自定义") { appBinding.wrappedValue.profileMode = 2 }
                        } label: {
                            MiuixArrowRow(
                                title: "App Profile",
                                summary: "为该应用选择配置模式",
                                trailingText: modeTitles[min(max(app.profileMode, 0), 2)]
                            )
                        }
                        .buttonStyle(.plain)
                    }

                    if app.granted {
                        MiuixCard {
                            Menu {
                                Button("继承") { appBinding.wrappedValue.namespace = 0 }
                                Button("全局") { appBinding.wrappedValue.namespace = 1 }
                                Button("独立") { appBinding.wrappedValue.namespace = 2 }
                            } label: {
                                MiuixArrowRow(
                                    title: "挂载命名空间",
                                    summary: "控制模块挂载的可见性",
                                    trailingText: namespaceTitles[min(max(app.namespace, 0), 2)]
                                )
                            }
                            .buttonStyle(.plain)

                            MiuixSwitchRow(
                                title: "卸载模块",
                                summary: "启用该选项后将允许 KernelSU 为本应用还原被模块修改过的文件",
                                isOn: appBinding.umountModules
                            )

                            Button {
                                mockAlert = "组"
                            } label: {
                                MiuixArrowRow(title: "组", summary: "附加的补充用户组（最多 32 个）", trailingText: app.groups)
                            }
                            .buttonStyle(.plain)

                            Button {
                                mockAlert = "标签"
                            } label: {
                                MiuixArrowRow(title: "标签", summary: "Root Profile 的额外标志（如 no_new_privs）", trailingText: app.flags)
                            }
                            .buttonStyle(.plain)

                            Button {
                                mockAlert = "权能"
                            } label: {
                                MiuixArrowRow(title: "权能", summary: "Linux capabilities", trailingText: app.capabilities)
                            }
                            .buttonStyle(.plain)

                            Button {
                                mockAlert = "SELinux"
                            } label: {
                                MiuixArrowRow(title: "SELinux", summary: "SELinux 域与规则", trailingText: "su")
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    MiuixNoticeCard(text: "仅界面演示：所有开关与选项均为本地模拟，不会修改任何真实的应用配置。")
                }
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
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
