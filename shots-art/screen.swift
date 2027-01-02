import Cocoa
let a = CommandLine.arguments
if a[1] == "mode" {
  let d = CGMainDisplayID()
  let all = CGDisplayCopyAllDisplayModes(d, [kCGDisplayShowDuplicateLowResolutionModes: true] as CFDictionary) as! [CGDisplayMode]
  for m in all { print("mode", m.width, m.height, m.pixelWidth, m.pixelHeight, m.isUsableForDesktopGUI()) }
  let most = a.count > 2 ? Int(a[2])! : 2000
  let good = all.filter { $0.isUsableForDesktopGUI() && $0.width >= 1280 && $0.width <= most }
  if let b = good.max(by: { ($0.pixelWidth * $0.pixelHeight, $0.width) < ($1.pixelWidth * $1.pixelHeight, $1.width) }) { var c: CGDisplayConfigRef?
    CGBeginDisplayConfiguration(&c); CGConfigureDisplayWithDisplayMode(c, d, b, nil)
    print("take", b.width, b.height, b.pixelWidth, CGCompleteDisplayConfiguration(c, .forSession).rawValue); sleep(3) }
  print("now", CGDisplayPixelsWide(d), CGDisplayPixelsHigh(d), NSScreen.main!.backingScaleFactor)
} else {
  let pid = Int(a[2])!
  for w in CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as! [[String: Any]] where (w[kCGWindowOwnerPID as String] as! Int) == pid {
    let b = w[kCGWindowBounds as String] as! [String: Any]
    print(w[kCGWindowNumber as String]!, b["Width"]!, b["Height"]!, w[kCGWindowName as String] ?? "")
  }
}
