import SwiftUI

struct HomeView: View {
    @Binding var tabSelection: KSUTab
    @State private var mockAlert: String? = nil
    @State private var showInstall: Bool = false

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixTopBar("KernelSU") {
                    Menu {
                        Button("安装 KernelSU") { showInstall = true }
                        Divider()
                        Button("重启") { mockAlert = "重启" }
                        Button("软重启") { mockAlert = "软重启" }
                        Button("重启到 Recovery") { mockAlert = "重启到 Recovery" }
                        Button("重启到 Bootloader") { mockAlert = "重启到 Bootloader" }
                    } label: {
                        GlassIconLabel(systemImage: "power")
                    }
                }

                MiuixNoticeCard(text: "自 v3.0.0 起 GKI 工作模式将仅用于测试环境，我们不建议用于日常使用，也不再提供镜像文件")

                NavigationLink {
                    InstallView()
                } label: {
                    StatusCard()
                }
                .buttonStyle(.plain)

                MiuixCard {
                    VStack(alignment: .leading, spacing: 24) {
                        MiuixInfoRow(systemImage: "tag", title: "管理器版本", content: "v3.3.2 (33320)")
                        MiuixInfoRow(systemImage: "cpu", title: "内核版本", content: "6.18.60-android17-9-00001-g4f2c9a1b")
                        MiuixInfoRow(systemImage: "iphone", title: "设备型号", content: "Pixel 9 Pro (tokay)")
                        MiuixInfoRow(systemImage: "fingerprint", title: "系统指纹", content: "google/tokay/tokay:17/BP4A.261105.012/14123456:user/release-keys")
                    }
                    .padding(16)
                }

                MiuixCard {
                    VStack(alignment: .leading, spacing: 24) {
                        MiuixInfoRow(systemImage: "checkmark.shield", title: "SELinux 状态", content: "强制执行")
                        MiuixInfoRow(systemImage: "line.3.horizontal.decrease.circle", title: "Seccomp 状态", content: "过滤模式")
                    }
                    .padding(16)
                }

                MiuixCard {
                    Link(destination: URL(string: "https://patreon.com/weishu")!) {
                        MiuixArrowRow(title: "支持开发", summary: "KernelSU 将保持免费开源，向开发者捐赠以表示支持", systemImage: "heart")
                    }
                    .buttonStyle(.plain)
                    Link(destination: URL(string: "https://kernelsu.org/guide/what-is-kernelsu.html")!) {
                        MiuixArrowRow(title: "了解 KernelSU", summary: "点击了解 KernelSU 的工作原理", systemImage: "book")
                    }
                    .buttonStyle(.plain)
                }

                Text("非官方 iOS UI 移植演示 · 仅界面模拟，不含 Root 功能")
                    .font(.system(size: 12))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .padding(.top, 4)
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
        .navigationDestination(isPresented: $showInstall) {
            InstallView()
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

private struct StatusCard: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            KSU.statusCard
            Text("工作中")
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(KSU.onSurface)
                .padding(.leading, 16)
                .padding(.top, 14)
            Text("版本：v3.3.2 (33320)")
                .font(.system(size: 15))
                .foregroundStyle(KSU.onSurface)
                .padding(.leading, 16)
                .padding(.top, 46)
            Text("LKM")
                .font(.system(size: 16, weight: .medium))
                .foregroundStyle(KSU.onSurface)
                .padding(.leading, 16)
                .padding(.bottom, 10)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
        }
        .frame(height: 108)
        .frame(maxWidth: .infinity)
        .overlay(alignment: .bottomTrailing) {
            Image(systemName: "checkmark.circle")
                .font(.system(size: 110, weight: .regular))
                .foregroundStyle(KSU.statusCheck.opacity(0.8))
                .offset(x: 30, y: 34)
        }
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
