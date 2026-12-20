import SwiftUI

struct RootView: View {
    @State private var selection: KSUTab = .home
    @AppStorage("themeMode") private var themeMode: Int = 0
    @AppStorage("automaticJailbreak") private var automaticJailbreak: Bool = false

    private var preferredScheme: ColorScheme? {
        if themeMode == 1 { return .light }
        if themeMode == 2 { return .dark }
        return nil
    }

    var body: some View {
        Group {
            switch selection {
            case .home:
                NavigationStack { HomeView(tabSelection: $selection) }
            case .superuser:
                NavigationStack { SuperUserView(tabSelection: $selection) }
            case .module:
                NavigationStack { ModuleView(tabSelection: $selection) }
            case .settings:
                NavigationStack { SettingsView(tabSelection: $selection) }
            }
        }
        .background(KSU.surface.ignoresSafeArea())
        .preferredColorScheme(preferredScheme)
        .tint(KSU.primary)
    }
}
