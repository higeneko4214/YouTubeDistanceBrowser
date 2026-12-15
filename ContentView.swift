import SwiftUI
import WebKit

struct ContentView: View {
    @StateObject private var detector = FaceDistanceDetector()
    
    var body: some View {
        ZStack {
            WebView(url: URL(string: "https://www.youtube.com")!)
                .ignoresSafeArea()
            
            if detector.isTooClose {
                Color.black
                    .ignoresSafeArea()
                    .overlay(
                        VStack(spacing: 20) {
                            Image(systemName: "eye.slash.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.white)
                            Text("顔が近すぎます")
                                .font(.title)
                                .foregroundColor(.white)
                            Text("画面から少し離してください")
                                .font(.title3)
                                .foregroundColor(.white.opacity(0.8))
                        }
                    )
            }
        }
        .onAppear {
            detector.start()
        }
        .onDisappear {
            detector.stop()
        }
    }
}

struct WebView: UIViewRepresentable {
    let url: URL
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.load(URLRequest(url: url))
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
