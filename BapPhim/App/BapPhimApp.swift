import SwiftUI

@main
struct BapPhimApp: App {
    var body: some Scene {
        WindowGroup {
            WebContainerView()
                .preferredColorScheme(.dark)
        }
    }
}
