//
//  Globals.swift
//  InterView_Test
//
//  Created by Jayesh on 14/12/25.
//

import UIKit

public let isIPad = UIDevice.current.userInterfaceIdiom == .pad ? true : false

enum Globals {
    
    static var deviceHeight = UIScreen.main.bounds.height
    static var deviceWidth = UIScreen.main.bounds.width
    
    static func getValueAsPerDeviceHeight(_ newValue: CGFloat) -> CGFloat {
        let scale = deviceHeight / 956
        let scaledValue = newValue * scale
        return scaledValue
    }
    
    static func getValueAsPerDeviceWidth(_ newValue: CGFloat) -> CGFloat {
        let scale = deviceWidth / 440
        let scaledValue = newValue * scale
        return scaledValue
    }
    
    static func getValueAsPerDeviceIpadHeight(_ newValue: CGFloat) -> CGFloat {
        let size = CGFloat(newValue) * deviceHeight / 1376
        return size
    }
    
    static func getValueAsPerDeviceIpadWidth(_ newValue: CGFloat) -> CGFloat {
        let size = CGFloat(newValue) * deviceWidth / 1032
        return size
    }
}

