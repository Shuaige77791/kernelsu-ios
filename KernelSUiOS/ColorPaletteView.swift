import SwiftUI

struct ColorPaletteView: View {
    @AppStorage("themeMode") private var themeMode: Int = 0
    @AppStorage("monet") private var monet: Bool = false
    @AppStorage("keyColorIndex") private var keyColorIndex: Int = 0
    @AppStorage("paletteStyleIndex") private var paletteStyleIndex: Int = 0
    @AppStorage("colorSpecIndex") private var colorSpecIndex: Int = 0
    @AppStorage("pureBlack") private var pureBlack: Bool = false
    @AppStorage("enableBlur") private var enableBlur: Bool = true
    @AppStorage("pageScaleIndex") private var pageScaleIndex: Int = 3
    @AppStorage("floatingBarStyle") private var floatingBarStyle: Int = 0
    @AppStorage("navBadge") private var navBadge: Bool = true
    @AppStorage("predictiveBack") private var predictiveBack: Bool = false
    @AppStorage("swipeDismiss") private var swipeDismiss: Bool = true
    @AppStorage("pagerGesture") private var pagerGesture: Int = 0
    @AppStorage("moduleDescLines") private var moduleDescLines: Int = 3

    private let keyColors = ["默认", "红色", "粉色", "紫色", "深紫", "靛青", "蓝色", "青色", "蓝绿", "绿色", "黄色", "琥珀", "橙色", "棕色", "灰蓝", "樱花"]
    private let paletteStyles = ["TonalSpot", "Neutral", "Vibrant", "Expressive", "Rainbow", "FruitSalad", "Monochrome", "Fidelity", "Content", "Cmf"]
    private let colorSpecs = ["2021", "2025"]
    private let pageScales = ["85%", "90%", "95%", "100%", "105%", "110%"]
    private let barStyles = ["默认", "iOS"]
    private let gestureModes = ["默认", "跨轴拦截"]
    private let lineChoices = [2, 3, 4, 5]

    private var followSystemBinding: Binding<Bool> {
        Binding(
            get: { themeMode == 0 },
            set: { isOn in themeMode = isOn ? 0 : (themeMode == 0 ? 1 : themeMode) }
        )
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                MiuixNavHeader("主题设置") {
                    EmptyView()
                }

                HStack(spacing: 12) {
                    modePreviewTile(dark: false, title: "浅色")
                    modePreviewTile(dark: true, title: "深色")
                }

                MiuixCard {
                    MiuixSwitchRow(title: "跟随系统", summary: "自动跟随系统的深色模式", isOn: followSystemBinding)
                }

                MiuixCard {
                    MiuixSwitchRow(title: "启用 Monet 颜色", summary: "根据壁纸动态取色（Material You）", isOn: $monet)

                    Menu {
                        ForEach(keyColors.indices, id: \.self) { index in
                            Button(keyColors[index]) { keyColorIndex = index }
                        }
                    } label: {
                        MiuixArrowRow(title: "强调色", summary: "主题的种子颜色", trailingText: keyColors[min(max(keyColorIndex, 0), keyColors.count - 1)])
                    }
                    .buttonStyle(.plain)

                    Menu {
                        ForEach(paletteStyles.indices, id: \.self) { index in
                            Button(paletteStyles[index]) { paletteStyleIndex = index }
                        }
                    } label: {
                        MiuixArrowRow(title: "色彩风格", summary: "Material Color Utilities 配色方案", trailingText: paletteStyles[min(max(paletteStyleIndex, 0), paletteStyles.count - 1)])
                    }
                    .buttonStyle(.plain)

                    Menu {
                        ForEach(colorSpecs.indices, id: \.self) { index in
                            Button(colorSpecs[index]) { colorSpecIndex = index }
                        }
                    } label: {
                        MiuixArrowRow(title: "色彩标准", summary: "Material Color Utilities 规范版本", trailingText: colorSpecs[min(max(colorSpecIndex, 0), colorSpecs.count - 1)])
                    }
                    .buttonStyle(.plain)

                    MiuixSwitchRow(title: "纯黑背景", summary: "深色模式下使用纯黑背景", isOn: $pureBlack)
                }

                MiuixGroupLabel("界面")
                MiuixCard {
                    MiuixSwitchRow(title: "模糊", summary: "启用顶栏和底栏的模糊效果", isOn: $enableBlur)

                    Menu {
                        ForEach(pageScales.indices, id: \.self) { index in
                            Button(pageScales[index]) { pageScaleIndex = index }
                        }
                    } label: {
                        MiuixArrowRow(title: "界面缩放", summary: "调整全局显示比例", trailingText: pageScales[min(max(pageScaleIndex, 0), pageScales.count - 1)])
                    }
                    .buttonStyle(.plain)
                }

                MiuixGroupLabel("导航")
                MiuixCard {
                    Menu {
                        ForEach(barStyles.indices, id: \.self) { index in
                            Button(barStyles[index]) { floatingBarStyle = index }
                        }
                    } label: {
                        MiuixArrowRow(title: "悬浮底栏", summary: "选择底部导航栏的样式", trailingText: barStyles[min(max(floatingBarStyle, 0), barStyles.count - 1)])
                    }
                    .buttonStyle(.plain)

                    MiuixSwitchRow(title: "导航栏角标", summary: "在导航栏显示已授权应用和已启用模块数量", isOn: $navBadge)
                    MiuixSwitchRow(title: "预测性返回手势", summary: "启用对预测性返回手势的支持", isOn: $predictiveBack)
                    MiuixSwitchRow(title: "横移返回手势", summary: "从屏幕边缘横移返回上一页", isOn: $swipeDismiss)

                    Menu {
                        ForEach(gestureModes.indices, id: \.self) { index in
                            Button(gestureModes[index]) { pagerGesture = index }
                        }
                    } label: {
                        MiuixArrowRow(title: "页面切换手势", summary: "页面切换手势的拦截方式", trailingText: gestureModes[min(max(pagerGesture, 0), gestureModes.count - 1)])
                    }
                    .buttonStyle(.plain)
                }

                MiuixGroupLabel("模块")
                MiuixCard {
                    Menu {
                        ForEach(lineChoices, id: \.self) { value in
                            Button("\(value) 行") { moduleDescLines = value }
                        }
                    } label: {
                        MiuixArrowRow(title: "模块描述最大行数", summary: "超出行数的描述自动折叠，点按卡片展开全文", trailingText: "\(moduleDescLines) 行")
                    }
                    .buttonStyle(.plain)
                }

                Text("以上设置项仅作界面演示，部分选项不影响本演示版的显示。")
                    .font(.system(size: 12))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .padding(.top, 4)
            }
            .padding(.horizontal, 12)
            .padding(.top, 2)
            .padding(.bottom, 24)
        }
        .background(KSU.surface.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .navigationBarBackButtonHidden(true)
    }

    private func modePreviewTile(dark: Bool, title: String) -> some View {
        let selected = dark ? (themeMode == 2) : (themeMode == 1)
        let bg = dark ? Color(red: 0.07, green: 0.07, blue: 0.08) : Color(red: 0.96, green: 0.96, blue: 0.97)
        let card = dark ? Color(red: 0.16, green: 0.16, blue: 0.17) : Color.white
        let line = dark ? Color.white.opacity(0.35) : Color.black.opacity(0.5)
        return Button {
            themeMode = dark ? 2 : 1
        } label: {
            VStack(spacing: 6) {
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(bg)
                    VStack(alignment: .leading, spacing: 6) {
                        RoundedRectangle(cornerRadius: 3)
                            .fill(line)
                            .frame(width: 44, height: 7)
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill(card)
                            .frame(height: 38)
                            .overlay(alignment: .leading) {
                                VStack(alignment: .leading, spacing: 4) {
                                    RoundedRectangle(cornerRadius: 2).fill(line.opacity(0.7)).frame(width: 50, height: 5)
                                    RoundedRectangle(cornerRadius: 2).fill(line.opacity(0.4)).frame(width: 32, height: 5)
                                }
                                .padding(.leading, 10)
                            }
                    }
                    .padding(12)
                }
                .frame(height: 92)
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(selected ? KSU.primary : Color.clear, lineWidth: 2.5)
                )

                Text(title)
                    .font(.system(size: 14, weight: selected ? .semibold : .medium))
                    .foregroundStyle(selected ? KSU.primary : KSU.onSurfaceVariantSummary)
            }
        }
        .buttonStyle(.plain)
    }
}
