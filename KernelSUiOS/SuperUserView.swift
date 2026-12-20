import SwiftUI

struct SuperUserView: View {
    @State private var apps: [SuperUserApp] = SuperUserApp.mock
    @State private var query: String = ""

    private var filtered: [SuperUserApp] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        if q.isEmpty { return apps }
        return apps.filter {
            $0.name.localizedCaseInsensitiveContains(q) || $0.package.localizedCaseInsensitiveContains(q)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                KSUTopBar(title: "超级用户")

                KSUSearchBar(text: $query, placeholder: "搜索应用")

                KSUSectionHeader("已请求 Root 的应用")

                if filtered.isEmpty {
                    KSUCard {
                        Text("没有匹配的应用")
                            .font(.subheadline)
                            .foregroundStyle(KSU.onSurfaceVariant)
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding(.vertical, 28)
                    }
                } else {
                    KSUCard {
                        ForEach(filtered) { app in
                            SuperUserRow(app: binding(for: app))
                            if app.id != filtered.last?.id {
                                KSUSeparator(inset: 72)
                            }
                        }
                    }
                }

                Text("已授权 \(apps.filter { $0.granted }.count) / \(apps.count) 个应用 · 以上为本地模拟数据，不会授予任何真实权限。")
                    .font(.footnote)
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .padding(.horizontal, 4)
            }
            .padding(.horizontal, 16)
            .padding(.top, 2)
            .padding(.bottom, 16)
        }
        .background(KSU.background.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
    }

    private func binding(for app: SuperUserApp) -> Binding<SuperUserApp> {
        Binding(
            get: { apps.first(where: { $0.id == app.id }) ?? app },
            set: { newValue in
                if let index = apps.firstIndex(where: { $0.id == app.id }) {
                    apps[index] = newValue
                }
            }
        )
    }
}

private struct SuperUserRow: View {
    @Binding var app: SuperUserApp

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(app.color)
                    .frame(width: 44, height: 44)
                Image(systemName: app.symbol)
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(.white)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(app.name)
                    .font(.body.weight(.medium))
                    .foregroundStyle(KSU.onSurface)
                Text(app.package)
                    .font(.caption)
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .lineLimit(1)
            }
            Spacer(minLength: 8)
            Toggle("", isOn: $app.granted)
                .labelsHidden()
                .tint(KSU.primary)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
    }
}
