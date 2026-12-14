//
//  MXSPokerCmd.swift
//  Possible
//
//  Created by Sunfei on 2020/8/20.
//  Copyright © 2020 boyuan. All rights reserved.
//

import UIKit
import Foundation

class MXSPoker : NSObject {
    var uid: Int = 0
    var state: PokerState = .unknown
    var number: Int = 0
    var color: PokerColor = .unknown
    var colorGuise: PokerColor = .unknown
    var funcFate: PokerFunc = .unknown
    var funcGuise: PokerFunc = .unknown {
        didSet {
            self.concreteView?.funcGuiseNameLabel.isHidden = funcFate == funcGuise
            self.concreteView?.actionGuise = funcGuise
        }
    }
    
    var attribute: Array<Any>?
    
    /**[state number color text]*/
    init(_ attri:Array<Any>) {
        attribute = attri
        
        state = attri[0] as! PokerState
        let n = attri[1] as! Int
        number = n
        let c = attri[2] as! PokerColor
        color = c
        colorGuise = c
        let a = attri[3] as! PokerFunc
        funcFate = a
        funcGuise = a
        uid = c.rawValue * 100 + n as Int
    }
    
    var concreteView: MXSPokerView? {
        didSet {
            concreteView?.belong = self
            
            concreteView?.numb = number
            concreteView?.color = color
            concreteView?.action = funcFate
        }
    }
    var isPicked: Bool = false {
        didSet {
            concreteView?.isUp = isPicked
        }
    }
}


class MXSPokerCmd {
    
    var pokers: Array<MXSPoker> = Array<MXSPoker>()
    var pokers_ready: Array<MXSPoker> = Array<MXSPoker>()
    
    var priority: Array<PokerFunc> = [.steal, .destroy, .warFire, .arrowes, .duel, .attack]
    
    
    static let shared : MXSPokerCmd = {
        let single = MXSPokerCmd.init()
        let color:Array<PokerColor> = [.heart, .spade, .club, .diamond]
//        let action:Array<PokerFunc> = [.duel, .remedy, .attack, .attack, .attack, .dodge, .dodge, .dodge, .steal, .JieDao, .destroy, .remedy, .detect,
//                                       .duel, .warFire, .warFire, .arrowes, .arrowes, .attack, .attack, .dodge, .steal, .JieDao, .destroy, .remedy, .detect]
        let action:Array<PokerFunc> = [.warFire, .warFire, .warFire, .warFire, .warFire, .dodge, .dodge, .dodge, .arrowes, .arrowes, .destroy, .arrowes, .arrowes,
                                       .arrowes, .arrowes, .arrowes, .arrowes, .arrowes, .attack, .arrowes, .dodge, .arrowes, .arrowes, .destroy, .arrowes, .arrowes]
        
        for index in 0..<13*2 {
            let poker_numb = (index%13) + 1
            for type in color {
                let pok = MXSPoker.init([PokerState.pass, poker_numb, type, action[index]])
                single.pokers.append(pok)
            }
        }
        return single
    }()
    
    func ready() {
        //nothing todo
    }
    public func push(_ count: Int) -> Array<MXSPoker> {
        var tmp = Array<MXSPoker>()
        for _ in 0..<count {
            if pokers_ready.count == 0 { //
                if !shuffle() { //get passed pokers -> 0
                    return tmp
                }
            }
            let last = pokers_ready.removeLast()
            last.state = .handOn
            tmp.append(last)
        }
        MXSLog(tmp, "dealcard pokers")
        return tmp
    }
    
    public func shuffle() -> Bool {
        for poker in pokers {
            if poker.state == PokerState.pass {
                poker.state = .ready
                pokers_ready.append(poker)
            }
        }
        
        if pokers_ready.count == 0 {
            return false
        }
        else {
            pokers_ready.shuffle()
            return true
        }
    }
    
    func packagePoker(){
        for poker in pokers {
            poker.state = .pass
        }
    }
    func someoneFromUid(_ uid:Int) -> MXSPoker? {
        if let index = pokers.firstIndex(where: { (poker) -> Bool in poker.uid == uid }) {
            let p = pokers[index]
            return p
        }
        return nil
    }
    func getPokersFromUids(_ poker_uid_arr: Array<Int>) -> Array<MXSPoker> {
//        if let index = pokers.firstIndex(where: { (poker) -> Bool in poker.uid == uid }) {
//            let p = pokers[index]
//            return p
//        }
//        return nil
        
        var poker_arr:Array<MXSPoker> = Array<MXSPoker>()
        for uid in poker_uid_arr {
            if let p = MXSPokerCmd.shared.someoneFromUid(uid) {
                poker_arr.append(p)
            }
        }
        return poker_arr
    }
}

