import SwiftUI

struct QuizView: View {
    @StateObject var model = QuizModel()

    var body: some View {
        if model.isFinished {
            ResultsView(score: model.score,
                        total: model.questions.count,
                        onRestart: model.restart)
        } else {
            VStack(spacing: 24) {
                Text("Question \(model.currentIndex + 1) of \(model.questions.count)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text(model.currentQuestion.text)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                ForEach(model.currentQuestion.answers.indices, id: \.self) { i in
                    Button(action: { model.submitAnswer(i) }) {
                        Text(model.currentQuestion.answers[i])
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                            .foregroundColor(.primary)
                    }
                }

                Spacer()

                Text("Score: \(model.score)")
                    .font(.headline)
                    .foregroundColor(.accentColor)
            }
            .padding()
            .navigationTitle("Tatte Quiz")
        }
    }
}