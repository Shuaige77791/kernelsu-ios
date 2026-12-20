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
            VStack(spacing: 12) {
                MiuixTopBar("模块") {
                    HStack(spacing: 8) {
                        GlassIconButton(systemImage: "plus") {
                            mockAlert = "安装模块"
                        }
                        Menu {
                            Button("模块仓库") { mockAlert = "模块仓库" }
                            Button("全部启用") { mockAlert = "全部启用" }
                            Button("全部禁用") { mockAlert = "全部禁用" }
                        } label: {
                            GlassIconLabel(systemImage: "ellipsis")
                        }
                    }
                }

                LazyVStack(spacing: 12) {
                    ForEach($modules) { $module in
                        ModuleCardMiuix(module: $module) {
                            detailModuleID = module.id
                        }
                    }
                }

                Text("已安装 \(modules.count) 个模块，已启用 \(enabledCount) 个 · 本地模拟数据")
                    .font(.system(size: 12))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .padding(.top, 2)
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 16)
        }
        .background(KSU.surface.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .sheet(item: Binding(
            get: { detailModule },
            set: { if $0 == nil { detailModuleID = nil } }
        )) { module in
            ModuleDetailSheetMiuix(modules: $modules, moduleID: module.id)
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

private struct ModuleCardMiuix: View {
    @Binding var module: KSUModule
    var onInfoTap: () -> Void

    var body: some View {
        MiuixCard {
            HStack(alignment: .top, spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(module.color)
                        .frame(width: 48, height: 48)
                    Image(systemName: module.symbol)
                        .font(.system(size: 21, weight: .semibold))
                        .foregroundStyle(.white)
                }
                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 6) {
                        Text(module.name)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(KSU.onSurface)
                        if module.hasUpdate {
                            MiuixTag(label: "可更新",
                                     background: KSU.tertiaryContainer.opacity(0.8),
                                     foreground: KSU.onTertiaryContainer)
                        }
                    }
                    Text("v\(module.version) · \(module.author)")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                    Text(module.summary)
                        .font(.system(size: 14))
                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.top, 1)
                }
                .contentShape(Rectangle())
                .onTapGesture(perform: onInfoTap)

                Spacer(minLength: 8)

                Toggle("", isOn: $module.enabled)
                    .labelsHidden()
                    .tint(KSU.primary)
            }
            .padding(16)
        }
        .opacity(module.enabled ? 1.0 : 0.55)
    }
}

private struct ModuleDetailSheetMiuix: View {
    @Binding var modules: [KSUModule]
    let moduleID: UUID
    @Environment(\.dismiss) private var dismiss
    @State private var mockAlert: String? = nil

    private var module: KSUModule? {
        modules.first(where: { $0.id == moduleID })
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                HStack(spacing: 10) {
                    Text("模块详情")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(KSU.onSurface)
                    Spacer()
                    Button("完成") { dismiss() }
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(KSU.primary)
                }
                .padding(.top, 8)

                if let module {
                    HStack(spacing: 12) {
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
                                .font(.system(size: 18, weight: .bold))
                                .foregroundStyle(KSU.onSurface)
                            Text("v\(module.version) · \(module.author)")
                                .font(.system(size: 14))
                                .foregroundStyle(KSU.onSurfaceVariantSummary)
                        }
                        Spacer()
                    }
                    .padding(12)
                    .background(KSU.surfaceContainer)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                    MiuixCard {
                        MiuixSwitchRow(
                            title: "启用模块",
                            summary: module.enabled ? "已启用，重启后生效" : "已禁用",
                            isOn: Binding(
                                get: { modules.first(where: { $0.id == moduleID })?.enabled ?? false },
                                set: { newValue in
                                    if let index = modules.firstIndex(where: { $0.id == moduleID }) {
                                        modules[index].enabled = newValue
                                    }
                                }
                            )
                        )
                        MiuixInfoRow(systemImage: "number", title: "版本", content: module.version)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 13)
                        MiuixInfoRow(systemImage: "person", title: "作者", content: module.author)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 13)
                    }

                    MiuixCard {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("模块说明")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(KSU.onSurface)
                            Text(module.summary)
                                .font(.system(size: 14))
                                .foregroundStyle(KSU.onSurfaceVariantSummary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(16)
                    }

                    HStack(spacing: 12) {
                        Button {
                            mockAlert = "更新模块"
                        } label: {
                            Text("更新")
                                .font(.system(size: 17, weight: .semibold))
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
                                .font(.system(size: 17, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(KSU.secondaryContainer)
                                .foregroundStyle(KSU.error)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .presentationDetents([.medium, .large])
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
