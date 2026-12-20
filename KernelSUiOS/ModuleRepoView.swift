import SwiftUI

struct ModuleRepoView: View {
    @State private var sortIndex: Int = 0
    @State private var mockAlert: String? = nil

    private let sortTitles = ["更新时间", "名称", "星标数"]

    private var sortedModules: [RepoModule] {
        let list = RepoModule.mock
        switch sortIndex {
        case 1: return list.sorted { $0.name < $1.name }
        case 2: return list.sorted { $0.stars > $1.stars }
        default: return list
        }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader("模块仓库") {
                    HStack(spacing: 8) {
                        GlassIconButton(systemImage: "arrow.clockwise") {
                            mockAlert = "刷新模块仓库"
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
                        } label: {
                            GlassIconLabel(systemImage: "arrow.up.arrow.down")
                        }
                    }
                }

                LazyVStack(spacing: 12) {
                    ForEach(sortedModules) { module in
                        NavigationLink {
                            ModuleRepoDetailView(module: module)
                        } label: {
                            RepoModuleCard(module: module)
                        }
                        .buttonStyle(.plain)
                    }
                }

                Text("共 \(RepoModule.mock.count) 个模块 · 本地模拟数据，仅作界面演示")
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

private struct RepoModuleCard: View {
    let module: RepoModule

    var body: some View {
        MiuixCard {
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .top, spacing: 10) {
                    AppIconView(symbol: module.symbol, color: module.color, size: 40)
                    VStack(alignment: .leading, spacing: 2) {
                        HStack(spacing: 6) {
                            Text(module.name)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(KSU.onSurface)
                            if module.updateAvailable {
                                MiuixTag(label: "可更新",
                                         background: KSU.tertiaryContainer.opacity(0.6),
                                         foreground: KSU.onTertiaryContainer.opacity(0.8))
                            } else if module.installedVersion != nil {
                                MiuixTag(label: "已安装",
                                         background: KSU.secondaryContainer.opacity(0.8),
                                         foreground: KSU.onSurfaceVariantSummary)
                            }
                            if module.isScript {
                                MiuixTag(label: "脚本",
                                         background: KSU.noticeBackground,
                                         foreground: KSU.noticeText)
                            }
                        }
                        Text("作者: \(module.authors)")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                    }
                    Spacer(minLength: 8)
                    HStack(spacing: 3) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 11))
                        Text("\(module.stars)")
                            .font(.system(size: 12, weight: .medium).monospacedDigit())
                    }
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                }

                Text(module.summary)
                    .font(.system(size: 14))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .fixedSize(horizontal: false, vertical: true)

                HStack(spacing: 6) {
                    ForEach(module.tags, id: \.self) { tag in
                        MiuixTag(label: tag,
                                 background: KSU.secondaryContainer.opacity(0.7),
                                 foreground: KSU.onSurfaceVariantSummary)
                    }
                    Spacer(minLength: 8)
                    Text("v\(module.version)")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(KSU.onSurfaceVariantActions)
                }
            }
            .padding(16)
        }
    }
}

struct ModuleRepoDetailView: View {
    let module: RepoModule
    @State private var tab: Int = 0
    @State private var mockAlert: String? = nil

    private let tabs = ["简介", "发布版本", "信息"]

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader(module.name) {
                    Menu {
                        Button("在浏览器打开源码") { mockAlert = "在浏览器打开源码" }
                        Button("刷新详情") { mockAlert = "刷新详情" }
                    } label: {
                        GlassIconLabel(systemImage: "ellipsis")
                    }
                }

                MiuixCard {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(alignment: .top, spacing: 12) {
                            AppIconView(symbol: module.symbol, color: module.color, size: 48)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(module.name)
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundStyle(KSU.onSurface)
                                Text("作者: \(module.authors)")
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                                Text("最新版本: \(module.version)")
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                            }
                            Spacer(minLength: 8)
                            HStack(spacing: 3) {
                                Image(systemName: "star.fill")
                                    .font(.system(size: 11))
                                Text("\(module.stars)")
                                    .font(.system(size: 12, weight: .medium).monospacedDigit())
                            }
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                        }
                        Text(module.summary)
                            .font(.system(size: 14))
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(16)
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(tabs.indices, id: \.self) { index in
                            Button {
                                tab = index
                            } label: {
                                Text(tabs[index])
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundStyle(tab == index ? Color.white : KSU.onSurface)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(tab == index ? KSU.primary : KSU.surfaceContainer)
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 2)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                switch tab {
                case 0:
                    MiuixCard {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(Array(module.readme.components(separatedBy: "\n").enumerated()), id: \.offset) { _, line in
                                if line.hasPrefix("# ") {
                                    Text(String(line.dropFirst(2)))
                                        .font(.system(size: 17, weight: .bold))
                                        .foregroundStyle(KSU.onSurface)
                                } else if line.hasPrefix("## ") {
                                    Text(String(line.dropFirst(3)))
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundStyle(KSU.onSurface)
                                        .padding(.top, 4)
                                } else {
                                    Text(line)
                                        .font(.system(size: 14))
                                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                            }
                        }
                        .padding(16)
                    }
                case 1:
                    LazyVStack(spacing: 12) {
                        ForEach(module.releases) { rel in
                            MiuixCard {
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack(spacing: 6) {
                                        Text("v\(rel.version)")
                                            .font(.system(size: 17, weight: .semibold))
                                            .foregroundStyle(KSU.onSurface)
                                        if rel.isLatest {
                                            MiuixTag(label: "最新",
                                                     background: KSU.tertiaryContainer.opacity(0.6),
                                                     foreground: KSU.onTertiaryContainer.opacity(0.8))
                                        }
                                        Spacer()
                                        Text(rel.date)
                                            .font(.system(size: 12, weight: .medium))
                                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                                    }
                                    Text("\(rel.tag) · \(rel.zipName) · \(rel.size)")
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                                    HStack {
                                        MiuixTag(label: "不可变的 GitHub Release",
                                                 background: KSU.secondaryContainer.opacity(0.7),
                                                 foreground: KSU.onSurfaceVariantSummary)
                                        Spacer()
                                        if module.isScript {
                                            NavigationLink {
                                                ScriptRunView()
                                            } label: {
                                                Text("运行脚本")
                                                    .font(.system(size: 14, weight: .semibold))
                                                    .foregroundStyle(KSU.primary)
                                            }
                                            .buttonStyle(.plain)
                                        } else {
                                            Button(rel.isLatest && module.updateAvailable ? "更新" : "安装") {
                                                mockAlert = "安装 \(rel.zipName)"
                                            }
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundStyle(KSU.primary)
                                            .buttonStyle(.plain)
                                        }
                                    }
                                }
                                .padding(16)
                            }
                        }
                    }
                default:
                    MiuixCard {
                        VStack(alignment: .leading, spacing: 14) {
                            repoInfoRow("版本", module.installedVersion.map { "\(module.version)（已安装 \($0)）" } ?? module.version)
                            repoInfoRow("标签", module.tags.joined(separator: ", "))
                            repoInfoRow("GitHub 星标", "\(module.stars)")
                            repoInfoRow("许可证", module.license)
                            repoInfoRow("主页", module.homepage)
                            repoInfoRow("支持", module.homepage)
                            repoInfoRow("作者", module.authors)
                            repoInfoRow("源码", "\(module.sourceUrl) · 提交 \(module.sourceCommit.prefix(12))")
                            repoInfoRow("完整性", "仅从不可变的 GitHub Release 下载，安装前会校验记录的文件大小和 SHA-256")
                        }
                        .padding(16)
                    }
                }
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .alert("仅界面演示", isPresented: Binding(
            get: { mockAlert != nil },
            set: { if !$0 { mockAlert = nil } }
        )) {
            Button("好", role: .cancel) {}
        } message: {
            Text("模拟操作：\(mockAlert ?? "")。本应用仅展示界面，不会真正执行该操作。")
        }
    }

    private func repoInfoRow(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(KSU.onSurface)
            Text(value)
                .font(.system(size: 13))
                .foregroundStyle(KSU.onSurfaceVariantSummary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
