import SwiftUI

struct StartScreenView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        ZStack {
            QuizBackground()

            VStack(spacing: 0) {
                Spacer()

                Image(systemName: "brain.head.profile")
                    .font(.system(size: 56, weight: .medium))
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.cyan, .purple)
                    .padding(26)
                    .background(.white.opacity(0.09), in: RoundedRectangle(cornerRadius: 30, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 30, style: .continuous)
                            .stroke(.white.opacity(0.12), lineWidth: 1)
                    }
                    .shadow(color: .cyan.opacity(0.22), radius: 28, y: 8)

                Text("THE DAILY")
                    .font(.caption.weight(.black))
                    .tracking(4)
                    .foregroundStyle(.cyan)
                    .padding(.top, 34)

                Text("Trivia\nChallenge")
                    .font(.system(size: 48, weight: .black, design: .rounded))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)
                    .padding(.top, 8)

//                Text("Five questions. One very curious you.")
//                    .font(.body)
//                    .foregroundStyle(.white.opacity(0.66))
//                    .multilineTextAlignment(.center)
//                    .padding(.top, 12)

                HStack(spacing: 10) {
                    QuizPill(title: "5 QUESTIONS", icon: "sparkles")
                    QuizPill(title: "BEAT YOUR SCORE", icon: "trophy")
                }
                .padding(.top, 28)

                Spacer()

                Button {
                    appState.hasStartedGame = true
                } label: {
                    HStack(spacing: 12) {
                        Text("Let’s play")
                        Image(systemName: "arrow.right")
                    }
                    .font(.headline.weight(.bold))
                    .foregroundStyle(Color(red: 0.06, green: 0.08, blue: 0.18))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 19)
                    .background(
                        LinearGradient(colors: [.cyan, Color(red: 0.55, green: 0.82, blue: 1)], startPoint: .leading, endPoint: .trailing),
                        in: RoundedRectangle(cornerRadius: 20, style: .continuous)
                    )
                }
                .buttonStyle(.plain)
                .shadow(color: .cyan.opacity(0.24), radius: 18, y: 8)
                .padding(.horizontal, 28)
                .padding(.bottom, 28)
            }
            .padding(.horizontal, 24)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    StartScreenView()
        .environmentObject(AppState(hasStartedGame: false))
}
