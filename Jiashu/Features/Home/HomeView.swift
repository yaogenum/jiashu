import SwiftUI

struct HomeView: View {
    let model: AppModel
    @State private var contactLayout: ContactLayout = .topology
    @State private var isShowingFamilyEditor = false
    @State private var cadenceDraft = ""

    private let accent = Color(red: 0.02, green: 0.75, blue: 0.67)
    private let pageBackground = Color(red: 0.95, green: 0.96, blue: 0.97)

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {
                header
                layoutPicker
                contactStage
                companionWorkbench
            }
            .padding(.horizontal, 24)
            .padding(.top, 52)
            .padding(.bottom, 132)
        }
        .background(pageBackground)
        .ignoresSafeArea()
        .sheet(isPresented: $isShowingFamilyEditor) {
            AddFamilyMemberSheet(model: model)
        }
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("家人")
                    .font(.system(size: 44, weight: .black, design: .rounded))
                Text("联系人")
                    .font(.system(size: 22, weight: .black, design: .rounded))
            }

            Spacer()

            Button {
                isShowingFamilyEditor = true
            } label: {
                Image(systemName: "person.2.fill")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(accent)
                    .frame(width: 72, height: 72)
                    .background(.white, in: Circle())
                    .shadow(color: .black.opacity(0.08), radius: 22, y: 12)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("管理家人")
        }
    }

    private var layoutPicker: some View {
        Picker("联系人结构", selection: $contactLayout) {
            ForEach(ContactLayout.allCases, id: \.self) { layout in
                Text(layout.rawValue).tag(layout)
            }
        }
        .pickerStyle(.segmented)
        .frame(maxWidth: 300)
        .frame(maxWidth: .infinity, alignment: .trailing)
    }

    private var contactStage: some View {
        Group {
            if contactLayout == .topology {
                FamilyTopologyCard(
                    model: model,
                    accent: accent,
                    onAddMember: { isShowingFamilyEditor = true }
                )
            } else {
                FamilyRibbonCard(model: model)
            }
        }
    }

    private var companionWorkbench: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text(model.selectedMember.name)
                            .font(.system(size: 29, weight: .black, design: .rounded))
                        if model.selectedMember.isDigitalAvatar {
                            Text("我")
                                .font(.system(size: 14, weight: .bold, design: .rounded))
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.black.opacity(0.08), in: Capsule())
                        }
                    }
                    Text(model.selectedMember.relation)
                        .font(.system(size: 17, weight: .semibold, design: .rounded))
                        .foregroundStyle(.secondary)
                    Text("当前：分身代答")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundStyle(.secondary)
                }

                Spacer()

                HStack(spacing: 10) {
                    actionButton("arrow.up.left.and.arrow.down.right", "展开", tint: accent.opacity(0.16))
                    actionButton("person.crop.circle.badge.checkmark", nil, tint: accent.opacity(0.20))
                }
            }

            statusBanner
            latestConversation
            cadenceEditor
            composer
        }
        .padding(24)
        .background(.white.opacity(0.88), in: RoundedRectangle(cornerRadius: 34, style: .continuous))
        .shadow(color: .black.opacity(0.04), radius: 18, y: 8)
    }

    private var statusBanner: some View {
        HStack(spacing: 14) {
            Image(systemName: "brain.head.profile")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(accent)
                .frame(width: 48, height: 48)
                .background(accent.opacity(0.10), in: Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text(model.selectedMember.isDigitalAvatar ? "你的数字分身在前台社交" : "正在为 \(model.selectedMember.name) 准备陪伴内容")
                    .font(.system(size: 21, weight: .black, design: .rounded))
                Text(model.selectedMember.isDigitalAvatar ? "默认由你的数字分身先对外回答。" : "可生成问候、语音和视频聊天提示。")
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)
            }
        }
        .padding(18)
        .background(.white, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
    }

    private var latestConversation: some View {
        VStack(alignment: .leading, spacing: 13) {
            Text("最近对话")
                .font(.system(size: 18, weight: .black, design: .rounded))
                .foregroundStyle(.secondary)

            ForEach(model.selectedMember.messages.prefix(3)) { message in
                HStack {
                    if message.sender == .me {
                        Spacer(minLength: 70)
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text(message.text)
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                        Text(message.timestamp)
                            .font(.system(size: 12, weight: .medium, design: .rounded))
                            .foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .background(
                        message.sender == .me
                        ? Color.black.opacity(0.10)
                        : model.selectedMember.tint.opacity(0.16),
                        in: RoundedRectangle(cornerRadius: 20, style: .continuous)
                    )

                    if message.sender == .avatar {
                        Spacer(minLength: 70)
                    }
                }
            }
        }
        .padding(18)
        .background(.white, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var cadenceEditor: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("固定陪伴节奏")
                .font(.system(size: 15, weight: .bold, design: .rounded))
                .foregroundStyle(.secondary)

            HStack(spacing: 10) {
                TextField(model.selectedMember.checkInCadence, text: $cadenceDraft)
                    .textFieldStyle(.plain)
                    .font(.system(size: 15, weight: .semibold, design: .rounded))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 12)
                    .background(.white, in: RoundedRectangle(cornerRadius: 16, style: .continuous))

                Button {
                    model.updateCadence(for: model.selectedMember, cadence: cadenceDraft)
                    cadenceDraft = ""
                } label: {
                    Image(systemName: "checkmark")
                        .font(.system(size: 16, weight: .black))
                        .foregroundStyle(.white)
                        .frame(width: 44, height: 44)
                        .background(accent, in: Circle())
                }
                .buttonStyle(.plain)
            }
        }
        .onAppear {
            cadenceDraft = model.selectedMember.checkInCadence
        }
    }

    private var composer: some View {
        HStack(spacing: 14) {
            Text("给数字分身下达指令")
                .font(.system(size: 18, weight: .medium, design: .rounded))
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 18)
                .padding(.vertical, 16)
                .background(.white, in: RoundedRectangle(cornerRadius: 15, style: .continuous))

            Image(systemName: "mic.fill")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(accent)

            Image(systemName: "video.fill")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(accent)
        }
    }

    private func actionButton(_ symbol: String, _ title: String?, tint: Color) -> some View {
        HStack(spacing: 7) {
            Image(systemName: symbol)
            if let title {
                Text(title)
            }
        }
        .font(.system(size: 15, weight: .black, design: .rounded))
        .foregroundStyle(accent)
        .padding(.horizontal, title == nil ? 0 : 14)
        .frame(width: title == nil ? 52 : nil, height: 52)
        .background(tint, in: RoundedRectangle(cornerRadius: 15, style: .continuous))
    }
}

private enum ContactLayout: String, CaseIterable {
    case topology = "拓扑"
    case list = "列表"
}

private struct FamilyTopologyCard: View {
    let model: AppModel
    let accent: Color
    let onAddMember: () -> Void

    var body: some View {
        GeometryReader { geometry in
            let center = CGPoint(x: geometry.size.width * 0.50, y: geometry.size.height * 0.42)
            let left = CGPoint(x: geometry.size.width * 0.30, y: geometry.size.height * 0.62)
            let right = CGPoint(x: geometry.size.width * 0.63, y: geometry.size.height * 0.62)
            let add = CGPoint(x: geometry.size.width * 0.81, y: geometry.size.height * 0.23)
            let members = model.familyMembers

            ZStack {
                Path { path in
                    path.move(to: center)
                    path.addLine(to: left)
                    path.move(to: center)
                    path.addLine(to: right)
                    path.move(to: center)
                    path.addLine(to: add)
                }
                .stroke(Color.gray.opacity(0.28), style: StrokeStyle(lineWidth: 2.2, lineCap: .round, dash: [70, 0]))

                Path { path in
                    path.move(to: center)
                    path.addLine(to: add)
                }
                .stroke(Color.orange.opacity(0.72), style: StrokeStyle(lineWidth: 2, lineCap: .round, dash: [8, 10]))

                if let selfMember = members.first {
                    topologyButton(member: selfMember, point: center, diameter: 120, isSelf: true)
                }

                if members.count > 1 {
                    topologyButton(member: members[1], point: right, diameter: 112, isSelf: false)
                }

                if members.count > 2 {
                    topologyButton(member: members[2], point: left, diameter: 104, isSelf: false)
                }

                Button(action: onAddMember) {
                    VStack(spacing: 4) {
                        ZStack {
                            Circle().fill(Color.orange.opacity(0.20))
                            Image(systemName: "plus")
                                .font(.system(size: 28, weight: .black))
                                .foregroundStyle(.orange)
                        }
                        .frame(width: 62, height: 62)
                        Text("新增\n家人")
                            .font(.system(size: 16, weight: .bold, design: .rounded))
                            .multilineTextAlignment(.center)
                    }
                }
                .buttonStyle(.plain)
                .position(add)
            }
        }
        .frame(height: 285)
        .padding(10)
        .background(.white, in: RoundedRectangle(cornerRadius: 26, style: .continuous))
    }

    private func topologyButton(member: FamilyMember, point: CGPoint, diameter: CGFloat, isSelf: Bool) -> some View {
        Button {
            withAnimation(.snappy) {
                model.select(member: member)
            }
        } label: {
            VStack(spacing: 8) {
                ZStack {
                    Circle().fill(isSelf ? accent.opacity(0.42) : Color.gray.opacity(0.18))
                    if isSelf {
                        Text("我")
                            .font(.system(size: 24, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                    } else {
                        Image(systemName: member.portrait)
                            .font(.system(size: 30, weight: .bold))
                            .foregroundStyle(member.tint.opacity(0.78))
                    }
                }
                .frame(width: diameter, height: diameter)

                Text(member.name)
                    .font(.system(size: 20, weight: .black, design: .rounded))
                Text(isSelf ? "默认陪伴入口" : "我的\(member.name)")
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundStyle(.secondary)
            }
        }
        .buttonStyle(.plain)
        .position(point)
    }
}

private struct FamilyRibbonCard: View {
    let model: AppModel

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(model.familyMembers) { member in
                    Button {
                        model.select(member: member)
                    } label: {
                        VStack(alignment: .leading, spacing: 8) {
                            Image(systemName: member.portrait)
                                .font(.system(size: 27, weight: .bold))
                                .foregroundStyle(member.tint)
                            Text(member.name)
                                .font(.system(size: 18, weight: .black, design: .rounded))
                            Text(member.checkInCadence)
                                .font(.system(size: 13, weight: .medium, design: .rounded))
                                .foregroundStyle(.secondary)
                        }
                        .frame(width: 150, alignment: .leading)
                        .padding(18)
                        .background(.white, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .stroke(model.selectedMemberID == member.id ? member.tint : .clear, lineWidth: 2)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct AddFamilyMemberSheet: View {
    let model: AppModel
    @Environment(\.dismiss) private var dismiss
    @State private var name = ""
    @State private var relation = ""
    @State private var birthdayLabel = ""
    @State private var cadence = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("家人档案") {
                    TextField("姓名", text: $name)
                    TextField("关系", text: $relation)
                    TextField("生日/纪念日", text: $birthdayLabel)
                    TextField("固定沟通频率", text: $cadence)
                }
            }
            .navigationTitle("新增家人")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        model.addFamilyMember(
                            name: name,
                            relation: relation,
                            birthdayLabel: birthdayLabel,
                            checkInCadence: cadence
                        )
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}

#Preview {
    HomeView(model: AppModel())
}
