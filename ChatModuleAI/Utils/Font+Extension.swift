//
//  Font+Extension.swift
//  ChatModuleAI
//
//  Created by DREAMWORLD on 17/07/25.
//

import Foundation
import SwiftUI

extension Font {
    
    // MARK: - NTNeuss Fonts
    
    static let ntNeussMedium = Font.custom("NTNeuss-Medium", size: UIFont.labelFontSize)
    static let ntNeussRegular = Font.custom("NTNeuss-Regular", size: UIFont.labelFontSize)
    
    // MARK: - Times Now Fonts
    
    static let timesNowSemiLight = Font.custom("Times Now SemiLight", size: UIFont.labelFontSize)
}

extension Font {
    
    // MARK: - NTNeuss Fonts
    
    static func ntNeussMedium(size: CGFloat) -> Font {
        .custom("NTNeuss-Medium", size: size)
    }
    
    static func ntNeussRegular(size: CGFloat) -> Font {
        .custom("NTNeuss-Regular", size: size)
    }
    
    // MARK: - Times Now Fonts
    
    static func timesNowSemiLight(size: CGFloat) -> Font {
        .custom("Times Now SemiLight", size: size)
    }
}
