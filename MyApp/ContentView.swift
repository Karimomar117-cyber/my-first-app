import SwiftUI

struct ContentView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 24) {
            Text("Hi Karim 👋")
                .font(.largeTitle.bold())
            Text("Built on GitHub Actions, signed on Windows.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button("Tapped \(count) times") {
                count += 1
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
