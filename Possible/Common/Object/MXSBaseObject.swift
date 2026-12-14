//
//  MXSObject.swift
//  Possible
//
//  Created by Sunfei on 2024/4/10.
//  Copyright © 2024 boyuan. All rights reserved.
//

import UIKit
import Foundation

class MXSBaseObject {
    
}


protocol CallbackProtocol {
    //var name: String { get }
    func function(_ name: String, args: [String: Any])
    func function_back(_ name: String, args: [String: Any]) -> Any
}

// 协议扩展提供默认实现
//extension CallbackProtocol {
//    func function(_ name: String, args: [String: Any]) {
//        
//    }
//    
//    func function_back(_ name: String, args: [String: Any]) -> Any {
//        return 0
//    }
//}


