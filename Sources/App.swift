import SwiftUI

@main
struct CatStoreApp: App {
var body: some Scene {
WindowGroup {
ContentView()
}
}
}

struct ContentView: View {
@State private var statusText = "Welcome to CatStore!"

var body: some View {
    VStack(spacing: 24) {
        Image(systemName: "cat.fill")
            .resizable()
            .scaledToFit()
            .frame(width: 80, height: 80)
            .foregroundColor(.blue)

        Text("CatStore")
            .font(.largeTitle)
            .fontWeight(.bold)

        Text(statusText)
            .font(.body)
            .foregroundColor(.secondary)

        Button(action: {
            statusText = "CatStore is ready on iOS 15.4.1!"
        }) {
            Text("Check System")
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(14)
        }
        .padding(.horizontal, 40)
    }
    .padding()
}
}
