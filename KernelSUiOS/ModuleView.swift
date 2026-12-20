import SwiftUI

struct ModuleView: View {
    @Binding var tabSelection: KSUTab
    @State private var modules: [KSUModule] = KSUModule.mock
    @State private var query: String = ""
    @State private var showSearch: Bool = false
    @State private var sortIndex: Int = 0          // 0 已启用优先, 1 可执行优先
    @State private var expanded: Set<UUID> = []
    @State private var executingModule: KSUModule? = nil
    @State private var showExecute: Bool = false
    @State private var mockAlert: String? = nil

    private var visibleModules: [KSUModule] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        var list = modules
        if !q.isEmpty {
            list = list.filter {
                $0.name.localizedCaseInsensitiveContains(q) || $0.summary.localizedCaseInsensitiveContains(q)
            }
        }
        if sortIndex == 0 {
            return list.sorted { ($0.enabled ? 0 : 1, $0.name) < ($1.enabled ? 0 : 1, $1.name) }
        } else {
            return list.sorted { ($0.hasUpdate ? 0 : 1, $0.name) < ($1.hasUpdate ? 0 : 1, $1.name) }
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixTopBar("模块") {
                    HStack(spacing: 8) {
                        GlassIconButton(systemImage: "magnifyingglass") {
                            withAnimation(.easeInOut(duration: 0.18)) {
                                showSearch.toggle()
                                if !showSearch { query = "" }
                            }
                        }
                        Menu {
                            Button {
                                sortIndex = 0
                            } label: {
                                if sortIndex == 0 {
                                    Label("已启用优先", systemImage: "checkmark")
                                } else {
                                    Text("已启用优先")
                                }
                            }
                            Button {
                                sortIndex = 1
                            } label: {
                                if sortIndex == 1 {
                                    Label("可执行优先", systemImage: "checkmark")
                                } else {
                                    Text("可执行优先")
                                }
                            }
                        } label: {
                            GlassIconLabel(systemImage: "arrow.up.arrow.down")
                        }
                        NavigationLink {
                            ModuleRepoView()
                        } label: {
                            GlassIconLabel(systemImage: "shippingbox")
                        }
                        .buttonStyle(.plain)
                    }
                }

                if showSearch {
                    MiuixSearchField(text: $query, placeholder: "搜索模块")
                }

                if modules.isEmpty {
                    MiuixCard {
                        Text("没有安装模块")
                            .font(.system(size: 14))
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 28)
                    }
                } else {
                    LazyVStack(spacing: 0) {
                        ForEach($modules) { $module in
                            if visibleModules.contains(where: { $0.id == module.id }) {
                                ModuleCardMiuix(
                                    module: $module,
                                    expanded: expanded.contains(module.id),
                                    onToggleExpand: {
                                        if expanded.contains(module.id) {
                                            expanded.remove(module.id)
                                        } else {
                                            expanded.insert(module.id)
                                        }
                                    },
                                    onExecute: {
                                        executingModule = module
                                        showExecute = true
                                    },
                                    onOpenWebUi: { mockAlert = "打开 WebUI" },
                                    onUpdate: { mockAlert = "更新模块「\(module.name)」" },
                                    onUninstall: { mockAlert = "卸载模块「\(module.name)」" }
                                )
                                .padding(.bottom, 12)
                            }
                        }
                    }
                }

                Text("已安装 \(modules.count) 个模块，已启用 \(modules.filter { $0.enabled }.count) 个 · 本地模拟数据")
                    .font(.system(size: 12))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .padding(.top, 2)
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 88)
        }
        .background(KSU.surface.ignoresSafeArea())
        .safeAreaInset(edge: .bottom, spacing: 0) {
            MiuixTabBar(selection: $tabSelection)
        }
        .overlay(alignment: .bottomTrailing) {
            GlassFABButton(systemImage: "plus") {
                mockAlert = "安装模块（选择模块 zip 文件）"
            }
            .padding(.trailing, 20)
            .padding(.bottom, 84)
        }
        .toolbar(.hidden, for: .navigationBar)
        .navigationDestination(isPresented: $showExecute) {
            ExecuteModuleActionView(moduleName: executingModule?.name ?? "模块")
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
    let expanded: Bool
    let onToggleExpand: () -> Void
    let onExecute: () -> Void
    let onOpenWebUi: () -> Void
    let onUpdate: () -> Void
    let onUninstall: () -> Void

    var body: some View {
        MiuixCard {
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .top, spacing: 8) {
                    VStack(alignment: .leading, spacing: 3) {
                        HStack(spacing: 6) {
                            Text(module.name)
                                .font(.system(size: 17, weight: .medium))
                                .foregroundStyle(KSU.onSurface)
                            if module.isMeta {
                                MiuixTag(label: "META",
                                         background: KSU.tertiaryContainer.opacity(0.6),
                                         foreground: KSU.onTertiaryContainer.opacity(0.8))
                            }
                            if module.hasUpdate {
                                MiuixTag(label: "可更新",
                                         background: KSU.tertiaryContainer.opacity(0.6),
                                         foreground: KSU.onTertiaryContainer.opacity(0.8))
                            }
                        }
                        Text("版本: \(module.version) | 作者: \(module.author)")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                    }
                    Spacer(minLength: 8)
                    Toggle("", isOn: $module.enabled)
                        .labelsHidden()
                        .tint(KSU.primary)
                }

                Text(module.summary)
                    .font(.system(size: 14))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .lineLimit(expanded ? nil : 2)
                    .fixedSize(horizontal: false, vertical: true)
                    .contentShape(Rectangle())
                    .onTapGesture(perform: onToggleExpand)

                HStack(spacing: 8) {
                    actionChip(icon: "play.fill", title: "执行", action: onExecute)
                    if module.hasWebUi {
                        actionChip(icon: "safari.fill", title: "打开", action: onOpenWebUi)
                    }
                    if module.hasUpdate {
                        actionChip(icon: "arrow.down.circle.fill", title: "更新", action: onUpdate)
                    }
                    Spacer(minLength: 0)
                    actionChip(icon: "trash.fill", title: "卸载", action: onUninstall)
                }
                .padding(.top, 2)
            }
            .padding(16)
        }
        .opacity(module.enabled ? 1.0 : 0.58)
    }

    private func actionChip(icon: String, title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 11, weight: .semibold))
                Text(title)
                    .font(.system(size: 12, weight: .medium))
            }
            .foregroundStyle(KSU.onSurface.opacity(0.85))
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(KSU.secondaryContainer.opacity(0.7))
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
