import AppKit
import SwiftUI
extension NSImage.Name { static let idle = Self("i"); static let work = Self("w"); static let shortRest = Self("s"); static let longRest = Self("l") }
enum TBSlot { case work, rest, post, end }
class TBPlayer { var log: [String] = []; func play(_ s: TBSlot) { log.append("\(s)") }; func stop() { log.append("stop") } }
class TBNotificationCenter { static var log: [String] = []; func send(title: String, body: String) { Self.log.append(title + "|" + body) } }
class TBStatusItem { static let shared = TBStatusItem(); var title: String?; func setTitle(title: String?) { self.title = title }; func setIcon(name: NSImage.Name?) {} }
enum KS { case startStopTimer }
enum KeyboardShortcuts { static func onKeyUp(for: KS, action: @escaping () -> Void) {} }
