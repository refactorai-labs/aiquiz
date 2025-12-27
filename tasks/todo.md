# AI Quiz App Implementation

## Todo List

- [x] Create Models.swift with Topic, Question, and QuizState
- [x] Create .gitignore file
- [x] Create Secrets.plist for API key storage
- [x] Create ClaudeService.swift for Claude API integration
- [x] Create QuizViewModel.swift for state management
- [x] Create TopicSelectionView.swift for topic selection
- [x] Create QuizView.swift for quiz gameplay
- [x] Create ResultsView.swift for score display
- [x] Update ContentView.swift to wire everything together
- [x] Add custom topic feature ("Your Choice")

## Review

### Summary of Changes

Created a complete iOS quiz application with the following components:

**Models** (`aiquiz/Models/Models.swift`):
- `Topic` enum with Swift, .NET, React options + custom topic support
- `Question` struct for quiz questions
- `QuizState` enum for app state management

**Services** (`aiquiz/Services/ClaudeService.swift`):
- API integration with Claude for question generation
- Reads API key from Secrets.plist
- Parses JSON response into Question objects

**ViewModels** (`aiquiz/ViewModels/QuizViewModel.swift`):
- Single ViewModel managing all quiz state
- Handles topic selection, question loading, answer submission
- Manages navigation between screens

**Views**:
- `TopicSelectionView.swift` - Home screen with 3 preset topics + "Your Choice" custom input
- `QuizView.swift` - Question display with 4 answer choices and feedback
- `ResultsView.swift` - Score display with retry/new topic options
- `ContentView.swift` - Main container with state-based navigation

**Configuration**:
- `.gitignore` - Ignores Secrets.plist and Xcode files
- `Secrets.plist` - Template for API key (add your Claude API key here)

### Setup Instructions

1. Open `aiquiz/Secrets.plist`
2. Replace `YOUR_API_KEY_HERE` with your Claude API key
3. Build and run the app

### Notes

- Clean, minimal iOS design using system fonts and colors
- Simple MVVM architecture with single ViewModel
- No external dependencies
- All models in one file for simplicity
