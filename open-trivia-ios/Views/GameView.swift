import SwiftUI

struct GameView: View {
    @EnvironmentObject private var appState: AppState
    @StateObject private var gameManager = GameManager()
    @State private var isVisible = false

    var body: some View {
        ZStack {
            QuizBackground()

            if gameManager.isGameOver {
                ResultView(
                    score: gameManager.score,
                    questionCount: gameManager.questions.count,
                    onPlayAgain: {
                        isVisible = false
                        Task {
                            await gameManager.startGame()
                        }
                    },
                    onMainMenu: {
                        appState.hasStartedGame = false
                    }
                )
                .opacity(isVisible ? 1 : 0)
                .scaleEffect(isVisible ? 1 : 0.96)
                .onAppear {
                    withAnimation(.spring(response: 0.55, dampingFraction: 0.8)) {
                        isVisible = true
                    }
                }
            } else if let question = gameManager.currentQuestion {
                VStack(spacing: 22) {
                    HStack {
                        QuizPill(
                            title: "QUESTION \(gameManager.currentIndex + 1) OF \(gameManager.questions.count)",
                            icon: "sparkles"
                        )
                        Spacer()
                        QuizPill(title: "⭐️ \(gameManager.score)")
                    }

                    ProgressView(
                        value: Double(gameManager.currentIndex + 1),
                        total: Double(max(gameManager.questions.count, 1))
                    )
                    .tint(.cyan)
                    .scaleEffect(y: 1.5)

                    QuestionView(
                        selectedAnswerIndex: $gameManager.selectedAnswerIndex,
                        isPressed: gameManager.isButtonPressed,
                        question: question,
                        onAnswerSelected: { isCorrect in
                            gameManager.answerSelected(isCorrect: isCorrect)
                        }
                    )
                    .id(gameManager.currentIndex)
                    .transition(.move(edge: .trailing).combined(with: .opacity))

                    Spacer(minLength: 0)

                    Button {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.82)) {
                            gameManager.goToNextQuestion()
                        }
                    } label: {
                        HStack(spacing: 10) {
                            Text(gameManager.currentIndex == gameManager.questions.count - 1 ? "See my score" : "Next question")
                            Image(systemName: "arrow.right")
                        }
                        .font(.headline.weight(.bold))
                        .foregroundStyle(Color(red: 0.06, green: 0.08, blue: 0.18))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            LinearGradient(
                                colors: gameManager.selectedAnswerIndex == nil
                                    ? [.white.opacity(0.18), .white.opacity(0.18)]
                                    : [.cyan, Color(red: 0.55, green: 0.82, blue: 1)],
                                startPoint: .leading,
                                endPoint: .trailing
                            ),
                            in: RoundedRectangle(cornerRadius: 19, style: .continuous)
                        )
                    }
                    .buttonStyle(.plain)
                    .disabled(gameManager.selectedAnswerIndex == nil)
                    .opacity(gameManager.selectedAnswerIndex == nil ? 0.55 : 1)
                }
                .padding(.horizontal, 22)
                .padding(.top, 18)
                .padding(.bottom, 14)
                .animation(.easeInOut(duration: 0.28), value: gameManager.currentIndex)
            } else {
                VStack(spacing: 16) {
                    ProgressView()
                        .tint(.cyan)
                        .scaleEffect(1.3)
                    Text("Finding your questions…")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.75))
                }
            }
        }
        .preferredColorScheme(.dark)
        .task {
            if gameManager.questions.isEmpty {
                await gameManager.startGame()
            }
        }
    }
}

#Preview {
    GameView()
        .environmentObject(AppState(hasStartedGame: true))
}
