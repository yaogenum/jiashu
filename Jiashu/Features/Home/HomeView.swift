import SwiftUI

struct HomeView: View {
    let model: AppModel
    @State private var isShowingFamilyEditor = false
    @State private var cadenceDraft = ""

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
                        FamilyRelationshipCard(
                            model: model,
                            cadenceDraft: $cadenceDraft,
                            onAddMember: { isShowingFamilyEditor = true }
                        )
                        ChatView(member: model.selectedMember)
                    }
                    .padding(20)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $isShowingFamilyEditor) {
                AddFamilyMemberSheet(model: model)
            }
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

private struct FamilyRelationshipCard: View {
    let model: AppModel
    @Binding var cadenceDraft: String
    let onAddMember: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("家庭关系")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text("维护家人档案与固定沟通节奏")
                        .font(.system(size: 21, weight: .bold, design: .rounded))
                }

                Spacer()

                Button(action: onAddMember) {
                    Image(systemName: "plus")
                        .font(.system(size: 17, weight: .bold))
                        .frame(width: 42, height: 42)
                        .background(Color.black.opacity(0.08))
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("添加家人")
            }

            VStack(spacing: 12) {
                ForEach(model.familyMembers) { member in
                    FamilyRelationRow(member: member, isSelected: model.selectedMemberID == member.id) {
                        model.select(member: member)
                        cadenceDraft = member.checkInCadence
                    }
                }
            }

            VStack(alignment: .leading, spacing: 10) {
                Text("当前沟通频率")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)

                HStack(spacing: 10) {
                    TextField(model.selectedMember.checkInCadence, text: $cadenceDraft)
                        .textFieldStyle(.plain)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 12)
                        .background(Color.white.opacity(0.72))
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                    Button {
                        model.updateCadence(for: model.selectedMember, cadence: cadenceDraft)
                        cadenceDraft = ""
                    } label: {
                        Image(systemName: "checkmark")
                            .font(.system(size: 16, weight: .bold))
                            .frame(width: 44, height: 44)
                            .background(model.selectedMember.tint)
                            .foregroundStyle(.white)
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("保存沟通频率")
                }
            }
        }
        .padding(22)
        .background(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .fill(.ultraThinMaterial)
        )
        .onAppear {
            cadenceDraft = model.selectedMember.checkInCadence
        }
    }
}

private struct FamilyRelationRow: View {
    let member: FamilyMember
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 14) {
                Image(systemName: member.portrait)
                    .font(.system(size: 22))
                    .frame(width: 44, height: 44)
                    .foregroundStyle(member.tint)
                    .background(member.tint.opacity(0.12))
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 4) {
                    Text(member.name)
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                    Text("\(member.relation) · \(member.birthdayLabel)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text(member.checkInCadence)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(member.tint)
                    }
                }
            }
            .padding(14)
            .background(isSelected ? member.tint.opacity(0.14) : Color.white.opacity(0.54))
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

private struct AddFamilyMemberSheet: View {
    let model: AppModel
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var relation = ""
    @State private var birthdayLabel = ""
    @State private var checkInCadence = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("家人档案") {
                    TextField("姓名", text: $name)
                    TextField("关系，例如 爸爸 / 姐姐 / 伴侣", text: $relation)
                    TextField("生日或纪念日，例如 10 月 8 日", text: $birthdayLabel)
                    TextField("沟通频率，例如 每周日 20:00", text: $checkInCadence)
                }
            }
            .navigationTitle("添加家人")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        model.addFamilyMember(
                            name: name,
                            relation: relation,
                            birthdayLabel: birthdayLabel,
                            checkInCadence: checkInCadence
                        )
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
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
