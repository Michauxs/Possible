//
//  MXSMenuDefines.swift
//  Possible
//
//  Created by Sunfei on 2020/8/19.
//  Copyright © 2020 boyuan. All rights reserved.
//

import UIKit

typealias DelayedBlock = (_ parry:ParryResultType) -> Void
typealias DelayedBlockReturn = (_ parry:ParryResultType) -> MXSHero

typealias CallbackBlock = () -> Void
typealias ReplyResultCallback = (_ parry:ParryResultType, _ pokers:[MXSPoker]?, _ pokerWay:PokerViewWay?, _ callback: @escaping CallbackBlock) -> Void

typealias HeroParryResult = (_ parry:ParryResultType, _ pokers:[MXSPoker]?, _ pokerWay:PokerViewWay?) -> Void


func MXSLog(_ args:Any, _ sign:String = "") {
    #if DEBUG
        print(Date.init(), "MXSSwift :", args, sign)
//    withUnsafePointer(to: args) { ptr in
//        print(Date.init(), sign, ":", args, "  =>P:\(ptr)")
//        print(Date.init(), sign, ":", args, "  =>P:\(ptr.pointee)")
//    }
    #endif
}
func printPointer<T>(ptr: UnsafePointer<T>, _ sign:String="Possible") {
    print(sign)
    print(ptr)
}

let kMsgType: String = "develop_message_type"
let kMsgValue: String = "develop_message_value"


let kSkill: String = "key_skill"
let kSkillPhoto: String = "key_skill_photo"
let kSkillName: String = "key_skill_name"
let kSkilles: String = "key_skill_array"
let kSkillesAssem: String = "key_skill_assem_array"

let kHero: String = "key_hero"
let kHeroName: String = "key_hero_name"
let kHeroPhoto: String = "key_hero_photo"

let SkillBlankPhoto: String = "skill_002"


let FontKaiTiBold: String = "Kaiti SC"
let FontKaiTiRegular: String = "KaiTi_GB2312"
let FontXingKai: String = "FZXingKai-S04S"


let kStringName: String = "name"
let kStringImage: String = "image"
let kStringHP: String = "hp"
let kStringSKFate: String = "skill_fate"
let kStringDesc: String = "desc"

let kStringSkillPower: String = "power"
let kStringSkillMode: String = "mode"
let kStringUnknown: String = "Unknown"


// MARK: -- Poker - hero
enum PickHeroType {
    case PVE
    case PVP
}

//主动/被选择/等待操作
enum HeroSignStatus {
    case blank
    case active
    case selected
    case focus //聚焦
}

//招架+战利类型+
enum ParryResultType : Int {
    case unknown = 0
    case recover
    case receive
    
    case answered//
    case operate
    
    case mismatch//
    case injured
    case beDestroyed//
    case beStolen
    /** */
    case gain
}

     
     
// MARK: -- Poker - poker
enum PokerColor : Int {
    case unknown = 0
    case heart
    case spade
    case club
    case diamond
}

enum PokerState : Int {
    case unknown = 0
    case pass
    case ready
    case handOn
    case transferring
}

enum PokerFunc : Int {
    case unknown = 0
    case attack = 1
    case dodge //闪避
    case warFire
    case arrowes
    case duel
    case steal
    case destroy
    case detect
    case remedy
    case JieDao
    case give//PokerFunc里没有这个枚举，actionFunc和pokerFunc高度重合，为了方便不再起一个类型写在一起
}

enum PokerViewWay : Int {
    case unknown = 0
    case dealcards = 1
    case passed = 2
    case salvage
    case comefrom
    case awayfrom
}
enum PokerFromSource : Int {
    case deck = 0
    case hero = 1
}


// MARK: -- Poker - skill
enum SkillPower : Int {
    case unKnown = 0
    case lock
    case blank
    case redToAttack = 10
    case attackTwoTwiceMaybe = 11
    case WolfSt = 12
    case drink = 13
    case allIsMy = 14
    case attackOrDefense = 15
    case control = 16
    case exchange = 17
    case againPrev = 18
    case amazing = 19
    case giving = 21
    case blackDestory = 22
    case defenseAward = 23
    case defenseAward2 = 24
    case transAttack = 25
    case transInjured = 26
    case needDoubleDefense
    case minsDoubleHP
}

enum SkillState : Int {
    case unknown = 0
    case unused
    /**被动 不可操作*/
    case keepOn
    /**关闭*/
    case unable
    /**开启*/
    case enable
    /**开启后 持续生效*/
    case staring
}
enum SkillMode : Int {
    case unknown = 0
    /**主动*/
    case active = 1
    /**被动*/
    case possive = 2
    /**触发式*/
    case triggerWillGetPok = 10
    
    case triggerWillAttack = 15
    case triggerDoneAttack = 16
    case triggerDefAttack = 17
    
    case triggerWillDefence = 20
    case triggerDoneDefence = 21
    
    case triggerInjured = 25
    case triggerRecovery = 30
}



// MARK: -- RBlock
enum MoveDirection : Int {
    case top = 0
    case left = 1
    case down = 2
    case right = 3
}

enum HeroTodoType {
    case blank
    //顺序
    case sequence
    //循环
    case loop
    //比较
    case comparison
}
