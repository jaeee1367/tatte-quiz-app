import Foundation

class QuizModel: ObservableObject {
    @Published var currentIndex = 0
    @Published var score = 0
    @Published var isFinished = false

    let questions: [Question] = [
        Question(text: "What city is Tatte originally from?",
                 answers: ["New York", "Boston", "Washington D.C.", "Chicago"],
                 correctIndex: 1),
        Question(text: "Which of these is a Tatte signature item?",
                 answers: ["Avocado Toast", "Shakshuka", "Croissant", "Bagel"],
                 correctIndex: 1),
        Question(text: "Tatte is known for what style of baking?",
                 answers: ["French", "Israeli-inspired", "Italian", "Southern"],
                 correctIndex: 1),
        Question(text: "Which drink is a Tatte menu staple?",
                 answers: ["Bubble Tea", "Matcha Latte", "Cortado", "Kombucha"],
                 correctIndex: 2),
        Question(text: "What does 'Tatte' mean in Hebrew?",
                 answers: ["Bread", "Father", "Morning", "Sweet"],
                 correctIndex: 1),
    ]

    var currentQuestion: Question { questions[currentIndex] }

    func submitAnswer(_ index: Int) {
        if index == currentQuestion.correctIndex { score += 1 }
        if currentIndex + 1 < questions.count {
            currentIndex += 1
        } else {
            isFinished = true
        }
    }

    func restart() {
        currentIndex = 0
        score = 0
        isFinished = false
    }
}