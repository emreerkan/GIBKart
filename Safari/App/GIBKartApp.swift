import SafariServices
import SwiftUI

private let extensionID = "dev.ake.GIBKart.Extension"

@main
struct GIBKartApp: App {
  var body: some Scene {
    Window("GİB Kart Doldurma", id: "main") {
      ContentView()
    }
    .windowResizability(.contentSize)
  }
}

struct ContentView: View {
  @State private var error: String?

  var body: some View {
    VStack(spacing: 14) {
      Image(systemName: "creditcard")
        .font(.system(size: 44))
        .foregroundStyle(.tint)
      Text("Safari’nin Genişletmeler ayarında GİB Kart Doldurma’yı işaretleyin.")
      Button("Safari Genişletme Ayarlarını Aç") {
        Task { await openSettings() }
      }
      .controlSize(.large)
      if let error {
        Text(error)
          .font(.caption)
          .foregroundStyle(.red)
      }
    }
    .padding(32)
    .frame(width: 420)
  }

  private func openSettings() async {
    do {
      try await SFSafariApplication.showPreferencesForExtension(withIdentifier: extensionID)
    } catch {
      self.error = error.localizedDescription
    }
  }
}
