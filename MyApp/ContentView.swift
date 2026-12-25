import SwiftUI

struct ContentView: View {
    @State private var count = 0
    @State private var report: Security.Report?

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Hi Karim 👋")
                    .font(.largeTitle.bold())

                Button("Tapped \(count) times") {
                    count += 1
                }
                .buttonStyle(.borderedProminent)

                List {
                    row("Jailbreak", ok: report?.jailbroken == false)
                    row("Debugger", ok: report?.debugger == false)
                    row("App identity", ok: report?.intact == true)
                    row("Install path", ok: report?.cleanInstall == true)
                }
                .listStyle(.insetGrouped)

                Text("الفحص ده على الجهاز بس. القرار الحقيقي لازم ياخده السيرفر.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .padding(.vertical)
            .navigationTitle("MyApp")
            .onAppear { report = Security.inspect() }
        }
    }

    private func row(_ title: String, ok: Bool?) -> some View {
        HStack {
            Text(title)
            Spacer()
            Text(ok == nil ? "—" : (ok! ? "OK" : "Flagged"))
                .foregroundStyle(ok == true ? .green : (ok == false ? .red : .secondary))
                .font(.subheadline.weight(.semibold))
        }
    }
}
