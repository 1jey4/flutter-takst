import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let channelName = "com.example.task_management_app/device_info"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: channelName,
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )

    channel.setMethodCallHandler { call, result in
      UIDevice.current.isBatteryMonitoringEnabled = true
      switch call.method {
      case "getBatteryLevel":
        let level = UIDevice.current.batteryLevel
        if level >= 0 {
          result(Int(level * 100))
        } else {
          result(
            FlutterError(
              code: "UNAVAILABLE",
              message: "Battery level unavailable.",
              details: nil
            )
          )
        }
      case "getDeviceInfo":
        let level = UIDevice.current.batteryLevel
        let batteryPercent = level >= 0 ? "\(Int(level * 100))%" : "Unavailable"
        let chargingState: String
        switch UIDevice.current.batteryState {
        case .charging: chargingState = "Charging"
        case .full: chargingState = "Full"
        case .unplugged: chargingState = "Not charging"
        default: chargingState = "Unknown"
        }
        result([
          "deviceName": UIDevice.current.name,
          "model": UIDevice.current.model,
          "manufacturer": "Apple",
          "brand": "Apple",
          "androidVersion": "\(UIDevice.current.systemName) \(UIDevice.current.systemVersion)",
          "sdkVersion": UIDevice.current.systemVersion,
          "ram": String(format: "%.2f GB", Double(ProcessInfo.processInfo.physicalMemory) / (1024.0 * 1024.0 * 1024.0)),
          "hardware": "Apple Silicon / iOS",
          "supportedAbis": "arm64",
          "chargingStatus": chargingState,
          "batteryHealth": "Good",
          "batteryLevel": batteryPercent,
        ])
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }
}
