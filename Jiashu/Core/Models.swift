import Foundation
import MapKit
import SwiftUI

struct FamilyMember: Identifiable, Hashable {
    let id: UUID
    let name: String
    let relation: String
    let subtitle: String
    let birthdayLabel: String
    let checkInCadence: String
    let portrait: String
    let tint: Color
    let isDigitalAvatar: Bool
    let messages: [ChatMessage]

    init(
        id: UUID = UUID(),
        name: String,
        relation: String,
        subtitle: String,
        birthdayLabel: String,
        checkInCadence: String,
        portrait: String,
        tint: Color,
        isDigitalAvatar: Bool,
        messages: [ChatMessage]
    ) {
        self.id = id
        self.name = name
        self.relation = relation
        self.subtitle = subtitle
        self.birthdayLabel = birthdayLabel
        self.checkInCadence = checkInCadence
        self.portrait = portrait
        self.tint = tint
        self.isDigitalAvatar = isDigitalAvatar
        self.messages = messages
    }
}

struct ChatMessage: Identifiable, Hashable {
    let id = UUID()
    let sender: MessageSender
    let text: String
    let timestamp: String
}

enum MessageSender: Hashable {
    case me
    case avatar
}

struct Moment: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let summary: String
    let category: String
    let dateLabel: String
    let symbol: String
    let tint: Color
}

struct JourneyStop: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let note: String
    let coordinate: CLLocationCoordinate2D
    let progress: Double
}

enum DemoData {
    static let familyMembers: [FamilyMember] = [
        FamilyMember(
            name: "我的分身",
            relation: "数字分身",
            subtitle: "默认陪伴入口",
            birthdayLabel: "持续陪伴",
            checkInCadence: "随时",
            portrait: "person.crop.circle.fill.badge.checkmark",
            tint: Color(red: 0.12, green: 0.80, blue: 0.76),
            isDigitalAvatar: true,
            messages: [
                ChatMessage(sender: .avatar, text: "晚上好，今天我替爸爸陪你聊会儿。", timestamp: "21:10"),
                ChatMessage(sender: .me, text: "下周是妈妈生日，帮我准备一段祝福。", timestamp: "21:12"),
                ChatMessage(sender: .avatar, text: "我整理了一段温柔一点的版本，也可以帮你录成语音。", timestamp: "21:12")
            ]
        ),
        FamilyMember(
            name: "妈妈",
            relation: "家人联系",
            subtitle: "周日固定通话",
            birthdayLabel: "下周二",
            checkInCadence: "每周日 20:00",
            portrait: "person.crop.circle.fill",
            tint: Color(red: 0.99, green: 0.56, blue: 0.38),
            isDigitalAvatar: false,
            messages: [
                ChatMessage(sender: .avatar, text: "我已经替你提醒妈妈本周六视频聊天。", timestamp: "19:30"),
                ChatMessage(sender: .me, text: "顺便把最近旅行照片也发过去。", timestamp: "19:31"),
                ChatMessage(sender: .avatar, text: "已经整理到 Moments，聊天前可以直接分享。", timestamp: "19:32")
            ]
        ),
        FamilyMember(
            name: "妹妹",
            relation: "家族成员",
            subtitle: "生日倒计时 3 天",
            birthdayLabel: "3 天后",
            checkInCadence: "每周三 21:00",
            portrait: "person.crop.circle.badge.heart.fill",
            tint: Color(red: 0.42, green: 0.55, blue: 0.98),
            isDigitalAvatar: false,
            messages: [
                ChatMessage(sender: .me, text: "今年生日想怎么过？", timestamp: "08:04"),
                ChatMessage(sender: .avatar, text: "她最近收藏了很多海边路线，我建议给她做一张纪念地图。", timestamp: "08:05")
            ]
        )
    ]

    static let moments: [Moment] = [
        Moment(title: "妈妈生日", summary: "生成祝福卡片、安排视频聊天、提醒礼物寄送。", category: "家庭仪式", dateLabel: "下周二", symbol: "gift.fill", tint: .pink),
        Moment(title: "周日晚固定聊天", summary: "数字分身整理一周近况，提前生成聊天提纲。", category: "规律陪伴", dateLabel: "每周", symbol: "phone.fill", tint: .blue),
        Moment(title: "香港旅行回忆", summary: "把一起去过的地点串成路线，在地图中回放故事。", category: "共同记忆", dateLabel: "已记录", symbol: "map.fill", tint: .green)
    ]

    static let journeys: [JourneyStop] = [
        JourneyStop(
            title: "香港 · 中环",
            subtitle: "真实 3D 探索",
            note: "一起走过的第一站，适合在语音通话里回放当时的故事。",
            coordinate: CLLocationCoordinate2D(latitude: 22.2819, longitude: 114.1589),
            progress: 0.08
        ),
        JourneyStop(
            title: "西九艺术公园",
            subtitle: "黄昏散步",
            note: "把照片、录音和文字回忆串成一个时刻卡片。",
            coordinate: CLLocationCoordinate2D(latitude: 22.2940, longitude: 114.1490),
            progress: 0.52
        ),
        JourneyStop(
            title: "太平山观景台",
            subtitle: "夜景合影",
            note: "支持视频回顾与家人共同标记新的纪念点。",
            coordinate: CLLocationCoordinate2D(latitude: 22.2758, longitude: 114.1455),
            progress: 0.84
        )
    ]
}
