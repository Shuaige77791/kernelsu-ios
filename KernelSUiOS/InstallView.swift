import SwiftUI

struct InstallView: View {
    @State private var methodIndex: Int = 0       // 0 在线下载, 1 选择本地文件
    @State private var partitionIndex: Int = 0
    @State private var forceBackup: Bool = false
    @State private var allowShell: Bool = false
    @State private var enableAdb: Bool = false
    @State private var advancedShown: Bool = false
    @State private var showFlash: Bool = false
    @State private var mockAlert: String? = nil

    private let partitions = ["boot_a", "boot_b", "init_boot_a", "init_boot_b"]
    private let methodTitles = ["在线下载", "选择本地文件"]
    private let methodSummaries = [
        "从 GitHub 下载对应版本的 LKM 并安装",
        "请选择要刷入的 boot 镜像或 LKM 文件"
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader("安装") {
                    EmptyView()
                }

                MiuixCard {
                    Menu {
                        Button("在线下载") { methodIndex = 0 }
                        Button("选择本地文件") { methodIndex = 1 }
                    } label: {
                        MiuixArrowRow(
                            title: "安装方式",
                            summary: methodSummaries[methodIndex],
                            trailingText: methodTitles[methodIndex]
                        )
                    }
                    .buttonStyle(.plain)
                }

                if methodIndex == 0 {
                    MiuixCard {
                        Menu {
                            ForEach(partitions.indices, id: \.self) { index in
                                Button(partitions[index]) { partitionIndex = index }
                            }
                        } label: {
                            MiuixArrowRow(
                                title: "选择分区",
                                summary: "选择要刷入的分区（当前槽位）",
                                trailingText: partitions[partitionIndex]
                            )
                        }
                        .buttonStyle(.plain)

                        MiuixSwitchRow(
                            title: "备份为原厂镜像",
                            summary: "请确保你选择的 boot 镜像是原厂镜像",
                            isOn: $forceBackup
                        )
                    }
                } else {
                    MiuixCard {
                        Button {
                            mockAlert = "选择本地 LKM 文件"
                        } label: {
                            MiuixArrowRow(
                                title: "使用本地 LKM 文件",
                                summary: "仅支持选择 .ko 文件"
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }

                MiuixCard {
                    Button {
                        withAnimation(.easeInOut(duration: 0.18)) {
                            advancedShown.toggle()
                        }
                    } label: {
                        MiuixArrowRow(
                            title: "高级选项",
                            summary: "允许 Shell 与 ADB 相关选项",
                            trailingText: advancedShown ? "收起" : "展开",
                            showChevron: true
                        )
                    }
                    .buttonStyle(.plain)

                    if advancedShown {
                        MiuixSwitchRow(
                            title: "允许 Shell",
                            summary: "允许通过 KernelSU 的 shell 执行命令",
                            isOn: $allowShell
                        )
                        MiuixSwitchRow(
                            title: "启用 ADB",
                            summary: "在启动时以 Root 权限运行 adbd",
                            isOn: $enableAdb
                        )
                    }
                }

                MiuixNoticeCard(text: "仅界面演示：不会真正下载、修补或刷入任何镜像。")

                Button {
                    showFlash = true
                } label: {
                    Text("下一步")
                        .font(.system(size: 17, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 13)
                        .background(KSU.primary)
                        .foregroundStyle(KSU.onPrimary)
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
                .padding(.top, 4)
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $showFlash) {
            FlashView()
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

struct FlashView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var phase: Int = 0           // 0 刷写中, 1 刷写完成
    @State private var progress: Double = 0.0
    @State private var logs: [String] = [
        "[flash] target partition: boot_a",
        "[flash] preparing LKM image..."
    ]
    @State private var started: Bool = false
    @State private var mockAlert: String? = nil

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader(phase == 0 ? "刷写中" : "刷写完成") {
                    EmptyView()
                }

                MiuixCard {
                    HStack(spacing: 14) {
                        Image(systemName: phase == 0 ? "arrow.triangle.2.circlepath" : "checkmark.circle.fill")
                            .font(.system(size: 30))
                            .foregroundStyle(phase == 0 ? KSU.primary : KSU.statusCheck)
                        VStack(alignment: .leading, spacing: 3) {
                            Text(phase == 0 ? "正在刷写分区" : "刷写完成")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundStyle(KSU.onSurface)
                            Text(phase == 0 ? "请勿断开电源或重启设备" : "已成功刷入 boot 分区，重启后生效")
                                .font(.system(size: 13))
                                .foregroundStyle(KSU.onSurfaceVariantSummary)
                        }
                        Spacer(minLength: 0)
                    }
                    .padding(16)
                }

                ProgressView(value: progress)
                    .tint(KSU.primary)
                    .padding(.horizontal, 4)

                MiuixConsole(lines: logs)

                if phase == 1 {
                    HStack(spacing: 12) {
                        Button {
                            mockAlert = "重启"
                        } label: {
                            Text("重启")
                                .font(.system(size: 17, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 13)
                                .background(KSU.primary)
                                .foregroundStyle(KSU.onPrimary)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)

                        Button {
                            dismiss()
                        } label: {
                            Text("关闭")
                                .font(.system(size: 17, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 13)
                                .background(KSU.secondaryContainer)
                                .foregroundStyle(KSU.onSurface)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.top, 4)
                }
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
        .onAppear(perform: startIfNeeded)
        .alert("仅界面演示", isPresented: Binding(
            get: { mockAlert != nil },
            set: { if !$0 { mockAlert = nil } }
        )) {
            Button("好", role: .cancel) {}
        } message: {
            Text("模拟操作：\(mockAlert ?? "")。本应用仅展示界面，不会真正执行该操作。")
        }
    }

    private func startIfNeeded() {
        if started { return }
        started = true
        let steps: [(Double, String)] = [
            (0.25, "[flash] writing boot_a (25%)"),
            (0.55, "[flash] writing boot_a (55%)"),
            (0.85, "[flash] verifying checksum..."),
            (1.0, "[flash] done. reboot to take effect.")
        ]
        for (index, step) in steps.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index + 1) * 0.6) {
                progress = step.0
                logs.append(step.1)
                if step.0 >= 1.0 {
                    phase = 1
                }
            }
        }
    }
}
