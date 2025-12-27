import SwiftUI

struct ResultsView: View {
    @ObservedObject var viewModel: QuizViewModel

    private var percentage: Int {
        guard !viewModel.questions.isEmpty else { return 0 }
        return Int(Double(viewModel.score) / Double(viewModel.questions.count) * 100)
    }

    private var message: String {
        switch percentage {
        case 90...100: return "Excellent!"
        case 70..<90: return "Great job!"
        case 50..<70: return "Not bad!"
        default: return "Keep practicing!"
        }
    }

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            VStack(spacing: 16) {
                Text(message)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("\(viewModel.score) / \(viewModel.questions.count)")
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundColor(.blue)

                Text("\(percentage)% correct")
                    .font(.title3)
                    .foregroundColor(.secondary)
            }

            Spacer()

            VStack(spacing: 12) {
                Button(action: viewModel.restartQuiz) {
                    Label("Try Again", systemImage: "arrow.clockwise")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }

                Button(action: viewModel.backToTopics) {
                    Text("Choose Another Topic")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
    }
}
