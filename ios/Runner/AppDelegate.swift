import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
  var bonjourService: NSNetService?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    // Publish Bonjour/mDNS service so DolphiniOS can auto-discover this server
    bonjourService = NSNetService(
      domain: "local.",
      type: "_dolphin-dsu._udp",
      name: UIDevice.current.name,
      port: 26760
    )
    bonjourService?.publish()

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
