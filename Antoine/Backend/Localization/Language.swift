//
//  Language.swift
//  Antoine
//
//  Changed by donwinn on 10/12/2026.
// 

import Foundation

struct Language {
    static var availableLanguages: [Language] {
        return Bundle.main.localizations.compactMap { languageCode in
            // Skip over 'Base', it means nothing
            guard languageCode != "Base" else { return nil }
            
            let customNames = scriptSpecificNames[languageCode]
            
            // `Locale.current` reports both `zh-Hans` and `zh-Hant` as "Chinese",
            // so localizations with an explicit script name provide their own names.
            let subtitle = customNames?.subtitles[currentLanguageCode]
                ?? customNames?.subtitles["en"]
                ?? Locale.current.localizedString(forLanguageCode: languageCode)
                ?? customNames?.displayName
            
            guard let subtitleText = subtitle else { return nil }
            
            let displayLocale = Locale(identifier: languageCode)
            guard let displayName = customNames?.displayName
                    ?? displayLocale.localizedString(forLanguageCode: languageCode)?.capitalized(with: displayLocale) else {
                return nil
            }
            
            return Language(displayName: displayName, subtitleText: subtitleText, languageCode: languageCode)
        }
    }
    
    /// Explicit names for localizations that ``Locale`` cannot tell apart,
    /// such as Simplified (`zh-Hans`) and Traditional (`zh-Hant`) Chinese.
    private static let scriptSpecificNames: [String: (displayName: String, subtitles: [String: String])] = [
        "zh-Hans": (displayName: "简体中文",
                    subtitles: ["zh-Hans": "简体中文",
                                "zh-Hant": "簡體中文",
                                "en": "Simplified Chinese"])
    ]
    
    /// The code of the language the UI is currently displayed in.
    private static var currentLanguageCode: String {
        return Preferences.preferredLanguageCode
            ?? Bundle.main.preferredLocalizations.first
            ?? "en"
    }
    
    /// The display name, being the language's name in itself, such as 'русский' in Russian
    let displayName: String
    
    /// The subtitle, being the language's name in the current language,
    /// such as 'Russian' when the user is currently using English.
    let subtitleText: String
    
    /// The language code, such as 'ru'
    let languageCode: String
}
