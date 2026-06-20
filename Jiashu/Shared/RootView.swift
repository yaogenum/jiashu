import SwiftUI

struct RootView: View {
    let model: AppModel

    var body: some View {
        TabView {
            HomeView(model: model)
                .tabItem {
                    Label("家人", systemImage: "person.2.fill")
                }

            MomentsView(model: model)
                .tabItem {
                    Label("Moments", systemImage: "sparkles.rectangle.stack.fill")
                }

            JourneyMapView(model: model)
                .tabItem {
                    Label("地图", systemImage: "map.fill")
                }
        }
        .tint(Color(red: 0.12, green: 0.80, blue: 0.76))
    }
}

#Preview {
    RootView(model: AppModel())
}
