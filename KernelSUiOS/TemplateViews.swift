import SwiftUI

struct TemplateListView: View {
    @State private var templates: [TemplateInfo] = TemplateInfo.mock
    @State private var showEditor: Bool = false
    @State private var editorIndex: Int? = nil
    @State private var mockAlert: String? = nil

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(spacing: 12) {
                    MiuixNavHeader("App Profile 模板") {
                        Menu {
                            Button("从剪贴板导入") { mockAlert = "从剪贴板导入" }
                            Button("导出到剪贴板") { mockAlert = "导出到剪贴板" }
                        } label: {
                            GlassIconLabel(systemImage: "square.and.arrow.up.on.square")
                        }
                    }

                    LazyVStack(spacing: 12) {
                        ForEach(templates.indices, id: \.self) { index in
                            Button {
                                editorIndex = index
                                showEditor = true
                            } label: {
                                TemplateCard(template: templates[index])
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    Text("\(templates.count) 个模板 · 本地模拟数据")
                        .font(.system(size: 12))
                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                        .padding(.top, 2)
                }
                .padding(.horizontal, 12)
                .padding(.top, 2)
                .padding(.bottom, 96)
            }

            GlassFABButton(systemImage: "plus") {
                editorIndex = nil
                showEditor = true
            }
            .padding(.trailing, 20)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $showEditor) {
            TemplateEditorView(templates: $templates, index: editorIndex)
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

private struct TemplateCard: View {
    let template: TemplateInfo

    var body: some View {
        MiuixCard {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(template.name)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(KSU.onSurface)
                    Spacer()
                    Text(template.local ? "LOCAL" : "REMOTE")
                        .font(.system(size: 11, weight: .heavy))
                        .foregroundStyle(template.local ? KSU.onTertiaryContainer : KSU.onSurfaceSecondary)
                }
                Text("\(template.templateId)\(template.author.isEmpty ? "" : " by @\(template.author)")")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                Text(template.description)
                    .font(.system(size: 14))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, 4)

                Rectangle()
                    .fill(KSU.outline.opacity(0.5))
                    .frame(height: 0.6)
                    .padding(.vertical, 8)

                HStack(spacing: 12) {
                    infoChip("number", "UID: \(template.uid)")
                    infoChip("person.2", "GID: \(template.gid)")
                    infoChip("checkmark.shield", template.context)
                }
            }
            .padding(16)
        }
    }

    private func infoChip(_ icon: String, _ text: String) -> some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 11))
            Text(text)
                .font(.system(size: 12, weight: .medium))
                .lineLimit(1)
        }
        .foregroundStyle(KSU.onSurfaceSecondary.opacity(0.8))
    }
}

struct TemplateEditorView: View {
    @Binding var templates: [TemplateInfo]
    let index: Int?
    @Environment(\.dismiss) private var dismiss
    @State private var template: TemplateInfo = TemplateInfo.empty
    @State private var loaded: Bool = false
    @State private var mockAlert: String? = nil

    private var isCreation: Bool { index == nil }

    private var title: String {
        if let i = index, i < templates.count {
            return templates[i].local ? "编辑模板" : "查看模板"
        }
        return "创建模板"
    }

    private let namespaceTitles = ["继承", "全局", "独立"]

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader(title) {
                    HStack(spacing: 8) {
                        if !isCreation {
                            GlassIconButton(systemImage: "trash") {
                                if let i = index, i < templates.count {
                                    templates.remove(at: i)
                                }
                                dismiss()
                            }
                        }
                        GlassIconButton(systemImage: "checkmark") {
                            if isCreation {
                                templates.append(template)
                            } else if let i = index, i < templates.count {
                                templates[i] = template
                            }
                            dismiss()
                        }
                    }
                }

                MiuixCard {
                    MiuixField(label: "名字", text: $template.name)
                    MiuixField(label: "模板 ID", text: $template.templateId)
                    MiuixField(label: "作者", text: $template.author)
                    MiuixField(label: "描述", text: $template.description)

                    Menu {
                        Button("继承") { template.namespace = 0 }
                        Button("全局") { template.namespace = 1 }
                        Button("独立") { template.namespace = 2 }
                    } label: {
                        MiuixArrowRow(
                            title: "挂载命名空间",
                            summary: "模板使用的挂载命名空间",
                            trailingText: namespaceTitles[min(max(template.namespace, 0), 2)]
                        )
                    }
                    .buttonStyle(.plain)

                    MiuixSwitchRow(
                        title: "卸载模块",
                        summary: "启用该选项后将允许 KernelSU 为本应用还原被模块修改过的文件",
                        isOn: $template.umountModules
                    )

                    Button {
                        mockAlert = "组"
                    } label: {
                        MiuixArrowRow(title: "组", summary: "附加的补充用户组", trailingText: template.groups)
                    }
                    .buttonStyle(.plain)

                    Button {
                        mockAlert = "标签"
                    } label: {
                        MiuixArrowRow(title: "标签", summary: "Root Profile 的额外标志", trailingText: template.flags)
                    }
                    .buttonStyle(.plain)

                    Button {
                        mockAlert = "SELinux"
                    } label: {
                        MiuixArrowRow(title: "SELinux", summary: "SELinux 域与规则", trailingText: template.context)
                    }
                    .buttonStyle(.plain)
                }

                MiuixNoticeCard(text: "仅界面演示：模板仅保存在本次会话的内存中，不会写入或加载任何真实配置。")
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .onAppear {
            if !loaded {
                loaded = true
                if let i = index, i < templates.count {
                    template = templates[i]
                } else {
                    template = TemplateInfo.empty
                }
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
