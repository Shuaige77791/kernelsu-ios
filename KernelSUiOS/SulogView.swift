import SwiftUI

struct SulogView: View {
    @State private var entries: [SulogEntry] = SulogEntry.mock
    @State private var filterIndex: Int = 0

    private let filters = ["全部", "Root execve", "传统 SU", "授予 Root", "守护进程重启"]

    private var filtered: [SulogEntry] {
        guard filterIndex > 0 else { return entries }
        let type = filters[filterIndex]
        return entries.filter { $0.type == type }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader("SU 日志") {
                    Button("清空") {
                        entries = []
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(KSU.primary)
                    .buttonStyle(.plain)
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(filters.indices, id: \.self) { index in
                            Button {
                                filterIndex = index
                            } label: {
                                Text(filters[index])
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundStyle(filterIndex == index ? Color.white : KSU.onSurface)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(filterIndex == index ? KSU.primary : KSU.surfaceContainer)
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 2)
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
                            SulogCard(entry: entry)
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
    }
}

private struct SulogCard: View {
    let entry: SulogEntry

    private var tagBg: Color {
        switch entry.type {
        case "Root execve": return KSU.tertiaryContainer.opacity(0.8)
        case "授予 Root": return KSU.noticeBackground
        case "传统 SU": return KSU.tertiaryContainer.opacity(0.8)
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
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(14)
        }
    }
}
