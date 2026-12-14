//
//  HeroDoneNote.swift
//  Possible
//
//  Created by Sunfei on 2026/12/14.
//  Copyright © 2026 boyuan. All rights reserved.
//

import Foundation

/** 响应管理栈 */
class HeroDoneStack {
    var stack:[ToDoHeroNode] = []
    
    func currentTop() -> MXSHero? {
        
    }
    
    func takeIn(_ reply:MXSHero) -> ToDoHeroNode? {
        guard let top = stack.last else { return }
        
        let part = top.parts.first { someone in someone.part.name == reply.name }
        if part {
            part.done = true
            part.part_action = reply.holdAction
        }
        
        if top.parts.filter({ someone in someone.done == true })
    }
    
    func appendNode(type:HeroTodoType, offens:MXSHero, defens:[MXSHero], action:MXSOneAction) {
        stack.append(ToDoHeroNode.init(type:type, from: offens, recver: defens.reversed(), action: action))
    }
}

/** 栈元素 */
class ToDoHeroNode {
    var from:MXSHero = MXSHeroCmd.shared.getNewBlankHero()
    var recver:[MXSHero] = []
    var parts:[ToDoHeroNodePart] = []
    weak var action:MXSOneAction?
    
    var doType:HeroTodoType = .blank
    
    init() {
        
    }
    init(type:HeroTodoType, from: MXSHero, recver: [MXSHero], action: MXSOneAction) {
        self.doType = type
        self.from = from
        self.recver = recver
        self.action = action
        
        for hero in recver {
            parts.append(ToDoHeroNodePart(part: hero, action: action))
        }
    }
}

/** 栈元素子 */
class ToDoHeroNodePart {
    
    var part:MXSHero = MXSHeroCmd.shared.getNewBlankHero()
    weak var action:MXSOneAction?
    
    var part_action:MXSOneAction?
    var done:Bool = false
    
    init() {
        
    }
    
    init(part: MXSHero, action: MXSOneAction) {
        
        self.part = part
        self.action = action
    }
}


