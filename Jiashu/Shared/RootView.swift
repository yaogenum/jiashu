import SwiftUI

struct RootView: View {
    let model: AppModel
    @State private var selectedTab: AppTab = .family

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .family:
                    HomeView(model: model)
                case .world:
                    JourneyMapView(model: model)
                case .moments:
                    MomentsView(model: model)
                case .identity:
                    IdentityView(model: model)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            FloatingTabBar(selectedTab: $selectedTab)
                .padding(.horizontal, 22)
                .padding(.bottom, 10)
        }
    }
}

private enum AppTab: String, CaseIterable {
    case family = "家人"
    case world = "世界"
    case moments = "回忆"
    case identity = "身份"

    var symbol: String {
        switch self {
        case .family: "person.2.fill"
        case .world: "map.fill"
        case .moments: "photo.badge.plus.fill"
        case .identity: "person.crop.circle.fill"
        }
    }
}

private struct FloatingTabBar: View {
    @Binding var selectedTab: AppTab
    private let accent = Color(red: 0.02, green: 0.75, blue: 0.67)

    var body: some View {
        HStack(spacing: 8) {
            ForEach(AppTab.allCases, id: \.self) { tab in
                Button {
                    withAnimation(.snappy) {
                        selectedTab = tab
                    }
                } label: {
                    VStack(spacing: 7) {
                        Image(systemName: tab.symbol)
                            .font(.system(size: 22, weight: .bold))
                        Text(tab.rawValue)
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .foregroundStyle(selectedTab == tab ? accent : Color.black.opacity(0.88))
                    .background(
                        selectedTab == tab
                        ? Color.white.opacity(0.72)
                        : Color.clear
                    )
                    .clipShape(Capsule(style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(9)
        .background(.ultraThinMaterial, in: Capsule(style: .continuous))
        .overlay(
            Capsule(style: .continuous)
                .stroke(Color.white.opacity(0.65), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.12), radius: 20, y: 8)
    }
}

private struct IdentityView: View {
    let model: AppModel
    private let accent = Color(red: 0.02, green: 0.75, blue: 0.67)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("数字人")
                    .font(.system(size: 42, weight: .black, design: .rounded))
                Text("配置分身身份、声音、视频问候和固定陪伴节奏。")
                    .font(.system(size: 17, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 16) {
                    HStack(spacing: 14) {
                        ZStack {
                            Circle().fill(accent.opacity(0.20))
                            Image(systemName: model.selectedMember.portrait)
                                .font(.system(size: 34, weight: .bold))
                                .foregroundStyle(accent)
                        }
                        .frame(width: 78, height: 78)

                        VStack(alignment: .leading, spacing: 5) {
                            Text(model.selectedMember.name)
                                .font(.system(size: 26, weight: .black, design: .rounded))
                            Text("当前：分身代答")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                                .foregroundStyle(.secondary)
                        }
                    }

                    capabilityRow("语音问候", "可为生日、周聊生成熟悉口吻", "waveform")
                    capabilityRow("视频入口", "面向家人发起陪伴式视频沟通", "video.fill")
                    capabilityRow("纪念日计划", model.selectedMember.checkInCadence, "calendar.badge.clock")
                }
                .padding(24)
                .background(.white, in: RoundedRectangle(cornerRadius: 32, style: .continuous))
            }
            .padding(.horizontal, 24)
            .padding(.top, 72)
            .padding(.bottom, 130)
        }
        .background(Color(red: 0.95, green: 0.96, blue: 0.95))
        .ignoresSafeArea(edges: .bottom)
    }

    private func capabilityRow(_ title: String, _ subtitle: String, _ symbol: String) -> some View {
        HStack(spacing: 13) {
            Image(systemName: symbol)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(accent)
                .frame(width: 38, height: 38)
                .background(accent.opacity(0.13), in: Circle())
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                Text(subtitle)
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
    }
}

#Preview {
    RootView(model: AppModel())
}
