import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PlanarityAppIcon")!
    let channel = FlutterMethodChannel(
      name: "dev.wxlfe.planarity/app_icon",
      binaryMessenger: registrar.messenger()
    )
    let alternateIcons = [
      "light": "AppIconLight",
      "dark": "AppIconDark",
      "blueprint": "AppIconBlueprint",
      "christmas-tree": "AppIconChristmasTree",
      "constellation": "AppIconConstellation",
      "knot": "AppIconKnot",
    ]
    channel.setMethodCallHandler { call, result in
      guard call.method == "setIcon" else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let arguments = call.arguments as? [String: Any],
            let id = arguments["id"] as? String,
            id == "dynamic" || alternateIcons[id] != nil else {
        result(FlutterError(code: "invalid_icon", message: "Unknown icon", details: nil))
        return
      }
      DispatchQueue.main.async {
        let application = UIApplication.shared
        guard application.supportsAlternateIcons else {
          result(nil)
          return
        }
        let iconName = alternateIcons[id]
        guard application.alternateIconName != iconName else {
          result(nil)
          return
        }
        application.setAlternateIconName(iconName) { error in
          DispatchQueue.main.async {
            if let error = error {
              result(FlutterError(code: "icon_change_failed", message: error.localizedDescription, details: nil))
            } else {
              result(nil)
            }
          }
        }
      }
    }
  }
}
