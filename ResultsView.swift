import SwiftUI

struct ResultsView: View {
    let score: Int
    let total: Int
    let onRestart: () -> Void

    var body: some View {
        VStack(spacing: 28) {
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 72))
                .foregroundColor(.accentColor)

            Text("Quiz Complete!")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("You scored \(score) out of \(total)")
                .font(.title2)
                .foregroundColor(.secondary)

            Button("Play Again") {
                onRestart()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding()
    }
}