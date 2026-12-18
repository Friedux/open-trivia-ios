import SwiftUI

struct QuestionView: View {
    @Binding var selectedAnswerIndex: Int?
    let isPressed: Bool
    let question: Question
    let onAnswerSelected: (Bool) -> Void

    var body: some View {
        VStack(spacing: 22) {
            QuizCard {
                VStack(alignment: .leading, spacing: 16) {
                    QuizPill(title: "YOUR QUESTION", icon: "lightbulb.fill")
                        .foregroundStyle(.cyan)

                    Text(question.text)
                        .font(.title2.weight(.bold))
                        .multilineTextAlignment(.leading)
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(question.possibleAnswers.indices, id: \.self) { answerIndex in
                    let isSelected = selectedAnswerIndex == answerIndex
                    let isCorrect = answerIndex == question.rightAnswerIndex
                    let resultColor: Color = isCorrect ? .green : .red

                    Button {
                        guard selectedAnswerIndex == nil else { return }
                        withAnimation(.spring(response: 0.32, dampingFraction: 0.72)) {
                            selectedAnswerIndex = answerIndex
                        }
                        onAnswerSelected(isCorrect)
                    } label: {
                        ChoiceTextView(
                            borderColor: (isSelected || (isPressed && isCorrect)) ? resultColor : .white.opacity(0.2),
                            choiceText: question.possibleAnswers[answerIndex],
                            isSelected: isSelected,
                            isCorrect: isPressed && isCorrect
                        )
                    }
                    .buttonStyle(.plain)
                    .disabled(selectedAnswerIndex != nil)
                    .blinking(isBlinking: isPressed && !isSelected && isCorrect)
                }
            }
        }
    }
}
