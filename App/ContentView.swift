import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 14) {
            Text("Digital Clock")
                .font(.largeTitle.weight(.semibold))

            Text("Add the widget to your Home Screen")
                .font(.headline)

            Text("Touch and hold an empty area on the iPhone Home Screen, tap Edit, then Add Widget. Find and select Digital Clock.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding(.horizontal)

            Text("The time format follows your iPhone settings.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
