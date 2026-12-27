import SwiftUI
import WidgetKit

@main
struct WristbitsApp: App {
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ClockView()
        }
        .onChange(of: scenePhase) { _, phase in
            // Opening the app is a manual way to refresh the complications.
            if phase == .active { WidgetCenter.shared.reloadAllTimelines() }
        }
    }
}
