import SwiftUI

struct SuperUserView: View {
    @State private var apps: [SuperUserApp] = SuperUserApp.mock
    @State private var query: String = ""
    @State private var showSearch: Bool = false
    @State private var profileAppID: UUID? = nil
    @State private var mockAlert: String? = nil

    private var filtered: [SuperUserApp] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        if q.isEmpty { return apps }
        return apps.filter {
            $0.name.localizedCaseInsensitiveContains(q) || $0.package.localizedCaseInsensitiveContains(q)
        }
    }

    private var profileBinding: Binding<SuperUserApp?> {
        Binding(
            get: { apps.first(where: { $0.id == profileAppID }) },
            set: { if $0 == nil { profileAppID = nil } }
        )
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
                        GlassIconButton(systemImage: "arrow.up.arrow.down") {
                            mockAlert = "排序"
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
                            Button {
                                profileAppID = app.id
                            } label: {
                                GroupItemRow(app: app)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                Text("以上为本地模拟数据，不会授予任何真实权限。")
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
        .sheet(item: profileBinding) { app in
            AppProfileSheet(apps: $apps, appID: app.id)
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

private struct GroupItemRow: View {
    let app: SuperUserApp

    var body: some View {
        MiuixCard {
            HStack(spacing: 10) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(app.color)
                        .frame(width: 48, height: 48)
                    Image(systemName: app.symbol)
                        .font(.system(size: 21, weight: .semibold))
                        .foregroundStyle(.white)
                }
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

private struct AppProfileSheet: View {
    @Binding var apps: [SuperUserApp]
    let appID: UUID
    @Environment(\.dismiss) private var dismiss
    @State private var customProfile: Bool = false
    @State private var umount: Bool = false

    private var app: SuperUserApp? {
        apps.first(where: { $0.id == appID })
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                HStack(spacing: 10) {
                    Text(app?.name ?? "App Profile")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(KSU.onSurface)
                    Spacer()
                    Button("完成") { dismiss() }
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(KSU.primary)
                }
                .padding(.top, 8)

                if let app {
                    HStack(spacing: 12) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(app.color)
                                .frame(width: 48, height: 48)
                            Image(systemName: app.symbol)
                                .font(.system(size: 21, weight: .semibold))
                                .foregroundStyle(.white)
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text(app.name)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(KSU.onSurface)
                            Text(app.package)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(KSU.onSurfaceVariantSummary)
                        }
                        Spacer()
                    }
                    .padding(12)
                    .background(KSU.surfaceContainer)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                    MiuixCard {
                        MiuixSwitchRow(
                            title: "允许超级用户",
                            summary: "授予该应用 Root 权限",
                            isOn: Binding(
                                get: { apps.first(where: { $0.id == appID })?.granted ?? false },
                                set: { newValue in
                                    if let index = apps.firstIndex(where: { $0.id == appID }) {
                                        apps[index].granted = newValue
                                    }
                                }
                            )
                        )
                        MiuixSwitchRow(title: "自定义 App Profile", summary: "为该应用单独设置挂载与 SELinux 规则", isOn: $customProfile)
                        MiuixSwitchRow(title: "卸载模块", summary: "为本应用还原被模块修改过的文件", isOn: $umount)
                    }

                    MiuixNoticeCard(text: "仅界面演示：所有开关均为本地模拟，不会对任何应用生效。")
                }
            }
            .padding(.horizontal, 12)
            .padding(.bottom, 20)
        }
        .background(KSU.surface.ignoresSafeArea())
        .presentationDetents([.medium, .large])
    }
}
