import SwiftUI

// MARK: - Cards

struct MiuixCard<Content: View>: View {
    @ViewBuilder let content: () -> Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(KSU.surfaceContainer)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

struct MiuixDivider: View {
    var inset: CGFloat = 16

    var body: some View {
        Rectangle()
            .fill(KSU.dividerLine)
            .frame(height: 0.6)
            .padding(.leading, inset)
    }
}

// MARK: - Glass buttons & labels

struct GlassIconLabel: View {
    let systemImage: String
    var size: CGFloat = 40

    var body: some View {
        Image(systemName: systemImage)
            .font(.system(size: 17, weight: .semibold))
            .foregroundStyle(KSU.onSurface)
            .frame(width: size, height: size)
            .background(
                ZStack {
                    Circle().fill(.ultraThinMaterial)
                    Circle().fill(KSU.glassFill)
                }
            )
            .overlay(
                Circle().stroke(KSU.glassStroke, lineWidth: 0.8)
            )
            .clipShape(Circle())
    }
}

struct GlassIconButton: View {
    let systemImage: String
    var size: CGFloat = 40
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            GlassIconLabel(systemImage: systemImage, size: size)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Top bar

struct MiuixTopBar<Trailing: View>: View {
    let title: String
    var leading: AnyView? = nil
    let trailing: Trailing

    init(_ title: String, leading: AnyView? = nil, @ViewBuilder trailing: () -> Trailing) {
        self.title = title
        self.leading = leading
        self.trailing = trailing()
    }

    var body: some View {
        HStack(spacing: 10) {
            if let leading {
                leading
            }
            Text(title)
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(KSU.onSurface)
            Spacer(minLength: 6)
            trailing
        }
        .padding(.top, 4)
        .padding(.bottom, 2)
    }
}

/// Header used on pushed pages (no system navigation bar): glass back button + title.
struct MiuixNavHeader<Trailing: View>: View {
    let title: String
    let trailing: Trailing
    @Environment(\.dismiss) private var dismiss

    init(_ title: String, @ViewBuilder trailing: () -> Trailing) {
        self.title = title
        self.trailing = trailing()
    }

    var body: some View {
        HStack(spacing: 10) {
            Button {
                dismiss()
            } label: {
                GlassIconLabel(systemImage: "chevron.left")
            }
            .buttonStyle(.plain)
            Text(title)
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(KSU.onSurface)
            Spacer(minLength: 6)
            trailing
        }
        .padding(.top, 4)
        .padding(.bottom, 2)
    }
}

// MARK: - Preference rows (BasicComponent / ArrowPreference / SwitchPreference)

struct MiuixSwitchRow: View {
    let title: String
    var summary: String? = nil
    var systemImage: String? = nil
    @Binding var isOn: Bool

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            if let systemImage {
                Image(systemName: systemImage)
                    .font(.system(size: 20))
                    .foregroundStyle(KSU.onSurface)
                    .frame(width: 26)
            }
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(KSU.onSurface)
                if let summary {
                    Text(summary)
                        .font(.system(size: 14))
                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: 10)
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(KSU.primary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 13)
    }
}

struct MiuixArrowRow: View {
    let title: String
    var summary: String? = nil
    var systemImage: String? = nil
    var trailingText: String? = nil
    var showChevron: Bool = true

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            if let systemImage {
                Image(systemName: systemImage)
                    .font(.system(size: 20))
                    .foregroundStyle(KSU.onSurface)
                    .frame(width: 26)
            }
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(KSU.onSurface)
                if let summary {
                    Text(summary)
                        .font(.system(size: 14))
                        .foregroundStyle(KSU.onSurfaceVariantSummary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: 10)
            if let trailingText {
                Text(trailingText)
                    .font(.system(size: 15))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
            }
            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(KSU.onSurfaceVariantActions)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 13)
        .contentShape(Rectangle())
    }
}

/// Info block used inside the Home information cards.
struct MiuixInfoRow: View {
    let systemImage: String
    let title: String
    let content: String

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 21))
                .foregroundStyle(KSU.onSurface)
                .frame(width: 26)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(KSU.onSurface)
                Text(content)
                    .font(.system(size: 14))
                    .foregroundStyle(KSU.onSurfaceVariantSummary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
    }
}

// MARK: - Notice card (WarningCard Miuix)

struct MiuixNoticeCard: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 14))
            .foregroundStyle(KSU.noticeText)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(KSU.noticeBackground)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

// MARK: - Tags & search

struct MiuixTag: View {
    let label: String
    var background: Color
    var foreground: Color

    var body: some View {
        Text(label)
            .font(.system(size: 11, weight: .bold))
            .foregroundStyle(foreground)
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
    }
}

struct MiuixSearchField: View {
    @Binding var text: String
    var placeholder: String = "搜索"

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(KSU.onSurfaceVariantSummary)
            TextField(placeholder, text: $text)
                .font(.system(size: 16))
                .foregroundStyle(KSU.onSurface)
                .tint(KSU.primary)
            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(KSU.onSurfaceVariantActions)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 11)
        .background(KSU.surfaceContainer)
        .clipShape(Capsule())
    }
}

// MARK: - Group label / FAB / field / console

struct MiuixGroupLabel: View {
    let text: String

    init(_ text: String) {
        self.text = text
    }

    var body: some View {
        Text(text)
            .font(.system(size: 14, weight: .semibold))
            .foregroundStyle(KSU.onSurfaceVariantSummary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 6)
            .padding(.top, 4)
    }
}

struct GlassFABButton: View {
    let systemImage: String
    var tint: Color = KSU.primary
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: 56, height: 56)
                .background(
                    ZStack {
                        Circle().fill(.ultraThinMaterial)
                        Circle().fill(KSU.glassStrong)
                    }
                )
                .overlay(Circle().stroke(KSU.glassStroke, lineWidth: 0.8))
                .clipShape(Circle())
                .shadow(color: Color.black.opacity(0.18), radius: 12, x: 0, y: 4)
        }
        .buttonStyle(.plain)
    }
}

/// EditText used in TemplateEditor / Profile config.
struct MiuixField: View {
    let label: String
    @Binding var text: String
    var disabled: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label.uppercased())
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(KSU.onSurfaceVariantSummary)
            TextField("", text: $text)
                .font(.system(size: 16))
                .foregroundStyle(KSU.onSurface)
                .tint(KSU.primary)
                .disabled(disabled)
                .padding(.horizontal, 12)
                .padding(.vertical, 11)
                .background(KSU.surfaceContainerHigh)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}

/// Monospace terminal-like console used by Flash / ExecuteAction / ScriptRun.
struct MiuixConsole: View {
    let lines: [String]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 4) {
                ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                    Text(line)
                        .font(.system(size: 12, design: .monospaced))
                        .foregroundStyle(Color(white: 0.88))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .textSelection(.enabled)
                }
            }
            .padding(12)
        }
        .frame(maxWidth: .infinity, minHeight: 150, maxHeight: 280)
        .background(Color(red: 0.09, green: 0.09, blue: 0.10))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

// MARK: - Floating glass navigation bar (Miuix GlassNavigationBar)

enum KSUTab: Int, CaseIterable, Identifiable {
    case home, superuser, module, settings

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .home: return "主页"
        case .superuser: return "超级用户"
        case .module: return "模块"
        case .settings: return "设置"
        }
    }

    var icon: String {
        switch self {
        case .home: return "house"
        case .superuser: return "shield"
        case .module: return "square.grid.2x2"
        case .settings: return "gearshape"
        }
    }

    var selectedIcon: String {
        switch self {
        case .home: return "house.fill"
        case .superuser: return "shield.fill"
        case .module: return "square.grid.2x2.fill"
        case .settings: return "gearshape.fill"
        }
    }
}

struct MiuixTabBar: View {
    @Binding var selection: KSUTab

    var body: some View {
        HStack(spacing: 0) {
            ForEach(KSUTab.allCases) { tab in
                Button {
                    selection = tab
                } label: {
                    VStack(spacing: 2) {
                        Image(systemName: selection == tab ? tab.selectedIcon : tab.icon)
                            .font(.system(size: 21, weight: selection == tab ? .semibold : .regular))
                            .frame(height: 25)
                        Text(tab.title)
                            .font(.system(size: 11, weight: .medium))
                            .lineLimit(1)
                    }
                    .foregroundStyle(selection == tab ? KSU.primary : KSU.onSurfaceVariantSummary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .padding(.horizontal, 4)
                    .background(
                        Capsule()
                            .fill(selection == tab ? KSU.primary.opacity(0.13) : Color.clear)
                            .padding(.vertical, 3)
                    )
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 6)
        .padding(.vertical, 4)
        .background(
            ZStack {
                Capsule().fill(.ultraThinMaterial)
                Capsule().fill(KSU.glassFill)
            }
        )
        .overlay(
            Capsule().stroke(KSU.glassStroke, lineWidth: 0.8)
        )
        .clipShape(Capsule())
        .shadow(color: Color.black.opacity(0.12), radius: 14, x: 0, y: 6)
        .padding(.horizontal, 22)
        .padding(.bottom, 2)
    }
}
