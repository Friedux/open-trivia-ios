import SwiftUI

struct ChoiceTextView: View {
    let borderColor: Color
    let choiceText: String
    let isSelected: Bool
    let isCorrect: Bool

    var body: some View {
        HStack(spacing: 12) {
            Text(choiceText)
                .font(.body.weight(.semibold))
                .multilineTextAlignment(.leading)
                .lineLimit(3)
                .minimumScaleFactor(0.8)
                .frame(maxWidth: .infinity, alignment: .leading)

            if isSelected || isCorrect {
                Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(borderColor)
            }
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 17)
        .frame(maxWidth: .infinity, minHeight: 72)
        .background(borderColor.opacity(isCorrect ? 0.16 : 0.07), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(borderColor.opacity(0.8), lineWidth: isSelected || isCorrect ? 2 : 1)
        }
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}
