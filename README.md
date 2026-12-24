# VinKit for iOS

On-device VIN scanner and decoder for iOS apps written in Swift. Reads VINs from printed text and barcodes, checks them and decodes them offline. VinKit is the native SDK behind [react-native-vin](https://github.com/parkr-app/react-native-vin); one license key works for both.

<p align="center">
  <img src="https://vin.parkr.app/screenshots/ios-scan-tesla.webp" width="200" alt="iPhone: a live scan reads the VIN of a 2007 Tesla through the windshield">
  <img src="https://vin.parkr.app/screenshots/ios-details-honda.webp" width="200" alt="iPhone: a Honda VIN decoded to model, trim, engine and factory">
</p>
<p align="center"><sub>Tesla photo: <a href="https://www.flickr.com/photos/35828669@N00/2893147924">Spencer T.</a>, <a href="https://creativecommons.org/licenses/by/2.0/">CC BY 2.0</a>, cropped and sharpened. The Honda label is a sample.</sub></p>

- Fully offline, runs on the device: Apple Vision for text, plus barcodes (Code 39, Code 128, Data Matrix, QR, PDF417)
- Validates the check digit and repairs common misreads (`8`/`B`, `5`/`S`, `0`/`D`…) where the check digit allows it
- Combines reads from several frames before reporting a VIN, so blurry frames don't produce wrong VINs
- Offline decoding: region, country, manufacturer, make, vehicle type, model year, plant and serial number
- Live boxes over the camera preview, zoom, torch and a scan area
- VINs in photos

**The basic scanner is free, also in production.** PRO features need a license key in release builds and work without one in debug, simulator, TestFlight and ad-hoc builds. Get a key at [vin.parkr.app](https://vin.parkr.app/?utm_source=readme-ios).

## Installation

Swift Package Manager: add `https://github.com/parkr-app/vin-ios` and the `VinKit` product. Requires iOS 15.1.

Add `NSCameraUsageDescription` to `Info.plist`, and your key as `VinLicenseKey` (String).

## Live camera

```swift
import AVFoundation
import VinKit

final class ScannerViewController: UIViewController {
  private let camera = VinCameraView()

  override func viewDidLoad() {
    super.viewDidLoad()
    camera.frame = view.bounds
    camera.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    camera.onVin = { result in
      print(result.vin, result.source.rawValue, result.info.make ?? "", result.info.modelYears)
    }
    camera.onError = { error in
      print(error.code.rawValue, error.message)
    }
    view.addSubview(camera)
  }

  override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)
    AVCaptureDevice.requestAccess(for: .video) { _ in
      DispatchQueue.main.async { self.camera.isActive = true }
    }
  }
}
```

`onVin` fires once per VIN when several reads agree; the same VIN is reported again only after it has been out of view for 3 seconds. Each `VinResult` has `vin`, `source` (`.text` or `.barcode`), `checksumValid`, the decoded `info`, and for camera results `box` (fractions of the upright frame) and `frameSize`.

`VinCameraView` properties: `isActive`, `scansText`, `scansBarcodes`, `showFps`, `mockImage` (an image to scan instead of the camera, for the simulator), and the PRO properties `zoom`, `torch`, `throttle` (minimum milliseconds between `onVin` calls, 100 by default; scanning and boxes are not slowed), `region` and `overlayStyle`. Turning off `showOverlay` or `showRegion` is PRO.

```swift
camera.zoom = 2
camera.region = CGRect(x: 0.05, y: 0.12, width: 0.9, height: 0.25)
var style = VinOverlayStyle()
style.boxColor = .systemYellow
camera.overlayStyle = style
```

## Decoding

```swift
let info = Vin.decode("WVWZZZ1KZ8W123456")
Vin.isValid("1HGCM82633A004352")
Vin.find(inText: "VIN: WVW ZZZ 1K Z8W 123456")
```

Model year: position 10 repeats every 30 years. VinKit picks the cycle from position 7 for North American VINs and for VINs with a valid check digit; otherwise `modelYears` lists every possible year, newest first.

## Offline vehicle database (PRO)

Without it, decoding gives the make, country, model year and plant code. The optional database, about 1.9 MB, adds a `details` object with the model, series, trim, body, engine, fuel, transmission, drive and factory. It is read by the native SDK and never goes online. It covers vehicles sold in the US, of every type; for other vehicles `details` is missing. PRO feature: it needs a license key in release builds.

Add the `VinDatabase` product of this package to your app target. VinKit finds it by itself:

```swift
let details = Vin.decode("1HGCM82633A004352")?.details
print(details?.model ?? "", details?.trim ?? "")
```

To keep the file somewhere else, call `Vin.useDatabase(at: url)`.

## Photos (PRO)

```swift
let results = try Vin.scanImage(contentsOf: photoURL)
```

## Telemetry

```swift
Vin.setTelemetryEnabled(false)
```

Runtime telemetry sends at most one anonymous report per day per device: app id and version, OS and SDK versions, build type, license state and disabled PRO features. It never includes device or user identifiers, images or VINs. It is on by default without a license and off with one. Set `VinTelemetryEnabled` (Boolean) in `Info.plist` to change the default. VinKit ships a privacy manifest.

VinKit is licensed under the [Parkr VIN SDK License Agreement](LICENSE.md). Third-party data: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Platforms

One license key covers your app on every platform.

| Platform | Package | Repository |
| --- | --- | --- |
| Expo and React Native | react-native-vin | [parkr-app/react-native-vin](https://github.com/parkr-app/react-native-vin) |
| iOS (Swift) | VinKit | [parkr-app/vin-ios](https://github.com/parkr-app/vin-ios) |
| Android (Kotlin) | app.parkr:vin | [parkr-app/vin-android](https://github.com/parkr-app/vin-android) |
| Flutter | flutter_vin | [parkr-app/flutter_vin](https://github.com/parkr-app/flutter_vin) |
| Capacitor | capacitor-vin | [parkr-app/capacitor-vin](https://github.com/parkr-app/capacitor-vin) |
