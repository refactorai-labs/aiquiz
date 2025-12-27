import Foundation
import Combine

@MainActor
class QuizViewModel: ObservableObject {
    @Published var state: QuizState = .selecting
    @Published var questions: [Question] = []
    @Published var currentIndex = 0
    @Published var score = 0
    @Published var selectedAnswer: Int? = nil
    @Published var errorMessage: String? = nil

    private let claudeService = ClaudeService()
    private var selectedTopic: Topic?

    var currentQuestion: Question? {
        guard currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }

    var progress: Double {
        guard !questions.isEmpty else { return 0 }
        return Double(currentIndex) / Double(questions.count)
    }

    func selectTopic(_ topic: Topic) {
        selectedTopic = topic
        state = .loading
        errorMessage = nil

        Task {
            do {
                questions = try await claudeService.generateQuestions(for: topic)
                currentIndex = 0
                score = 0
                selectedAnswer = nil
                state = .playing
            } catch {
                errorMessage = "Failed to load questions. Please try again."
                state = .selecting
            }
        }
    }

    func submitAnswer(_ index: Int) {
        guard selectedAnswer == nil else { return }
        selectedAnswer = index

        if index == currentQuestion?.correctIndex {
            score += 1
        }
    }

    func nextQuestion() {
        selectedAnswer = nil
        if currentIndex + 1 < questions.count {
            currentIndex += 1
        } else {
            state = .results
        }
    }

    func restartQuiz() {
        guard let topic = selectedTopic else { return }
        selectTopic(topic)
    }

    func backToTopics() {
        state = .selecting
        questions = []
        currentIndex = 0
        score = 0
        selectedAnswer = nil
        selectedTopic = nil
    }
}
