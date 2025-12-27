import Foundation

enum Topic: Equatable {
    case swift
    case dotnet
    case react
    case custom(String)

    static let presets: [Topic] = [.swift, .dotnet, .react]

    var displayName: String {
        switch self {
        case .swift: return "Swift Development"
        case .dotnet: return ".NET Development"
        case .react: return "React"
        case .custom(let name): return name
        }
    }

    var iconName: String {
        switch self {
        case .swift: return "swift"
        case .dotnet: return "server.rack"
        case .react: return "atom"
        case .custom: return "sparkles"
        }
    }
}

struct Question: Identifiable {
    let id = UUID()
    let text: String
    let choices: [String]
    let correctIndex: Int
}

enum QuizState: Equatable {
    case selecting
    case loading
    case playing
    case results
}
