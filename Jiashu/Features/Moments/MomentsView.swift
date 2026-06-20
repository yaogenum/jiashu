import SwiftUI

struct MomentsView: View {
    let model: AppModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Moments")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                    Text("为生日、定期问候与共同回忆建立可持续更新的时刻档案。")
                        .foregroundStyle(.secondary)

                    ForEach(model.moments) { moment in
                        MomentCard(moment: moment)
                    }
                }
                .padding(20)
            }
            .background(Color(red: 0.96, green: 0.97, blue: 0.95))
            .navigationBarHidden(true)
        }
    }
}

private struct MomentCard: View {
    let moment: Moment

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Label(moment.category, systemImage: moment.symbol)
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(moment.tint.opacity(0.14))
                    .clipShape(Capsule())

                Spacer()

                Text(moment.dateLabel)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.secondary)
            }

            Text(moment.title)
                .font(.title3.bold())
            Text(moment.summary)
                .foregroundStyle(.secondary)
        }
        .padding(22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
    }
}

#Preview {
    MomentsView(model: AppModel())
}
