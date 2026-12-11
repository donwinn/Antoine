//
//  Foundation.swift
//  Antoine
//
//  Changed by donwin on 11/12/2026.
//

import Foundation

extension DateFormatter {
    convenience init(dateFormat: String) {
        self.init()
        self.dateFormat = dateFormat
    }
}

extension Notification.Name {
    /// For when the timer interval for ``StreamViewController`` changes
    static var streamTimerIntervalDidChange: Notification.Name {
        return NSNotification.Name("timerIntervalDidChange")
    }
}

extension URL: ExpressibleByStringLiteral {
    public init(stringLiteral value: StringLiteralType) {
        self.init(string: value)!
    }
}

extension Bundle {
    static func makeLocalizationBundle(preferredLanguageCode: String? = Preferences.preferredLanguageCode) -> Bundle {
        guard let code = preferredLanguageCode,
        let path = Bundle.main.path(forResource: code, ofType: "lproj"),
        let bundle = Bundle(path: path) else {
           return Bundle.main
        }
        return bundle
    }
    
    // MAKE SURE TO UPDATE THIS WHENEVER `Preferences.preferredLanguageCode` IS CHANGED!!
    static var preferredLocalizationBundle = makeLocalizationBundle()
}
extension String {
    static func localized(_ name: String) -> String {
        return NSLocalizedString(name, bundle: .preferredLocalizationBundle, comment: "")
    }
    
    static func localized(_ name: String, arguments: CVarArg...) -> String {
        return String(format: NSLocalizedString(name, bundle: .preferredLocalizationBundle, comment: ""), arguments: arguments)
    }
    
    func localized() -> String {
        return String.localized(self)
    }
}
