import Foundation
var failed = 0
func check(_ ok: Bool, _ name: String) { print(ok ? "OK  " : "FAIL", name); if !ok { failed += 1 } }
func p(_ s: String) -> String { TBSequence.parse(s).map { $0.map { "\($0.minutes)\($0.kind.rawValue)" }.joined(separator: " ") } ?? "nil" }
for (i, o) in [("15A 5P 15A 5N","15A 5P 15A 5N"),("18A5P15A5N","18A 5P 15A 5N"),("18 a 5 p","18A 5P"),("40A+3N","40A 3N"),("25A, 5P - 8A","25A 5P 8A"),("240A","240A"),
  ("","nil"),("  ","nil"),("A","nil"),("0A","nil"),("241A","nil"),("15 5P","nil"),("15","nil"),("15A 5","nil"),("15X","nil"),("15-A","nil"),("99999999999999999999A","nil")] { check(p(i) == o, "parse '\(i)' -> \(p(i))") }
let t = TBTimer()
t.sequenceText = "2A 1P 1N"
t.start(); check(t.timer != nil && TBStatusItem.shared.title!.hasPrefix("A "), "Start: \(TBStatusItem.shared.title!)")
// normaler Ablauf mit 0,8 s Verzug: nächster Abschnitt zählt ab geplantem Ende
var due = Date().addingTimeInterval(-0.8); t.finishTime = due; t.onTick()
check(t.index == 1 && !t.isPaused && abs(t.finishTime.timeIntervalSince(due) - 60) < 0.001, "kein Aufsummieren")
// Schlaf: 10 min über dem Ende
t.finishTime = Date().addingTimeInterval(-600); t.onTick()
check(t.timer != nil && t.index == 2 && t.isPaused, "nach Schlaf pausiert: \(TBStatusItem.shared.title ?? "-") / \(TBNotificationCenter.log.last!)")
t.onTick(); check(t.index == 2 && t.isPaused, "bleibt pausiert")
t.togglePause(); check(!t.isPaused && abs(t.finishTime.timeIntervalSinceNow - 60) < 0.5, "Fortsetzen: volle Dauer")
// Schlaf über das Ende des letzten Abschnitts
t.finishTime = Date().addingTimeInterval(-600); t.onTick()
check(t.timer == nil && t.player.log.last == "end" && TBNotificationCenter.log.last!.hasPrefix("Fertig"), "letzter Abschnitt -> Fertig")
t.start(); t.togglePause(); t.skip(); check(t.index == 1 && !t.isPaused, "Weiter aus Pause")
t.stop(); check(t.player.log.last == "stop" && TBStatusItem.shared.title == nil, "Stopp beendet Ton")
exit(failed == 0 ? 0 : 1)
