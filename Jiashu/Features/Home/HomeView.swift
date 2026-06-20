import SwiftUI

struct HomeView: View {
    let model: AppModel

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 0.06, green: 0.08, blue: 0.16),
                        Color(red: 0.08, green: 0.26, blue: 0.24),
                        Color(red: 0.92, green: 0.95, blue: 0.93)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        header
                        familyStrip
                        DigitalCompanionCard(member: model.selectedMember)
                        ChatView(member: model.selectedMember)
                    }
                    .padding(20)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("家书")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            Text("为家人保留可交流、可陪伴、可继续行动的数字分身。")
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(.white.opacity(0.75))
        }
    }

    private var familyStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 14) {
                ForEach(model.familyMembers) { member in
                    Button {
                        model.select(member: member)
                    } label: {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: member.portrait)
                                    .font(.system(size: 22))
                                    .foregroundStyle(member.tint)
                                Spacer()
                                if model.selectedMemberID == member.id {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(.white)
                                }
                            }

                            Text(member.name)
                                .font(.headline)
                                .foregroundStyle(.white)
                            Text(member.subtitle)
                                .font(.caption)
                                .foregroundStyle(.white.opacity(0.72))
                        }
                        .frame(width: 160, alignment: .leading)
                        .padding(16)
                        .background(
                            RoundedRectangle(cornerRadius: 26, style: .continuous)
                                .fill(model.selectedMemberID == member.id ? member.tint.opacity(0.55) : Color.white.opacity(0.10))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 26, style: .continuous)
                                .stroke(Color.white.opacity(0.12), lineWidth: 1)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct DigitalCompanionCard: View {
    let member: FamilyMember

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(member.relation)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(member.name)
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                }

                Spacer()

                Image(systemName: member.portrait)
                    .font(.system(size: 36))
                    .foregroundStyle(member.tint)
            }

            Text(member.isDigitalAvatar ? "默认进入自己的数字分身，可随时转到其他家人会话。" : "切换到家人后，数字分身会补充共同记忆、提醒与纪念场景。")
                .font(.body)
                .foregroundStyle(.secondary)

            HStack(spacing: 12) {
                CompanionActionButton(title: "语音通话", icon: "waveform.circle.fill", color: member.tint)
                CompanionActionButton(title: "视频聊天", icon: "video.fill", color: .black)
            }
        }
        .padding(22)
        .background(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .fill(.ultraThinMaterial)
        )
    }
}

private struct CompanionActionButton: View {
    let title: String
    let icon: String
    let color: Color
    private var usesDarkStyle: Bool { color == .black }

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
            Text(title)
                .fontWeight(.semibold)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            Capsule(style: .continuous)
                .fill(color.opacity(usesDarkStyle ? 0.08 : 1.0))
        )
        .foregroundStyle(usesDarkStyle ? Color.primary : Color.white)
    }
}

#Preview {
    HomeView(model: AppModel())
}
