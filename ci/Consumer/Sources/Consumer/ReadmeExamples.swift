import AVFoundation
import UIKit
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

func configure(_ camera: VinCameraView) {
  camera.zoom = 2
  camera.torch = true
  camera.throttle = 200
  camera.region = CGRect(x: 0.05, y: 0.12, width: 0.9, height: 0.25)
  var style = VinOverlayStyle()
  style.boxColor = .systemYellow
  style.labelFontSize = 15
  camera.overlayStyle = style
}

func databaseExample() {
  let details = Vin.decode("1HGCM82633A004352")?.details
  print(details?.model ?? "", details?.trim ?? "")
}

func decodeExamples() {
  if let info = Vin.decode("WVWZZZ1KZ8W123456") {
    print(info.make ?? "", info.country ?? "", info.modelYears)
  }
  print(Vin.isValid("1HGCM82633A004352"))
  print(Vin.find(inText: "VIN: WVW ZZZ 1K Z8W 123456"))
}

func scanPhoto(_ url: URL) throws -> [VinResult] {
  try Vin.scanImage(contentsOf: url)
}

func disableTelemetry() {
  Vin.setTelemetryEnabled(false)
}
