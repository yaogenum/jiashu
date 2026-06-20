import SwiftUI

struct ChatView: View {
    let member: FamilyMember

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Text("对话")
                    .font(.title3.bold())
                Spacer()
                Text("生日 / 每周定期聊天")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
            }

            ForEach(member.messages) { message in
                HStack {
                    if message.sender == .me {
                        Spacer(minLength: 56)
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text(message.text)
                            .font(.body)
                        Text(message.timestamp)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    .padding(14)
                    .background(
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .fill(message.sender == .me ? Color.black : member.tint.opacity(0.18))
                    )
                    .foregroundStyle(message.sender == .me ? .white : .primary)

                    if message.sender == .avatar {
                        Spacer(minLength: 56)
                    }
                }
            }

            HStack(spacing: 12) {
                Label("输入想念、纪念日或提醒", systemImage: "message.fill")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Spacer()

                Image(systemName: "mic.fill")
                Image(systemName: "video.fill")
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(
                Capsule(style: .continuous)
                    .fill(Color.white)
            )
        }
        .padding(22)
        .background(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .fill(Color.white.opacity(0.92))
        )
    }
}

#Preview {
    ChatView(member: DemoData.familyMembers[0])
        .padding()
        .background(Color.gray.opacity(0.2))
}
