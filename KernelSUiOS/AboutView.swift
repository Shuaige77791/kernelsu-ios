import SwiftUI

struct AboutView: View {
    private var appVersion: String {
        let short = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        return "\(short) (\(build))"
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Image("ksu_logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 96, height: 96)
                    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                    .padding(.top, 12)

                VStack(spacing: 4) {
                    Text("KernelSU")
                        .font(.title.bold())
                        .foregroundStyle(KSU.onSurface)
                    Text("v3.3.2 · iOS UI 演示版 \(appVersion)")
                        .font(.subheadline)
                        .foregroundStyle(KSU.onSurfaceVariant)
                }

                Text("KernelSU 是一个基于内核的 Android 设备 root 解决方案，自 v0.5.0 起正式支持 GKI。")
                    .font(.body)
                    .foregroundStyle(KSU.onSurface)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 8)

                KSUCard {
                    Link(destination: URL(string: "https://github.com/tiann/KernelSU")!) {
                        KSUActionRow(systemImage: "link", title: "GitHub 仓库", subtitle: "github.com/tiann/KernelSU")
                    }
                    .buttonStyle(.plain)
                    KSUSeparator(inset: 54)
                    Link(destination: URL(string: "https://kernelsu.org")!) {
                        KSUActionRow(systemImage: "globe", title: "官方网站", subtitle: "kernelsu.org")
                    }
                    .buttonStyle(.plain)
                    KSUSeparator(inset: 54)
                    KSUActionRow(systemImage: "doc.text", title: "开源许可证", subtitle: "GPL-3.0", trailingChevron: false)
                }

                NoticeCard(text: "免责声明：本应用为社区制作的非官方 iOS 界面移植演示，与 KernelSU 官方无关；仅复刻管理器界面，不含 root、内核模块或其他真实功能，所有数据均为本地模拟。")

                Text("界面与文案基于 tiann/KernelSU (GPL-3.0) 开源项目。")
                    .font(.footnote)
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 16)
            .padding(.bottom, 24)
        }
        .background(KSU.background.ignoresSafeArea())
        .navigationTitle("关于")
        .navigationBarTitleDisplayMode(.inline)
    }
}
