import SwiftUI

@main
struct JiashuApp: App {
    @State private var appModel = AppModel()

    var body: some Scene {
        WindowGroup {
            RootView(model: appModel)
        }
    }
}
