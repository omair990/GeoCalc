import Foundation
#if canImport(UIKit)
import UIKit
#endif

protocol HapticServiceProtocol {
    func lightTap()
    func mediumTap()
    func successFeedback()
    func warningFeedback()
    func errorFeedback()
}

final class HapticService: HapticServiceProtocol {
    var isEnabled: Bool = true

    #if canImport(UIKit)
    private let lightGenerator = UIImpactFeedbackGenerator(style: .light)
    private let mediumGenerator = UIImpactFeedbackGenerator(style: .medium)
    private let notificationGenerator = UINotificationFeedbackGenerator()

    init() {
        lightGenerator.prepare()
        mediumGenerator.prepare()
        notificationGenerator.prepare()
    }

    func lightTap() {
        guard isEnabled else { return }
        lightGenerator.impactOccurred()
    }

    func mediumTap() {
        guard isEnabled else { return }
        mediumGenerator.impactOccurred()
    }

    func successFeedback() {
        guard isEnabled else { return }
        notificationGenerator.notificationOccurred(.success)
    }

    func warningFeedback() {
        guard isEnabled else { return }
        notificationGenerator.notificationOccurred(.warning)
    }

    func errorFeedback() {
        guard isEnabled else { return }
        notificationGenerator.notificationOccurred(.error)
    }
    #else
    init() {}
    func lightTap() {}
    func mediumTap() {}
    func successFeedback() {}
    func warningFeedback() {}
    func errorFeedback() {}
    #endif
}
