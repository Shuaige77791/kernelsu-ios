import SwiftUI

struct HomeView: View {
    @State private var mockAlert: String? = nil

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 13) {
                KSUTopBar(title: "KernelSU") {
                    Menu {
                        Button("重启") { mockAlert = "重启" }
                        Button("软重启") { mockAlert = "软重启" }
                        Button("重启到 Recovery") { mockAlert = "重启到 Recovery" }
                        Button("重启到 Bootloader") { mockAlert = "重启到 Bootloader" }
                    } label: {
                        Image(systemName: "power")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(KSU.onSurface)
                            .frame(width: 42, height: 42)
                            .background(KSU.surfaceContainerHigh)
                            .clipShape(Circle())
                    }
                }

                NoticeCard(text: "自 v3.0.0 起 GKI 工作模式将仅用于测试环境，我们不建议用于日常使用，也不再提供镜像文件")

                StatusCard()

                KSUSectionHeader("系统信息")

                KSUCard {
                    KSUInfoRow(systemImage: "tag", title: "管理器版本", value: "v3.3.2 (33320)")
                    KSUSeparator(inset: 54)
                    KSUInfoRow(systemImage: "cpu", title: "内核版本", value: "6.18.60-android17-9-00001-g4f2c9a1b")
                    KSUSeparator(inset: 54)
                    KSUInfoRow(systemImage: "iphone", title: "设备型号", value: "Pixel 9 Pro (tokay)")
                    KSUSeparator(inset: 54)
                    KSUInfoRow(systemImage: "fingerprint", title: "系统指纹", value: "google/tokay/tokay:17/BP4A.261105.012/14123456:user/release-keys")
                }

                KSUCard {
                    KSUInfoRow(systemImage: "lock.shield", title: "SELinux 状态", value: "强制执行")
                    KSUSeparator(inset: 54)
                    KSUInfoRow(systemImage: "line.3.horizontal.decrease.circle", title: "Seccomp 状态", value: "过滤模式")
                }

                KSUSectionHeader("支持与帮助")

                KSUCard {
                    Link(destination: URL(string: "https://patreon.com/weishu")!) {
                        KSUActionRow(systemImage: "hand.raised.fill", title: "支持开发", subtitle: "KernelSU 将保持免费开源，向开发者捐赠以表示支持")
                    }
                    .buttonStyle(.plain)
                    KSUSeparator(inset: 54)
                    Link(destination: URL(string: "https://kernelsu.org/guide/what-is-kernelsu.html")!) {
                        KSUActionRow(systemImage: "book.fill", title: "了解 KernelSU", subtitle: "点击了解 KernelSU 的工作原理")
                    }
                    .buttonStyle(.plain)
                }

                Text("非官方 iOS UI 移植演示版 · 仅界面模拟，不含 Root 功能")
                    .font(.footnote)
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 4)
            }
            .padding(.horizontal, 16)
            .padding(.top, 2)
            .padding(.bottom, 16)
        }
        .background(KSU.background.ignoresSafeArea())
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

private struct StatusCard: View {
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 28))
                .foregroundStyle(KSU.onSecondaryContainer)
            VStack(alignment: .leading, spacing: 2) {
                Text("工作中")
                    .font(.headline)
                    .foregroundStyle(KSU.onSecondaryContainer)
                Text("版本：v3.3.2 (33320)")
                    .font(.subheadline)
                    .foregroundStyle(KSU.onSecondaryContainer.opacity(0.75))
            }
            Spacer(minLength: 8)
            Text("LKM")
                .font(.caption.weight(.bold))
                .foregroundStyle(KSU.onPrimary)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(KSU.primary)
                .clipShape(Capsule())
        }
        .padding(16)
        .background(KSU.secondaryContainer)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}
