import SwiftUI

struct ScriptRunView: View {
    @State private var choiceIndex: Int = 0
    @State private var enableDebug: Bool = true
    @State private var installAnyway: Bool = false
    @State private var running: Bool = false
    @State private var hasRun: Bool = false
    @State private var output: [String] = []
    @State private var mockAlert: String? = nil

    private let choices = ["标准模式", "兼容模式", "调试模式"]

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader("运行脚本") {
                    EmptyView()
                }

                MiuixCard {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Zygisk Next 安装脚本")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(KSU.onSurface)
                        Text("版本: v1.3.2\n作者: Dr-TSNG")
                            .font(.system(size: 13))
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                        Text("该脚本会检测当前 KernelSU 环境并安装 Zygisk Next 模块。")
                            .font(.system(size: 14))
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(16)
                }

                MiuixCard {
                    MiuixSwitchRow(title: "启用调试日志", summary: "运行脚本时输出更详细的日志", isOn: $enableDebug)
                }

                MiuixNoticeCard(text: "该脚本来自本地文件，请确认来源可信。\n最近一次运行：尚未运行")

                MiuixGroupLabel("脚本参数")
                MiuixCard {
                    Menu {
                        ForEach(choices.indices, id: \.self) { index in
                            Button(choices[index]) { choiceIndex = index }
                        }
                    } label: {
                        MiuixArrowRow(title: "安装模式", summary: "选择脚本的安装模式", trailingText: choices[choiceIndex])
                    }
                    .buttonStyle(.plain)

                    MiuixSwitchRow(title: "忽略本地校验", summary: "跳过脚本校验并继续安装", isOn: $installAnyway)
                }

                MiuixGroupLabel("脚本源码")
                MiuixConsole(lines: [
                    "#!/system/bin/sh",
                    "MODDIR=${0%/*}",
                    "ui_print \"- Installing Zygisk Next...\"",
                    "ui_print \"- Detected KernelSU\"",
                    "ui_print \"- Done\""
                ])

                Button {
                    runScript()
                } label: {
                    Text(running ? "运行中…" : "运行")
                        .font(.system(size: 17, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 13)
                        .background(running ? KSU.secondaryContainer : KSU.primary)
                        .foregroundStyle(running ? KSU.onSurfaceVariantSummary : KSU.onPrimary)
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
                .disabled(running)

                if hasRun {
                    MiuixConsole(lines: output)
                }

                MiuixNoticeCard(text: "仅界面演示：不会真正执行脚本。")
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

    private func runScript() {
        running = true
        hasRun = true
        output = []
        let lines: [String] = [
            "[-] Checking environment...",
            "[-] KernelSU detected: v3.3.2",
            "[-] Device: Pixel 9 Pro (tokay)",
            "[-] Mode: \(choices[choiceIndex])",
            enableDebug ? "[D] debug logging enabled" : "[D] debug logging disabled",
            "[-] Installing Zygisk Next...",
            "[-] Creating module directory",
            "[-] Copying files...",
            "[-] Done. Reboot to take effect."
        ]
        for (index, line) in lines.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index + 1) * 0.35) {
                output.append(line)
                if index == lines.count - 1 {
                    running = false
                }
            }
        }
    }
}

struct ExecuteModuleActionView: View {
    let moduleName: String
    @State private var running: Bool = false
    @State private var lines: [String] = ["[action] waiting to run action.sh ..."]
    @State private var mockAlert: String? = nil

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader("\(moduleName) · 执行") {
                    HStack(spacing: 8) {
                        GlassIconButton(systemImage: "square.and.arrow.up") {
                            mockAlert = "保存日志"
                        }
                        GlassIconButton(systemImage: "trash") {
                            lines = []
                        }
                    }
                }

                MiuixCard {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(moduleName)
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(KSU.onSurface)
                        Text("执行模块的 action.sh 脚本")
                            .font(.system(size: 14))
                            .foregroundStyle(KSU.onSurfaceVariantSummary)
                    }
                    .padding(16)
                }

                MiuixConsole(lines: lines)

                HStack(spacing: 12) {
                    Button {
                        toggleRun()
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: running ? "stop.fill" : "play.fill")
                            Text(running ? "停止" : "运行")
                        }
                        .font(.system(size: 17, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 13)
                        .background(running ? KSU.errorContainer : KSU.primary)
                        .foregroundStyle(running ? KSU.error : KSU.onPrimary)
                        .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }

                MiuixNoticeCard(text: "仅界面演示：不会真正执行 action.sh。")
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

    private func toggleRun() {
        if running {
            running = false
            lines.append("[action] stopped by user")
            return
        }
        running = true
        lines.append("[action] running action.sh ...")
        let steps = [
            "[action] current module: \(moduleName)",
            "[action] checking environment",
            "[action] applying changes",
            "[action] done (exit code 0)"
        ]
        for (index, step) in steps.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(index + 1) * 0.5) {
                if running {
                    lines.append(step)
                    if index == steps.count - 1 {
                        running = false
                    }
                }
            }
        }
    }
}
