//
//  Extensions.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 27/02/26.
//

import SwiftUI

extension UIDevice{
    static var isVisionOs: Bool{
        #if os(visionOS)
        return true
        #else
        return false
        #endif
    }
}
