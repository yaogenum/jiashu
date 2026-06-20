import Foundation
import SwiftUI

@Observable
final class AppModel {
    var familyMembers: [FamilyMember]
    var selectedMemberID: FamilyMember.ID
    var moments: [Moment]
    var journeys: [JourneyStop]

    init(
        familyMembers: [FamilyMember] = DemoData.familyMembers,
        selectedMemberID: FamilyMember.ID = DemoData.familyMembers[0].id,
        moments: [Moment] = DemoData.moments,
        journeys: [JourneyStop] = DemoData.journeys
    ) {
        self.familyMembers = familyMembers
        self.selectedMemberID = selectedMemberID
        self.moments = moments
        self.journeys = journeys
    }

    var selectedMember: FamilyMember {
        familyMembers.first(where: { $0.id == selectedMemberID }) ?? familyMembers[0]
    }

    var selectedMessages: [ChatMessage] {
        selectedMember.messages
    }

    func select(member: FamilyMember) {
        selectedMemberID = member.id
    }

    func addFamilyMember(name: String, relation: String, birthdayLabel: String, checkInCadence: String) {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else { return }

        let resolvedRelation = relation.trimmingCharacters(in: .whitespacesAndNewlines)
        let resolvedBirthday = birthdayLabel.trimmingCharacters(in: .whitespacesAndNewlines)
        let resolvedCadence = checkInCadence.trimmingCharacters(in: .whitespacesAndNewlines)

        let member = FamilyMember(
            name: trimmedName,
            relation: resolvedRelation.isEmpty ? "家人" : resolvedRelation,
            subtitle: resolvedCadence.isEmpty ? "待设置沟通频率" : resolvedCadence,
            birthdayLabel: resolvedBirthday.isEmpty ? "待补充" : resolvedBirthday,
            checkInCadence: resolvedCadence.isEmpty ? "待设置" : resolvedCadence,
            portrait: "person.crop.circle.badge.plus",
            tint: Color(red: 0.64, green: 0.48, blue: 0.88),
            isDigitalAvatar: false,
            messages: [
                ChatMessage(sender: .avatar, text: "已为\(trimmedName)建立家人档案，可以继续补充生日、称呼和固定沟通频率。", timestamp: "刚刚")
            ]
        )

        familyMembers.append(member)
        selectedMemberID = member.id
    }

    func updateCadence(for member: FamilyMember, cadence: String) {
        guard let index = familyMembers.firstIndex(where: { $0.id == member.id }) else { return }
        let trimmedCadence = cadence.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedCadence.isEmpty else { return }

        let current = familyMembers[index]
        familyMembers[index] = FamilyMember(
            id: current.id,
            name: current.name,
            relation: current.relation,
            subtitle: trimmedCadence,
            birthdayLabel: current.birthdayLabel,
            checkInCadence: trimmedCadence,
            portrait: current.portrait,
            tint: current.tint,
            isDigitalAvatar: current.isDigitalAvatar,
            messages: current.messages
        )
    }
}
