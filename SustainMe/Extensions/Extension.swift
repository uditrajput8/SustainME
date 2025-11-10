//
//  Extension.swift
//  SustainMe
//
//  Created by Udit Rajput on 08/11/25.
//

import SwiftUI



struct HideViewModifier: ViewModifier {
let isHidden: Bool
@ViewBuilder func body(content: Content) -> some View {
if isHidden {EmptyView()}else{content}
}
}

// Extending on View to apply to all Views
extension View {
     func hide(if isHiddden: Bool) -> some View {
         ModifiedContent(content: self,modifier: HideViewModifier(isHidden: isHiddden))
        }
}


extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        scanner.scanLocation = 0
        var rgbValue: UInt64 = 0
        scanner.scanHexInt64(&rgbValue)
        
        let r = (rgbValue & 0xff0000) >> 16
        let g = (rgbValue & 0xff00) >> 8
        let b = rgbValue & 0xff
        
        self.init(
            red: CGFloat(r) / 0xff,
            green: CGFloat(g) / 0xff,
            blue: CGFloat(b) / 0xff
        )
    }
}
