//
//  Font+Extension.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import SwiftUI

extension Font {
    static func gothamRegular(size: CGFloat) -> Font {
        Font.custom("Gotham_Regular", size: size)
    }
    
    static func gothamRounderBold(size: CGFloat) -> Font {
        Font.custom("gothamrnd_bold", size: size)
    }
    
    static func gothamMedium(size: CGFloat) -> Font {
        Font.custom("GOTHAM-MEDIUM", size: size)
    }
    
    static func gothamBold(size: CGFloat) -> Font {
        Font.custom("GOTHAM-BOLD", size: size)
    }
}
