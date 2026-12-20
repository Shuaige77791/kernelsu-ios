import SwiftUI

struct AboutView: View {
    private var appVersion: String {
        let short = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        return "\(short) (\(build))"
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader("关于") {
                    EmptyView()
                }

                VStack(spacing: 14) {
                    Image("ksu_logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 88, height: 88)
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .padding(.top, 8)

                    VStack(spacing: 4) {
                        Text("KernelSU")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(KSU.onSurface)
                        Text("v3.3.2 · iOS UI 演示版 \(appVersion)")
                            .font(.system(size: 14))
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                    }

                    Text("KernelSU 是一个基于内核的 Android 设备 root 解决方案，自 v0.5.0 起正式支持 GKI。")
                        .font(.system(size: 15))
                        .foregroundStyle(KSU.onSurface)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 8)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)

                MiuixCard {
                    Link(destination: URL(string: "https://github.com/tiann/KernelSU")!) {
                        MiuixArrowRow(title: "GitHub 仓库", summary: "github.com/tiann/KernelSU")
                    }
                    .buttonStyle(.plain)
                    Link(destination: URL(string: "https://kernelsu.org")!) {
                        MiuixArrowRow(title: "官方网站", summary: "kernelsu.org")
                    }
                    .buttonStyle(.plain)
                    MiuixArrowRow(title: "开源许可证", summary: "GPL-3.0", showChevron: false)
                }

                MiuixNoticeCard(text: "免责声明：本应用为社区制作的非官方 iOS 界面移植演示，与 KernelSU 官方无关；仅复刻管理器界面，不含 root、内核模块或其他真实功能，所有数据均为本地模拟。")

                Text("界面与文案基于 tiann/KernelSU (GPL-3.0) 开源项目。")
                    .font(.system(size: 12))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .multilineTextAlignment(.center)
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
