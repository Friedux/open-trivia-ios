import SwiftUI

struct QuizBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.055, green: 0.075, blue: 0.18),
                    Color(red: 0.12, green: 0.09, blue: 0.30),
                    Color(red: 0.055, green: 0.12, blue: 0.25)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(Color.cyan.opacity(0.18))
                .frame(width: 260, height: 260)
                .blur(radius: 70)
                .offset(x: 150, y: -320)

            Circle()
                .fill(Color.purple.opacity(0.24))
                .frame(width: 280, height: 280)
                .blur(radius: 80)
                .offset(x: -160, y: 330)
        }
        .ignoresSafeArea()
    }
}

struct QuizCard<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(22)
            .background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 28, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .stroke(.white.opacity(0.11), lineWidth: 1)
            }
    }
}

struct QuizPill: View {
    let title: String
    var icon: String? = nil

    var body: some View {
        HStack(spacing: 7) {
            if let icon {
                Image(systemName: icon)
            }
            Text(title)
        }
        .font(.caption.weight(.bold))
        .foregroundStyle(.white.opacity(0.85))
        .padding(.horizontal, 13)
        .padding(.vertical, 9)
        .background(.white.opacity(0.10), in: Capsule())
    }
}
