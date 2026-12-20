import SwiftUI

struct SuperUserView: View {
    @Binding var tabSelection: KSUTab
    @State private var apps: [SuperUserApp] = SuperUserApp.mock
    @State private var query: String = ""
    @State private var showSearch: Bool = false
    @State private var sortIndex: Int = 0
    @State private var sortReversed: Bool = false
    @State private var mockAlert: String? = nil

    private let sortTitles = ["按名称", "按包名", "按安装时间", "按更新时间"]

    private var filtered: [SuperUserApp] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        let base: [SuperUserApp]
        if q.isEmpty {
            base = apps
        } else {
            base = apps.filter {
                $0.name.localizedCaseInsensitiveContains(q) || $0.package.localizedCaseInsensitiveContains(q)
            }
        }
        let sorted: [SuperUserApp]
        switch sortIndex {
        case 1: sorted = base.sorted { $0.package < $1.package }
        case 2, 3: sorted = Array(base.reversed())
        default: sorted = base.sorted { $0.name < $1.name }
        }
        return sortReversed ? Array(sorted.reversed()) : sorted
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                HStack(spacing: 10) {
                    NavigationLink {
                        SulogView()
                    } label: {
                        GlassIconLabel(systemImage: "doc.text")
                    }
                    .buttonStyle(.plain)

                    Text("超级用户")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundStyle(KSU.onSurface)

                    Spacer(minLength: 6)

                    HStack(spacing: 8) {
                        GlassIconButton(systemImage: "magnifyingglass") {
                            withAnimation(.easeInOut(duration: 0.18)) {
                                showSearch.toggle()
                                if !showSearch { query = "" }
                            }
                        }
                        Menu {
                            ForEach(sortTitles.indices, id: \.self) { index in
                                Button {
                                    sortIndex = index
                                } label: {
                                    if sortIndex == index {
                                        Label(sortTitles[index], systemImage: "checkmark")
                                    } else {
                                        Text(sortTitles[index])
                                    }
                                }
                            }
                            Divider()
                            Button(sortReversed ? "取消倒序" : "倒序") { sortReversed.toggle() }
                        } label: {
                            GlassIconLabel(systemImage: "arrow.up.arrow.down")
                        }
                    }
                }
                .padding(.top, 4)
                .padding(.bottom, 2)

                if showSearch {
                    MiuixSearchField(text: $query, placeholder: "搜索应用")
                }

                LazyVStack(spacing: 12) {
                    if filtered.isEmpty {
                        MiuixCard {
                            Text("没有匹配的应用")
                                .font(.system(size: 14))
                                .foregroundStyle(KSU.onSurfaceVariantSummary)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 28)
                        }
                    } else {
                        ForEach(filtered) { app in
                            NavigationLink {
                                AppProfileView(apps: $apps, appID: app.id)
                            } label: {
                                GroupItemRow(app: app)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                Text("已授权 \(apps.filter { $0.granted }.count) / \(apps.count) 个应用 · 以上为本地模拟数据，不会授予任何真实权限。")
                    .font(.system(size: 12))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .padding(.top, 2)
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 16)
        }
        .background(KSU.surface.ignoresSafeArea())
        .safeAreaInset(edge: .bottom, spacing: 0) {
            MiuixTabBar(selection: $tabSelection)
        }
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

struct AppIconView: View {
    let symbol: String
    let color: Color
    var size: CGFloat = 48

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.25, style: .continuous)
                .fill(color)
                .frame(width: size, height: size)
            Image(systemName: symbol)
                .font(.system(size: size * 0.44, weight: .semibold))
                .foregroundStyle(.white)
        }
    }
}

private struct GroupItemRow: View {
    let app: SuperUserApp

    var body: some View {
        MiuixCard {
            HStack(spacing: 10) {
                AppIconView(symbol: app.symbol, color: app.color, size: 48)
                VStack(alignment: .leading, spacing: 2) {
                    Text(app.name)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(KSU.onSurface)
                        .lineLimit(1)
                    Text(app.package)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                        .lineLimit(1)
                }
                Spacer(minLength: 8)
                if app.granted || app.custom {
                    VStack(alignment: .trailing, spacing: 4) {
                        if app.granted {
                            MiuixTag(label: "ROOT",
                                     background: KSU.tertiaryContainer.opacity(0.6),
                                     foreground: KSU.onTertiaryContainer.opacity(0.8))
                        }
                        if app.custom {
                            MiuixTag(label: "CUSTOM",
                                     background: KSU.secondaryContainer.opacity(0.8),
                                     foreground: KSU.onSecondaryContainer)
                        }
                    }
                }
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(KSU.onSurfaceVariantActions)
                    .padding(.leading, 4)
            }
            .padding(.leading, 10)
            .padding(.trailing, 16)
            .padding(.vertical, 8)
        }
    }
}
