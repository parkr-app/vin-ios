# VinKit for iOS

On-device VIN scanner and decoder for iOS. Reads VINs from printed text (Vision) and from barcodes (Code 39, Code 128, Data Matrix, QR, PDF417), checks them, and decodes the manufacturer, country and model year offline.

> Private preview. The release pipeline will publish `VinKit.xcframework` as a release asset here and add a `Package.swift` that points at it.

```swift
import VinKit

let camera = VinCameraView(frame: view.bounds)
camera.onVin = { result in
  print(result.vin, result.source, result.info.make ?? "", result.info.modelYears)
}
view.addSubview(camera)

Vin.decode("WVWZZZ1KZ8W123456")
Vin.isValid("1HGCM82633A004352")
try Vin.scanImage(contentsOf: photoURL)
```

Add `NSCameraUsageDescription` to `Info.plist`. iOS 15.1 or later.
