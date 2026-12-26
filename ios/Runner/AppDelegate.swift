import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
    private let watchBridge = WatchBridgeRetry<WatchPlatformBridge>()
    private var messenger: FlutterBinaryMessenger?

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        NotificationCenter.default.addObserver(self, selector: #selector(attachWatchBridge),
            name: UIApplication.protectedDataDidBecomeAvailableNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(attachWatchBridge),
            name: UIApplication.didBecomeActiveNotification, object: nil)
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    // With the scene life cycle, the engine only exists once the storyboard's
    // FlutterViewController loads, so plugins and channels are registered here.
    func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
        GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
        messenger = engineBridge.applicationRegistrar.messenger()
        attachWatchBridge()
    }

    @objc private func attachWatchBridge() {
        guard let messenger else { return }
        _ = watchBridge.resolve { try WatchPlatformBridge(messenger: messenger) }
    }
}

class SceneDelegate: FlutterSceneDelegate {
    private var privacyProtectionWindow: UIWindow?

    override func sceneWillResignActive(_ scene: UIScene) {
        super.sceneWillResignActive(scene)
        showPrivacyProtection(in: scene)
    }

    override func sceneDidBecomeActive(_ scene: UIScene) {
        super.sceneDidBecomeActive(scene)
        privacyProtectionWindow?.isHidden = true
        privacyProtectionWindow = nil
    }

    private func showPrivacyProtection(in scene: UIScene) {
        guard privacyProtectionWindow == nil, let windowScene = scene as? UIWindowScene else { return }

        let controller = UIViewController()
        controller.view.backgroundColor = UIColor(red: 18/255, green: 18/255, blue: 18/255, alpha: 1.0) // #121212
        if let logo = UIImage(named: "LaunchImage") {
            let imageView = UIImageView(image: logo)
            imageView.contentMode = .scaleAspectFit
            controller.view.addSubview(imageView)
            imageView.center = controller.view.center
        }

        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = controller
        window.windowLevel = .alert + 1
        // Shown without becoming key, so plugins keep presenting from the app's window.
        window.isHidden = false
        privacyProtectionWindow = window
    }
}
