import SwiftUI

struct ResultView: View {
    let score: Int
    let questionCount: Int
    let onPlayAgain: () -> Void
    let onMainMenu: () -> Void

    @State private var animatedScore = 0

    private var message: String {
        switch score {
        case 5...: "Flawless! You’re a trivia star."
        case 3...: "Great work. Your brain is warmed up."
        default: "Good start. Ready for a rematch?"
        }
    }

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: score == questionCount ? "trophy.fill" : "sparkles")
                .font(.system(size: 48, weight: .semibold))
                .foregroundStyle(
                    LinearGradient(colors: [.yellow, .orange], startPoint: .top, endPoint: .bottom)
                )
                .padding(22)
                .background(.orange.opacity(0.13), in: Circle())

            Text(score == questionCount ? "Perfect round!" : "Round complete")
                .font(.largeTitle.weight(.black))
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)

            QuizCard {
                VStack(spacing: 8) {
                    Text("YOUR SCORE")
                        .font(.caption.weight(.black))
                        .tracking(3)
                        .foregroundStyle(.cyan)

                    HStack(alignment: .firstTextBaseline, spacing: 6) {
                        Text("\(animatedScore)")
                            .contentTransition(.numericText())
                            .font(.system(size: 72, weight: .black, design: .rounded))
                            .monospacedDigit()
                            .foregroundStyle(.white)
                        Text("/ \(questionCount)")
                            .font(.title2.weight(.bold))
                            .foregroundStyle(.white.opacity(0.5))
                    }
                    .animation(.spring(response: 0.7, dampingFraction: 0.75), value: animatedScore)

                    Text(message)
                        .font(.subheadline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.72))
                        .padding(.top, 4)
                }
                .frame(maxWidth: .infinity)
            }

            Button(action: onPlayAgain) {
                HStack(spacing: 10) {
                    Image(systemName: "arrow.clockwise")
                    Text("Play again")
                }
                .font(.headline.weight(.bold))
                .foregroundStyle(Color(red: 0.06, green: 0.08, blue: 0.18))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(.cyan, in: RoundedRectangle(cornerRadius: 19, style: .continuous))
            }
            .buttonStyle(.plain)

            Button(action: onMainMenu) {
                Text("Back to start")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(.vertical, 10)
            }
            .buttonStyle(.plain)

            Spacer()
        }
        .padding(.horizontal, 26)
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.75).delay(0.2)) {
                animatedScore = score
            }
        }
    }
}

#Preview {
    ZStack {
        QuizBackground()
        ResultView(score: 4, questionCount: 5, onPlayAgain: {}, onMainMenu: {})
            .preferredColorScheme(.dark)
    }
}
