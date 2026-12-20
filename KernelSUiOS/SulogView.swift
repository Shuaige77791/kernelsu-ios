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
            VStack(alignment: .leading, spacing: 12) {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(filters.indices, id: \.self) { index in
                            Button {
                                filterIndex = index
                            } label: {
                                Text(filters[index])
                                    .font(.footnote.weight(.semibold))
                                    .foregroundStyle(filterIndex == index ? KSU.onPrimary : KSU.onSurfaceVariant)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(filterIndex == index ? KSU.primary : KSU.surfaceContainerHigh)
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 2)
                }

                if filtered.isEmpty {
                    KSUCard {
                        Text("暂无日志")
                            .font(.subheadline)
                            .foregroundStyle(KSU.onSurfaceVariant)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.vertical, 28)
                    }
                } else {
                    KSUCard {
                        ForEach(filtered) { entry in
                            SulogRow(entry: entry)
                            if entry.id != filtered.last?.id {
                                KSUSeparator(inset: 16)
                            }
                        }
                    }
                }

                Text("以上为本地模拟数据 · 不会读取任何真实内核日志。")
                    .font(.footnote)
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 4)
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .background(KSU.background.ignoresSafeArea())
        .navigationTitle("SU 日志")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("清空") {
                    entries = []
                }
                .foregroundStyle(KSU.primary)
            }
        }
    }
}

private struct SulogRow: View {
    let entry: SulogEntry

    private var typeColor: Color {
        switch entry.type {
        case "Root execve": return KSU.primary
        case "传统 SU": return Color(red: 0.13, green: 0.60, blue: 0.50)
        case "授予 Root": return Color(red: 0.85, green: 0.45, blue: 0.12)
        default: return KSU.onSurfaceVariant
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 8) {
                Text(entry.type)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(typeColor)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(typeColor.opacity(0.14))
                    .clipShape(Capsule())
                Text(entry.app)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(KSU.onSurface)
                Spacer()
                Text(entry.time)
                    .font(.caption2.monospacedDigit())
                    .foregroundStyle(KSU.onSurfaceVariant)
            }
            Text("uid=\(entry.uid) · \(entry.detail)")
                .font(.caption)
                .foregroundStyle(KSU.onSurfaceVariant)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}
