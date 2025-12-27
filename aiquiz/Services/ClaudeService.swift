import Foundation

class ClaudeService {
    private let apiKey: String
    private let baseURL = "https://api.anthropic.com/v1/messages"

    init() {
        guard let path = Bundle.main.path(forResource: "Secrets", ofType: "plist"),
              let dict = NSDictionary(contentsOfFile: path),
              let key = dict["CLAUDE_API_KEY"] as? String else {
            fatalError("Missing Secrets.plist or CLAUDE_API_KEY")
        }
        self.apiKey = key
    }

    func generateQuestions(for topic: Topic) async throws -> [Question] {
        let prompt = """
        Generate exactly 10 multiple choice questions about \(topic.displayName).
        Each question should have exactly 4 choices with only one correct answer.

        Return ONLY a valid JSON array with this exact format, no other text:
        [
          {
            "question": "Question text here?",
            "choices": ["Choice A", "Choice B", "Choice C", "Choice D"],
            "correctIndex": 0
          }
        ]

        Make questions progressively harder. correctIndex is 0-3.
        """

        let requestBody: [String: Any] = [
            "model": "claude-sonnet-4-20250514",
            "max_tokens": 2048,
            "messages": [
                ["role": "user", "content": prompt]
            ]
        ]

        var request = URLRequest(url: URL(string: baseURL)!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
        request.httpBody = try JSONSerialization.data(withJSONObject: requestBody)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw QuizError.apiError
        }

        return try parseResponse(data)
    }

    private func parseResponse(_ data: Data) throws -> [Question] {
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let content = json["content"] as? [[String: Any]],
              let textBlock = content.first,
              let text = textBlock["text"] as? String else {
            throw QuizError.parseError
        }

        guard let jsonData = text.data(using: .utf8),
              let questions = try JSONSerialization.jsonObject(with: jsonData) as? [[String: Any]] else {
            throw QuizError.parseError
        }

        return questions.compactMap { dict -> Question? in
            guard let questionText = dict["question"] as? String,
                  let choices = dict["choices"] as? [String],
                  let correctIndex = dict["correctIndex"] as? Int,
                  choices.count == 4,
                  correctIndex >= 0 && correctIndex < 4 else {
                return nil
            }
            return Question(text: questionText, choices: choices, correctIndex: correctIndex)
        }
    }
}

enum QuizError: Error {
    case apiError
    case parseError
}
