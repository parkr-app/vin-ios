import Foundation

public enum VinDatabase {
  public static var url: URL? { Bundle.module.url(forResource: "vin-db", withExtension: "bin") }
}
