import SwiftUI

struct ModuleView: View {
    @State private var modules: [KSUModule] = KSUModule.mock
    @State private var detailModuleID: UUID? = nil
    @State private var mockAlert: String? = nil

    private var detailModule: KSUModule? {
        guard let id = detailModuleID else { return nil }
        return modules.first(where: { $0.id == id })
    }

    private var enabledCount: Int {
        modules.filter { $0.enabled }.count
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                KSUTopBar(title: "模块") {
                    KSUIconButton(systemImage: "plus") {
                        mockAlert = "安装模块"
                    }
                }

                HStack {
                    Text("已安装 \(modules.count) 个模块，已启用 \(enabledCount) 个")
                        .font(.footnote)
                        .foregroundStyle(KSU.onSurfaceVariant)
                    Spacer()
                    Button("模块仓库") {
                        mockAlert = "模块仓库"
                    }
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(KSU.primary)
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 4)

                ForEach($modules) { $module in
                    ModuleCard(module: $module) {
                        detailModuleID = module.id
                    }
                }

                Text("以上为本地模拟数据 · 仅界面演示，不会下载或挂载任何模块。")
                    .font(.footnote)
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 4)
            }
            .padding(.horizontal, 16)
            .padding(.top, 2)
            .padding(.bottom, 16)
        }
        .background(KSU.background.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .sheet(item: Binding(
            get: { detailModule },
            set: { if $0 == nil { detailModuleID = nil } }
        )) { module in
            ModuleDetailSheet(modules: $modules, moduleID: module.id)
        }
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

private struct ModuleCard: View {
    @Binding var module: KSUModule
    var onInfoTap: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(module.color)
                    .frame(width: 44, height: 44)
                Image(systemName: module.symbol)
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(.white)
            }
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(module.name)
                        .font(.headline)
                        .foregroundStyle(KSU.onSurface)
                    Text("v\(module.version)")
                        .font(.caption)
                        .foregroundStyle(KSU.onSurfaceVariant)
                    if module.hasUpdate {
                        Text("可更新")
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(KSU.onTertiaryContainer)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(KSU.tertiaryContainer)
                            .clipShape(Capsule())
                    }
                }
                Text("作者：\(module.author)")
                    .font(.caption)
                    .foregroundStyle(KSU.onSurfaceVariant)
                Text(module.summary)
                    .font(.footnote)
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .contentShape(Rectangle())
            .onTapGesture(perform: onInfoTap)

            Spacer(minLength: 8)

            Toggle("", isOn: $module.enabled)
                .labelsHidden()
                .tint(KSU.primary)
        }
        .padding(14)
        .background(KSU.surfaceContainer)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .opacity(module.enabled ? 1.0 : 0.62)
    }
}

private struct ModuleDetailSheet: View {
    @Binding var modules: [KSUModule]
    let moduleID: UUID
    @Environment(\.dismiss) private var dismiss
    @State private var mockAlert: String? = nil

    private var module: KSUModule? {
        modules.first(where: { $0.id == moduleID })
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                if let module {
                    VStack(alignment: .leading, spacing: 13) {
                        HStack(spacing: 14) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .fill(module.color)
                                    .frame(width: 56, height: 56)
                                Image(systemName: module.symbol)
                                    .font(.system(size: 24, weight: .semibold))
                                    .foregroundStyle(.white)
                            }
                            VStack(alignment: .leading, spacing: 2) {
                                Text(module.name)
                                    .font(.title3.bold())
                                    .foregroundStyle(KSU.onSurface)
                                Text("v\(module.version) · \(module.author)")
                                    .font(.subheadline)
                                    .foregroundStyle(KSU.onSurfaceVariant)
                            }
                            Spacer()
                        }
                        .padding(.top, 6)

                        KSUCard {
                            toggleRow(module)
                            KSUSeparator(inset: 16)
                            KSUInfoRow(systemImage: "number", title: "版本", value: module.version)
                            KSUSeparator(inset: 54)
                            KSUInfoRow(systemImage: "person", title: "作者", value: module.author)
                        }

                        KSUCard {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("模块说明")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(KSU.onSurface)
                                Text(module.summary)
                                    .font(.footnote)
                                    .foregroundStyle(KSU.onSurfaceVariant)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .padding(16)
                        }

                        HStack(spacing: 12) {
                            Button {
                                mockAlert = "更新模块"
                            } label: {
                                Text("更新")
                                    .font(.body.weight(.semibold))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(KSU.primary)
                                    .foregroundStyle(KSU.onPrimary)
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)

                            Button {
                                mockAlert = "卸载模块"
                            } label: {
                                Text("卸载")
                                    .font(.body.weight(.semibold))
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(KSU.errorContainer)
                                    .foregroundStyle(KSU.onErrorContainer)
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)
                }
            }
            .background(KSU.background.ignoresSafeArea())
            .navigationTitle("模块详情")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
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

    @ViewBuilder
    private func toggleRow(_ module: KSUModule) -> some View {
        KSUToggleRow(
            title: "启用模块",
            subtitle: module.enabled ? "已启用，重启后生效" : "已禁用",
            isOn: Binding(
                get: { modules.first(where: { $0.id == moduleID })?.enabled ?? false },
                set: { newValue in
                    if let index = modules.firstIndex(where: { $0.id == moduleID }) {
                        modules[index].enabled = newValue
                    }
                }
            )
        )
    }
}
