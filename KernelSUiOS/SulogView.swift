import SwiftUI

struct SulogView: View {
    @State private var entries: [SulogEntry] = SulogEntry.mock
    @State private var query: String = ""
    @State private var showSearch: Bool = false
    @State private var filterIndex: Int = 0
    @State private var selectedEntry: SulogEntry? = nil

    private let filters = ["全部", "Root execve", "传统 SU", "授予 Root", "守护进程重启"]

    private var filtered: [SulogEntry] {
        var list = entries
        if filterIndex > 0 {
            let type = filters[filterIndex]
            list = list.filter { $0.type == type }
        }
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        if !q.isEmpty {
            list = list.filter {
                $0.app.localizedCaseInsensitiveContains(q)
                    || $0.type.localizedCaseInsensitiveContains(q)
                    || $0.detail.localizedCaseInsensitiveContains(q)
            }
        }
        return list
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader("SU 日志") {
                    HStack(spacing: 8) {
                        GlassIconButton(systemImage: "magnifyingglass") {
                            withAnimation(.easeInOut(duration: 0.18)) {
                                showSearch.toggle()
                                if !showSearch { query = "" }
                            }
                        }
                        GlassIconButton(systemImage: "trash") {
                            entries = []
                        }
                        Menu {
                            ForEach(filters.indices, id: \.self) { index in
                                Button {
                                    filterIndex = index
                                } label: {
                                    if filterIndex == index {
                                        Label(filters[index], systemImage: "checkmark")
                                    } else {
                                        Text(filters[index])
                                    }
                                }
                            }
                        } label: {
                            GlassIconLabel(systemImage: "line.3.horizontal.decrease")
                        }
                    }
                }

                if showSearch {
                    MiuixSearchField(text: $query, placeholder: "搜索日志")
                }

                if filterIndex > 0 {
                    HStack(spacing: 8) {
                        Text("当前筛选：\(filters[filterIndex])")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(KSU.onTertiaryContainer)
                        Spacer()
                        Button("清除") { filterIndex = 0 }
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(KSU.primary)
                            .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 9)
                    .background(KSU.tertiaryContainer)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }

                LazyVStack(spacing: 10) {
                    if filtered.isEmpty {
                        MiuixCard {
                            Text("暂无日志")
                                .font(.system(size: 14))
                                .foregroundStyle(KSU.onSurfaceVariantSummary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 28)
                        }
                    } else {
                        ForEach(filtered) { entry in
                            Button {
                                selectedEntry = entry
                            } label: {
                                SulogCard(entry: entry)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                Text("以上为本地模拟数据 · 不会读取任何真实内核日志。")
                    .font(.system(size: 12))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .padding(.top, 2)
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .sheet(item: $selectedEntry) { entry in
            SulogDetailSheet(entry: entry)
        }
    }
}

private struct SulogCard: View {
    let entry: SulogEntry

    private var tagBg: Color {
        switch entry.type {
        case "Root execve", "传统 SU": return KSU.tertiaryContainer.opacity(0.8)
        case "授予 Root": return KSU.noticeBackground
        default: return KSU.secondaryContainer
        }
    }

    private var tagFg: Color {
        switch entry.type {
        case "Root execve", "传统 SU": return KSU.onTertiaryContainer
        case "授予 Root": return KSU.noticeText
        default: return KSU.onSurfaceVariantSummary
        }
    }

    var body: some View {
        MiuixCard {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    MiuixTag(label: entry.type, background: tagBg, foreground: tagFg)
                    Text(entry.app)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(KSU.onSurface)
                    Spacer()
                    Text(entry.time)
                        .font(.system(size: 12, weight: .medium).monospacedDigit())
                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                }
                Text("uid=\(entry.uid) · \(entry.detail)")
                    .font(.system(size: 13))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(14)
        }
    }
}

private struct SulogDetailSheet: View {
    let entry: SulogEntry
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("\(entry.type) · \(entry.app)")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(KSU.onSurface)
                    Spacer()
                    Button("确定") { dismiss() }
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(KSU.primary)
                        .buttonStyle(.plain)
                }
                .padding(.top, 8)

                MiuixCard {
                    VStack(alignment: .leading, spacing: 6) {
                        detailRow("时间", entry.time)
                        detailRow("应用", entry.app)
                        detailRow("UID", entry.uid)
                        detailRow("类型", entry.type)
                    }
                    .padding(16)
                }

                MiuixCard {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("详细内容")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                        Text(entry.detail)
                            .font(.system(size: 13, design: .monospaced))
                            .foregroundStyle(KSU.onSurface)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding(16)
                }
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .presentationDetents([.medium, .large])
    }

    private func detailRow(_ title: String, _ value: String) -> some View {
        HStack(alignment: .top) {
            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(KSU.onSurface)
            Spacer()
            Text(value)
                .font(.system(size: 14))
                .foregroundStyle(KSU.onSurfaceVariantSummary)
        }
    }
}
