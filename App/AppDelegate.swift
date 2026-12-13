import UIKit
import WebKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // 保持 iPad 屏幕常亮不休眠
        UIApplication.shared.isIdleTimerDisabled = true

        window = UIWindow(frame: UIScreen.main.bounds)
        window?.rootViewController = TVWebViewController()
        window?.makeKeyAndVisible()
        return true
    }
}

class TVWebViewController: UIViewController {
    var webView: WKWebView!

    override var prefersStatusBarHidden: Bool { return true }
    override var prefersHomeIndicatorAutoHidden: Bool { return true }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 4/255, green: 11/255, blue: 36/255, alpha: 1)

        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []

        webView = WKWebView(frame: view.bounds, configuration: config)
        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.bounces = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.isOpaque = false
        webView.backgroundColor = .clear
        view.addSubview(webView)

        if let url = URL(string: "http://129.204.56.3:3080/tv.html") {
            webView.load(URLRequest(url: url))
        }
    }
}
