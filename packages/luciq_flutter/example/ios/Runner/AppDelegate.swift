import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {}

// FlutterSceneDelegate isn't available on Flutter 3.24, which CI builds with.
class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let controller = window?.rootViewController as? FlutterViewController else { return }
        let channel = FlutterMethodChannel(name: kLuciqChannelName, binaryMessenger: controller.binaryMessenger)
        let methodCallHandler = LuciqExampleMethodCallHandler()
        channel.setMethodCallHandler { methodCall, result in
            methodCallHandler.handle(methodCall, result: result)
        }
        GeneratedPluginRegistrant.register(with: controller)
    }
}
