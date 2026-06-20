import MapKit
import SwiftUI

struct JourneyMapView: View {
    let model: AppModel

    @State private var cameraPosition: MapCameraPosition
    @State private var selectedCity = "香港"
    @State private var selectedMode = "真实 3D"
    @State private var panelExpanded = true

    private let cityOptions = ["上海", "东京", "香港"]
    private let modeOptions = ["真实 3D", "卡通沙盘"]
    private let tabItems = [
        MapTabItem(title: "世界", symbol: "map.fill", isActive: true),
        MapTabItem(title: "上传", symbol: "photo.badge.plus.fill", isActive: false),
        MapTabItem(title: "身份", symbol: "person.crop.circle.fill", isActive: false)
    ]

    init(model: AppModel) {
        self.model = model
        let region = MKCoordinateRegion(
            center: model.journeys[0].coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.08, longitudeDelta: 0.08)
        )
        _cameraPosition = State(initialValue: .region(region))
    }

    var body: some View {
        ZStack {
            mapLayer
            Color.black.opacity(0.16).ignoresSafeArea()
            contentOverlay
        }
        .toolbar(.hidden, for: .tabBar)
        .ignoresSafeArea()
    }

    private var mapLayer: some View {
        Map(position: $cameraPosition) {
            ForEach(model.journeys) { stop in
                Annotation(stop.title, coordinate: stop.coordinate) {
                    mapMarker(title: stop.title)
                }
            }
        }
        .mapStyle(.imagery(elevation: .realistic))
        .mapControlVisibility(.hidden)
    }

    private var contentOverlay: some View {
        VStack(spacing: 0) {
            topBar
                .padding(.horizontal, 20)
                .padding(.top, 18)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 14) {
                    headerCard
                    exploreCard
                    worldSelectorCard
                    placeSummaryCard
                    missionCard
                    destinationStrip
                    storyCard
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 170)
            }

            Spacer(minLength: 0)
        }
        .safeAreaInset(edge: .bottom) {
            floatingTabBar
                .padding(.horizontal, 18)
                .padding(.bottom, 10)
        }
    }

    private var topBar: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 6) {
                Text("12:13")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                HStack(spacing: 8) {
                    Image(systemName: "mappin.and.ellipse")
                        .foregroundStyle(accent)
                    Text("香港数字世界")
                        .font(.system(size: 13, weight: .semibold, design: .rounded))
                        .foregroundStyle(.black.opacity(0.84))
                    Spacer()
                    Text("3D")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(accent)
                        .clipShape(Capsule())
                }
                .padding(10)
                .background(glassBackground(opacity: 0.84))
            }

            Spacer()

            VStack(spacing: 12) {
                CircleIcon(symbol: "dot.radiowaves.left.and.right", label: "2D", accent: accent, filled: false)
                CircleIcon(symbol: "location.north.fill", label: "N", accent: .white, filled: true)
            }
        }
    }

    private var headerCard: some View {
        VStack(spacing: 12) {
            HStack {
                Text("探索面板")
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .foregroundStyle(.black.opacity(0.24))
                Spacer()
                Button {
                    panelExpanded.toggle()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: panelExpanded ? "chevron.down" : "chevron.up")
                        Text(panelExpanded ? "收起" : "展开")
                    }
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    .background(accent)
                    .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }

            if panelExpanded {
                VStack(spacing: 12) {
                    segmentedRow(options: cityOptions, selection: $selectedCity)
                    segmentedRow(options: modeOptions, selection: $selectedMode)

                    HStack(spacing: 10) {
                        metricPill("区域", "12")
                        metricPill("素材", "0")
                        metricPill("探索", "8%")
                    }
                }
            }
        }
        .padding(14)
        .background(glassBackground(opacity: 0.82))
    }

    private var exploreCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("香港数字世界")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                    Text("真实 3D · 当前中西区")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundStyle(.secondary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 6) {
                    Text("霓虹小舟")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                    Label("城市漫游中", systemImage: "figure.walk.motion")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundStyle(accent)
                }
            }

            Divider().overlay(Color.black.opacity(0.08))

            HStack {
                Label("追踪目标: 中环", systemImage: "scope")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(.black.opacity(0.84))
                Spacer()
                CircleIcon(symbol: "sparkles", label: nil, accent: .white, filled: true)
                    .frame(width: 56, height: 56)
                    .background(accent)
                    .clipShape(Circle())
            }

            Text("穿过天桥")
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(.secondary)
        }
        .padding(18)
        .background(glassBackground(opacity: 0.84))
    }

    private var worldSelectorCard: some View {
        HStack(spacing: 10) {
            ForEach(model.journeys.prefix(3)) { stop in
                VStack(alignment: .leading, spacing: 6) {
                    Text(stop.title.replacingOccurrences(of: "香港 · ", with: ""))
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                    Text(stop.subtitle)
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(14)
                .background(stop.id == model.journeys[0].id ? accent.opacity(0.18) : Color.white.opacity(0.82))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(stop.id == model.journeys[0].id ? accent : .clear, lineWidth: 2)
                )
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            }
        }
    }

    private var placeSummaryCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                ZStack {
                    Circle().fill(accent.opacity(0.18))
                    Image(systemName: "face.smiling.inverse")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(accent)
                }
                .frame(width: 56, height: 56)

                VStack(alignment: .leading, spacing: 4) {
                    Text("霓虹小舟 在中环")
                        .font(.system(size: 21, weight: .bold, design: .rounded))
                    Text("香港世界的城市核心，高楼、天桥、坡道和电车构成高密度生活场景。")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundStyle(.secondary)
                }
            }

            ProgressView(value: model.journeys[0].progress)
                .tint(accent)

            HStack(spacing: 10) {
                chip("穿过天桥")
                chip("采集高楼纹理")
                chip("寻找茶餐厅")
            }
        }
        .padding(18)
        .background(glassBackground(opacity: 0.88))
    }

    private var missionCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("旅行回忆路线")
                .font(.system(size: 19, weight: .bold, design: .rounded))
            ForEach(model.journeys) { stop in
                HStack(spacing: 12) {
                    Circle()
                        .fill(accent.opacity(0.20))
                        .overlay(
                            Circle()
                                .stroke(accent, lineWidth: 1.5)
                        )
                        .frame(width: 14, height: 14)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(stop.title)
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                        Text(stop.note)
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Text("\(Int(stop.progress * 100))%")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(accent)
                }
            }
        }
        .padding(18)
        .background(glassBackground(opacity: 0.80))
    }

    private var destinationStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                destinationCard(title: "中环", subtitle: "城市核心", color: accent)
                destinationCard(title: "维多利亚港", subtitle: "地标 · 0 素材", color: .orange)
                destinationCard(title: "太平山", subtitle: "地标 · 夜景", color: .orange)
            }
        }
    }

    private var storyCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("设计风格提取")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                Spacer()
                Text("玻璃感 · 青绿强调")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(accent)
            }

            Text("界面以卫星底图为主舞台，前景使用半透明磨砂卡片、圆角分段控件与浮动导航，适合把数字分身、地图与记忆探索整合在同一个场景里。")
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundStyle(.secondary)
        }
        .padding(18)
        .background(glassBackground(opacity: 0.78))
    }

    private var floatingTabBar: some View {
        HStack(spacing: 16) {
            ForEach(tabItems) { item in
                VStack(spacing: 8) {
                    Image(systemName: item.symbol)
                        .font(.system(size: 20, weight: .bold))
                    Text(item.title)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .foregroundStyle(item.isActive ? accent : Color.black.opacity(0.88))
                .background(
                    item.isActive
                    ? Color.white.opacity(0.42)
                    : Color.clear
                )
                .clipShape(Capsule())
            }
        }
        .padding(10)
        .background(glassBackground(opacity: 0.74))
        .clipShape(Capsule(style: .continuous))
    }

    private func segmentedRow(options: [String], selection: Binding<String>) -> some View {
        HStack(spacing: 8) {
            ForEach(options, id: \.self) { option in
                Button {
                    selection.wrappedValue = option
                } label: {
                    Text(option)
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(selection.wrappedValue == option ? Color.black.opacity(0.85) : .secondary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            selection.wrappedValue == option
                            ? Color.white
                            : Color.clear
                        )
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }
        }
        .padding(6)
        .background(Color.white.opacity(0.62))
        .clipShape(Capsule())
    }

    private func metricPill(_ title: String, _ value: String) -> some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .foregroundStyle(.secondary)
            Text(value)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(.black.opacity(0.84))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Color.white.opacity(0.74))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private func destinationCard(title: String, subtitle: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Circle()
                    .fill(color.opacity(0.18))
                    .frame(width: 34, height: 34)
                    .overlay(
                        Image(systemName: "mappin.circle.fill")
                            .foregroundStyle(color)
                    )
                Spacer()
            }
            Text(title)
                .font(.system(size: 17, weight: .bold, design: .rounded))
            Text(subtitle)
                .font(.system(size: 12, weight: .medium, design: .rounded))
                .foregroundStyle(.secondary)
        }
        .padding(14)
        .frame(width: 156, alignment: .leading)
        .background(glassBackground(opacity: 0.84))
    }

    private func chip(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 12, weight: .bold, design: .rounded))
            .foregroundStyle(accent)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(accent.opacity(0.10))
            .clipShape(Capsule())
    }

    private func mapMarker(title: String) -> some View {
        Text(title.replacingOccurrences(of: "香港 · ", with: ""))
            .font(.system(size: 11, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(Color.black.opacity(0.62))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(accent.opacity(0.65), lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private func glassBackground(opacity: Double) -> some ShapeStyle {
        .regularMaterial.opacity(opacity)
    }

    private var accent: Color {
        Color(red: 0.10, green: 0.82, blue: 0.78)
    }
}

private struct MapTabItem: Identifiable {
    let id = UUID()
    let title: String
    let symbol: String
    let isActive: Bool
}

private struct CircleIcon: View {
    let symbol: String
    let label: String?
    let accent: Color
    let filled: Bool

    var body: some View {
        ZStack {
            Circle()
                .fill(filled ? Color.black.opacity(0.42) : Color.white.opacity(0.72))
                .background(
                    Circle()
                        .fill(.ultraThinMaterial)
                )

            VStack(spacing: 4) {
                Image(systemName: symbol)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(filled ? .white : .black.opacity(0.82))
                if let label {
                    Text(label)
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(accent)
                }
            }
        }
        .frame(width: 68, height: 68)
    }
}

#Preview {
    JourneyMapView(model: AppModel())
}
