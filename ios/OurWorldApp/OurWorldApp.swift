import SwiftUI
import WebKit

@main
struct OurWorldApp: App {
    var body: some Scene {
        WindowGroup {
            OurWorldWebView()
                .ignoresSafeArea()
                .preferredColorScheme(.dark)
        }
    }
}

struct OurWorldWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.backgroundColor = .black
        webView.isOpaque = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.load(URLRequest(url: URL(string: "https://eralash15.github.io/OurWorld/")!))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
