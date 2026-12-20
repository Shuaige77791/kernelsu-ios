import SwiftUI

// MARK: - Cards & rows (Material 3 / Miuix style)

struct KSUCard<Content: View>: View {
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
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

struct KSUSeparator: View {
    var inset: CGFloat = 16

    var body: some View {
        Rectangle()
            .fill(KSU.outlineVariant.opacity(0.45))
            .frame(height: 1)
            .padding(.leading, inset)
    }
}

struct KSUSectionHeader: View {
    let title: String

    init(_ title: String) {
        self.title = title
    }

    var body: some View {
        Text(title)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(KSU.primary)
            .padding(.horizontal, 4)
            .padding(.top, 2)
    }
}

struct KSUTopBar<Trailing: View>: View {
    let title: String
    let trailing: Trailing

    init(title: String, @ViewBuilder trailing: () -> Trailing) {
        self.title = title
        self.trailing = trailing()
    }

    var body: some View {
        HStack(alignment: .center) {
            Text(title)
                .font(.system(size: 32, weight: .bold))
                .foregroundStyle(KSU.onSurface)
            Spacer(minLength: 8)
            trailing
        }
        .padding(.top, 8)
        .padding(.bottom, 2)
    }
}

extension KSUTopBar where Trailing == EmptyView {
    init(title: String) {
        self.title = title
        self.trailing = EmptyView()
    }
}

struct KSUIconButton: View {
    let systemImage: String
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(KSU.onSurface)
                .frame(width: 42, height: 42)
                .background(KSU.surfaceContainerHigh)
                .clipShape(Circle())
        }
        .buttonStyle(.plain)
    }
}

struct KSUInfoRow: View {
    let systemImage: String
    let title: String
    let value: String

    var body: some View {
        HStack(alignment: .center, spacing: 14) {
            Image(systemName: systemImage)
                .font(.system(size: 20))
                .foregroundStyle(KSU.onSurfaceVariant)
                .frame(width: 24)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .foregroundStyle(KSU.onSurface)
                Text(value)
                    .font(.footnote)
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

struct KSUActionRow: View {
    let systemImage: String
    let title: String
    var subtitle: String? = nil
    var trailingChevron: Bool = true

    var body: some View {
        HStack(alignment: .center, spacing: 14) {
            Image(systemName: systemImage)
                .font(.system(size: 20))
                .foregroundStyle(KSU.onSurfaceVariant)
                .frame(width: 24)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                    .foregroundStyle(KSU.onSurface)
                if let subtitle {
                    Text(subtitle)
                        .font(.footnote)
                        .foregroundStyle(KSU.onSurfaceVariant)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: 8)
            if trailingChevron {
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(KSU.onSurfaceVariant)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}

struct KSUToggleRow: View {
    let title: String
    var subtitle: String? = nil
    var systemImage: String? = nil
    @Binding var isOn: Bool

    var body: some View {
        HStack(alignment: .center, spacing: 14) {
            if let systemImage {
                Image(systemName: systemImage)
                    .font(.system(size: 20))
                    .foregroundStyle(KSU.onSurfaceVariant)
                    .frame(width: 24)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                    .foregroundStyle(KSU.onSurface)
                if let subtitle {
                    Text(subtitle)
                        .font(.footnote)
                        .foregroundStyle(KSU.onSurfaceVariant)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: 12)
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(KSU.primary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}

struct NoticeCard: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.footnote)
            .foregroundStyle(KSU.onTertiaryContainer)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(KSU.tertiaryContainer)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}

struct KSUSearchBar: View {
    @Binding var text: String
    var placeholder: String = "搜索"

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(KSU.onSurfaceVariant)
            TextField(placeholder, text: $text)
                .foregroundStyle(KSU.onSurface)
                .tint(KSU.primary)
            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(KSU.onSurfaceVariant)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(KSU.surfaceContainerHigh)
        .clipShape(Capsule())
    }
}

// MARK: - Bottom navigation bar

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
        case .module: return "puzzlepiece.extension"
        case .settings: return "gearshape"
        }
    }

    var selectedIcon: String {
        switch self {
        case .home: return "house.fill"
        case .superuser: return "shield.fill"
        case .module: return "puzzlepiece.extension.fill"
        case .settings: return "gearshape.fill"
        }
    }
}

struct KSUBottomBar: View {
    @Binding var selection: KSUTab

    var body: some View {
        HStack(spacing: 0) {
            ForEach(KSUTab.allCases) { tab in
                Button {
                    selection = tab
                } label: {
                    VStack(spacing: 4) {
                        ZStack {
                            Capsule()
                                .fill(selection == tab ? KSU.secondaryContainer : Color.clear)
                                .frame(width: 60, height: 32)
                            Image(systemName: selection == tab ? tab.selectedIcon : tab.icon)
                                .font(.system(size: 18, weight: selection == tab ? .semibold : .regular))
                                .foregroundStyle(selection == tab ? KSU.onSecondaryContainer : KSU.onSurfaceVariant)
                        }
                        Text(tab.title)
                            .font(.system(size: 11, weight: selection == tab ? .semibold : .medium))
                            .foregroundStyle(selection == tab ? KSU.onSurface : KSU.onSurfaceVariant)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 6)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.bottom, 2)
        .background(
            KSU.surfaceContainer
                .ignoresSafeArea(edges: .bottom)
        )
        .overlay(alignment: .top) {
            Rectangle()
                .fill(KSU.outlineVariant.opacity(0.4))
                .frame(height: 1)
        }
    }
}
