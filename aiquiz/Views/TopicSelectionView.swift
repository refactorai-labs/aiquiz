import SwiftUI

struct TopicSelectionView: View {
    @ObservedObject var viewModel: QuizViewModel
    @State private var showCustomInput = false
    @State private var customTopicName = ""
    @FocusState private var isInputFocused: Bool

    var body: some View {
        VStack(spacing: 32) {
            Spacer()

            VStack(spacing: 8) {
                Text("Quiz Time")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("Choose a topic to get started")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            VStack(spacing: 16) {
                ForEach(Topic.presets, id: \.displayName) { topic in
                    TopicButton(
                        iconName: topic.iconName,
                        title: topic.displayName
                    ) {
                        viewModel.selectTopic(topic)
                    }
                }

                if showCustomInput {
                    CustomTopicInput(
                        topicName: $customTopicName,
                        isFocused: $isInputFocused,
                        onSubmit: {
                            let trimmed = customTopicName.trimmingCharacters(in: .whitespaces)
                            guard !trimmed.isEmpty else { return }
                            viewModel.selectTopic(.custom(trimmed))
                        },
                        onCancel: {
                            showCustomInput = false
                            customTopicName = ""
                        }
                    )
                } else {
                    TopicButton(
                        iconName: "sparkles",
                        title: "Your Choice"
                    ) {
                        showCustomInput = true
                        isInputFocused = true
                    }
                }
            }
            .padding(.horizontal, 24)

            if let error = viewModel.errorMessage {
                Text(error)
                    .font(.footnote)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }

            Spacer()
        }
    }
}

struct TopicButton: View {
    let iconName: String
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: iconName)
                    .font(.title2)
                    .frame(width: 32)
                Text(title)
                    .font(.headline)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
    }
}

struct CustomTopicInput: View {
    @Binding var topicName: String
    var isFocused: FocusState<Bool>.Binding
    let onSubmit: () -> Void
    let onCancel: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 16) {
                Image(systemName: "sparkles")
                    .font(.title2)
                    .frame(width: 32)
                TextField("Enter your topic...", text: $topicName)
                    .font(.headline)
                    .focused(isFocused)
                    .onSubmit(onSubmit)
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)

            HStack(spacing: 12) {
                Button(action: onCancel) {
                    Text("Cancel")
                        .font(.subheadline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(Color(.tertiarySystemBackground))
                        .cornerRadius(8)
                }
                .buttonStyle(.plain)

                Button(action: onSubmit) {
                    Text("Start Quiz")
                        .font(.subheadline.weight(.medium))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(topicName.trimmingCharacters(in: .whitespaces).isEmpty ? Color.blue.opacity(0.5) : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                .buttonStyle(.plain)
                .disabled(topicName.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
    }
}
