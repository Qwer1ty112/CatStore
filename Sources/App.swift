import SwiftUI

struct AppItem: Identifiable {
let id = UUID()
let name: String
let subtitle: String
let icon: String
let bundleId: String
let ipaUrl: String
}

@main
struct CatStoreApp: App {
var body: some Scene {
WindowGroup {
ContentView()
}
}
}

struct ContentView: View {
@Environment(.openURL) var openURL
@State private var customName = ""
@State private var customUrl = ""
@State private var useTrollStore = true

let featuredApps = [
    AppItem(
        name: "CatStore Latest",
        subtitle: "Official CatStore Client",
        icon: "shippingbox.fill",
        bundleId: "com.qwer1ty112.catstore",
        ipaUrl: "https://github.com"
    ),
    AppItem(
        name: "TrollStore",
        subtitle: "Perma-signing Utility",
        icon: "wrench.and.screwdriver.fill",
        bundleId: "com.opa334.TrollStore",
        ipaUrl: "https://github.com"
    )
]

var body: some View {
    NavigationView {
        List {
            Section(header: Text("Install Method")) {
                Toggle("Open directly in TrollStore", isOn: $useTrollStore)
            }

            Section(header: Text("Featured Apps")) {
                ForEach(featuredApps) { app in
                    HStack(spacing: 14) {
                        Image(systemName: app.icon)
                            .font(.title2)
                            .foregroundColor(.white)
                            .frame(width: 48, height: 48)
                            .background(Color.blue)
                            .cornerRadius(12)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(app.name)
                                .font(.headline)
                            Text(app.subtitle)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Button("GET") {
                            triggerInstall(name: app.name, bundleId: app.bundleId, ipaUrl: app.ipaUrl)
                        }
                        .font(.system(size: 15, weight: .bold))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 6)
                        .background(Color.blue.opacity(0.15))
                        .foregroundColor(.blue)
                        .cornerRadius(16)
                    }
                    .padding(.vertical, 4)
                }
            }
            
            Section(header: Text("Custom IPA Installer"), footer: Text("Supports direct HTTPS links to .ipa or .tar files")) {
                TextField("App Name (optional)", text: $customName)
                TextField("https://example.com", text: $customUrl)
                    .keyboardType(.URL)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                
                Button(action: {
                    let name = customName.isEmpty ? "Custom App" : customName
                    triggerInstall(name: name, bundleId: "com.catstore.custom", ipaUrl: customUrl)
                }) {
                    Text("Install App")
                        .frame(maxWidth: .infinity)
                        .fontWeight(.semibold)
                }
                .disabled(!customUrl.starts(with: "https://"))
            }
        }
        .navigationTitle("CatStore")
    }
}

func triggerInstall(name: String, bundleId: String, ipaUrl: String) {
    if useTrollStore {
        if let encodedUrl = ipaUrl.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
           let tsUrl = URL(string: "apple-magnifier://install?url=\(encodedUrl)") {
            openURL(tsUrl)
            return
        }
    }
    
    let plist = """
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com">
    <plist version="1.0">
    <dict>
        <key>items</key>
        <array>
            <dict>
