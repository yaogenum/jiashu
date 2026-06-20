import MapKit
import SwiftUI

struct JourneyMapView: View {
    let model: AppModel
    @State private var cameraPosition: MapCameraPosition

    init(model: AppModel) {
        self.model = model
        let region = MKCoordinateRegion(
            center: model.journeys[0].coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.08, longitudeDelta: 0.08)
        )
        _cameraPosition = State(initialValue: .region(region))
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Map(position: $cameraPosition) {
                ForEach(model.journeys) { stop in
                    Marker(stop.title, coordinate: stop.coordinate)
                        .tint(Color(red: 0.12, green: 0.80, blue: 0.76))
                }
            }
            .mapStyle(.imagery(elevation: .realistic))
            .overlay(alignment: .topLeading) {
                VStack(alignment: .leading, spacing: 16) {
                    floatingCard
                    routeProgress
                }
                .padding(20)
            }

            bottomSheet
                .padding(16)
        }
        .ignoresSafeArea(edges: .top)
    }

    private var floatingCard: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text(model.journeys[1].title)
                    .font(.title3.bold())
                Text(model.journeys[1].subtitle)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Label("3D", systemImage: "globe.asia.australia.fill")
                .font(.headline.bold())
                .foregroundStyle(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 14)
                .background(Color(red: 0.12, green: 0.80, blue: 0.76))
                .clipShape(Capsule())
        }
        .padding(18)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
    }

    private var routeProgress: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("旅行地图")
                .font(.headline)
                .foregroundStyle(.white)

            ForEach(model.journeys) { stop in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(stop.title)
                            .font(.subheadline.weight(.semibold))
                        Spacer()
                        Text("\(Int(stop.progress * 100))%")
                            .font(.caption.bold())
                    }
                    ProgressView(value: stop.progress)
                        .tint(Color(red: 0.12, green: 0.80, blue: 0.76))
                }
                .foregroundStyle(.white)
            }
        }
        .padding(18)
        .background(Color.black.opacity(0.35))
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
    }

    private var bottomSheet: some View {
        VStack(spacing: 18) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(model.journeys[0].title)
                        .font(.title2.bold())
                    Text("\(model.journeys[0].subtitle) · 探索 \(Int(model.journeys[0].progress * 100))%")
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.up")
                    .font(.title2.bold())
                    .foregroundStyle(Color(red: 0.12, green: 0.80, blue: 0.76))
            }

            Text(model.journeys[0].note)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.secondary)

            HStack(spacing: 14) {
                mapAction("世界", "map.fill")
                mapAction("上传", "photo.badge.plus.fill")
                mapAction("身份", "person.crop.circle.fill")
            }
        }
        .padding(20)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 34, style: .continuous))
    }

    private func mapAction(_ title: String, _ symbol: String) -> some View {
        VStack(spacing: 10) {
            Image(systemName: symbol)
                .font(.title2.bold())
            Text(title)
                .font(.subheadline.weight(.semibold))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color.white.opacity(0.54))
        .clipShape(Capsule())
    }
}

#Preview {
    JourneyMapView(model: AppModel())
}
