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
}
