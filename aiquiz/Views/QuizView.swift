import SwiftUI

struct QuizView: View {
    @ObservedObject var viewModel: QuizViewModel

    var body: some View {
        VStack(spacing: 24) {
            ProgressView(value: viewModel.progress)
                .tint(.blue)
                .padding(.horizontal)

            Text("Question \(viewModel.currentIndex + 1) of \(viewModel.questions.count)")
                .font(.subheadline)
                .foregroundColor(.secondary)

            if let question = viewModel.currentQuestion {
                QuestionCard(
                    question: question,
                    selectedAnswer: viewModel.selectedAnswer,
                    onSelect: viewModel.submitAnswer
                )
            }

            Spacer()

            if viewModel.selectedAnswer != nil {
                Button(action: viewModel.nextQuestion) {
                    Text(viewModel.currentIndex + 1 < viewModel.questions.count ? "Next" : "See Results")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal, 24)
            }
        }
        .padding(.vertical)
    }
}

struct QuestionCard: View {
    let question: Question
    let selectedAnswer: Int?
    let onSelect: (Int) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(question.text)
                .font(.title3)
                .fontWeight(.medium)
                .fixedSize(horizontal: false, vertical: true)

            VStack(spacing: 12) {
                ForEach(Array(question.choices.enumerated()), id: \.offset) { index, choice in
                    ChoiceButton(
                        text: choice,
                        index: index,
                        isSelected: selectedAnswer == index,
                        isCorrect: index == question.correctIndex,
                        showResult: selectedAnswer != nil,
                        onTap: { onSelect(index) }
                    )
                }
            }
        }
        .padding(24)
    }
}

struct ChoiceButton: View {
    let text: String
    let index: Int
    let isSelected: Bool
    let isCorrect: Bool
    let showResult: Bool
    let onTap: () -> Void

    private var backgroundColor: Color {
        guard showResult else {
            return Color(.secondarySystemBackground)
        }
        if isCorrect {
            return Color.green.opacity(0.2)
        }
        if isSelected && !isCorrect {
            return Color.red.opacity(0.2)
        }
        return Color(.secondarySystemBackground)
    }

    private var borderColor: Color {
        guard showResult else {
            return isSelected ? .blue : .clear
        }
        if isCorrect {
            return .green
        }
        if isSelected && !isCorrect {
            return .red
        }
        return .clear
    }

    var body: some View {
        Button(action: onTap) {
            HStack {
                Text(text)
                    .font(.body)
                    .multilineTextAlignment(.leading)
                Spacer()
                if showResult {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : (isSelected ? "xmark.circle.fill" : ""))
                        .foregroundColor(isCorrect ? .green : .red)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(backgroundColor)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(borderColor, lineWidth: 2)
            )
            .cornerRadius(10)
        }
        .buttonStyle(.plain)
        .disabled(showResult)
    }
}
