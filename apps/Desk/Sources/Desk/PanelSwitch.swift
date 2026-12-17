import CoreGraphics
import DeskRule
import Foundation

struct PanelSwitch {
    static let builtinPanelIdOnAppleSilicon: CGDirectDisplayID = 1

    let state = DeskState()

    func turnPanelOn(because reason: String) {
        let id = state.panelId ?? Self.builtinPanelIdOnAppleSilicon
        let result = Panel.setEnabled(true, display: id)
        state.record("panel-on reason=\(reason) display=\(id) result=\(result)")
    }

    func turnPanelOff(_ panel: DisplayFacts, because reason: String) {
        state.rememberPanelId(panel.id)
        let result = Panel.setEnabled(false, display: panel.id)
        state.record("panel-off reason=\(reason) display=\(panel.id) result=\(result)")
    }
}
