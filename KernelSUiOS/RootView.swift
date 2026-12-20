import SwiftUI

struct RootView: View {
    @State private var selection: KSUTab = .home
    @AppStorage("themeMode") private var themeMode: Int = 0

    private var preferredScheme: ColorScheme? {
        if themeMode == 1 { return .light }
        if themeMode == 2 { return .dark }
        return nil
    }

    var body: some View {
        Group {
            switch selection {
            case .home:
                NavigationStack { HomeView() }
            case .superuser:
                NavigationStack { SuperUserView() }
            case .module:
                NavigationStack { ModuleView() }
            case .settings:
                NavigationStack { SettingsView() }
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            KSUBottomBar(selection: $selection)
        }
        .background(KSU.background.ignoresSafeArea())
        .preferredColorScheme(preferredScheme)
        .tint(KSU.primary)
    }
}
