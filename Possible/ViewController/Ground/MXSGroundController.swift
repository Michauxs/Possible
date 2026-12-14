//
//  MXSGroundController.swift
//  HaiOn
//
//  Created by Sunfei on 2020/8/12.
//  Copyright © 2020 boyuan. All rights reserved.
//

import UIKit


class MXSGroundController: MXSViewController {
    
    
    let pickHeroView = MXSPickHeroView.init(frame: CGRect.init(x: 0, y: 0, width: MXSSize.Sw, height: MXSSize.Sh))
    
    /* -------- user enterface view -------- */
    let passedView: MXSPassedView = MXSPassedView.init()
    let leadingView: MXSLeadingView = MXSLeadingView.init()
    
    var player: MXSHero = MXSHeroCmd.shared.getNewBlankHero()
    let playerView = MXSHeroView.init(seqNo: 1)
    let graspPokerView: MXSGraspPokerView = MXSGraspPokerView.init(frame: CGRect.zero)
    let skillDivView: UIScrollView = UIScrollView.init()
    /* --------                    -------- */
    
    var heroConcreteView:[MXSHeroView] = [MXSHeroView]()
    
    var numberOfChair: Int = 0 {
        didSet {
            for index in 2...numberOfChair {
                let oppontView = MXSHeroView.init(seqNo: index)
                //view.addSubview(oppontView)
                oppontView.controller = self
                
                self.heroConcreteView.append(oppontView)
            }
            
            var frameArray:[CGRect] = [CGRect]()
            let top_width = MXSSize.Sw - MXSSize.Hw*2
            
            if numberOfChair == 2 {
                frameArray = [CGRect(x: (MXSSize.Hw + top_width - MXSSize.Hw)*0.5, y: 0, width: MXSSize.Hw, height: MXSSize.Hh)]
                
            }
            else if numberOfChair == 3 {
                frameArray = [CGRect(x: MXSSize.Hw + top_width*0.66 - MXSSize.Hw*0.5, y: 0, width: MXSSize.Hw, height: MXSSize.Hh),
                              CGRect(x: MXSSize.Hw + top_width*0.33 - MXSSize.Hw*0.5, y: 0, width: MXSSize.Hw, height: MXSSize.Hh)]
            }
            else if numberOfChair == 4 {
                frameArray = [CGRect(x: MXSSize.Hw + top_width*0.75 - MXSSize.Hw*0.5, y: 0, width: MXSSize.Hw, height: MXSSize.Hh),
                              CGRect(x: MXSSize.Hw + top_width*0.5 - MXSSize.Hw*0.5, y: 0, width: MXSSize.Hw, height: MXSSize.Hh),
                              CGRect(x: MXSSize.Hw + top_width*0.25 - MXSSize.Hw*0.5, y: 0, width: MXSSize.Hw, height: MXSSize.Hh)]
            }
            else if numberOfChair > 4 {
                frameArray.append(CGRect(x: MXSSize.Sw - MXSSize.Hw, y:(MXSSize.Sh - MXSSize.Hh)*0.5 , width: MXSSize.Hw, height: MXSSize.Hh))
                let top_numb:CGFloat = CGFloat(numberOfChair-3)
                let div_width = top_width / top_numb
                for index in 0..<numberOfChair-3 {
                    frameArray.append(CGRect(x: MXSSize.Hw + top_width - div_width*CGFloat(index+1) + (div_width-MXSSize.Hw)*0.5, y:0 , width: MXSSize.Hw, height: MXSSize.Hh))
                }
                
                frameArray.append(CGRect(x: 0, y:(MXSSize.Sh - MXSSize.Hh)*0.5 , width: MXSSize.Hw, height: MXSSize.Hh))
            }
            else {
                //frameArray = []
            }
            // frame:     | 0 | 1 | 2 |
            //  view: | 0 | 1 | 2 | 3 |
            for index in 0..<frameArray.count {
                let someoneView = self.heroConcreteView[index+1]
                view.addSubview(someoneView)
                someoneView.frame = frameArray[index]
            }
        }
    }
    
    //MARK:- viewdidload
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        MXSNetServ.shared.belong = self
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        /** self.backgroundColor = UIColor(patternImage: UIImage(named:"recentExam_bgimg")!) //平铺  */
        /*self.view.layer.contents = UIImage.init(named: "play_bg")?.cgImage  // 拉伸*/
        
        MXSJudge.cmd.desktop = self;
        MXSPokerCmd.shared.ready()
        
        self.initionalSubViewes()
        /*--------------------------------------------*/
        self.readyModelForView()
    }
        
    func initionalSubViewes() {
        let pveBtn = UIButton.init("Close", fontSize: 14, textColor: .black, backgColor: .darkGray)
        pveBtn.frame = CGRect.init(x: 15, y: 15, width: 64, height: 40)
        view.addSubview(pveBtn)
        pveBtn.addTarget(self, action: #selector(didCloseGameBtnClick), for: .touchUpInside)
        /*--------------------------------------------*/
        
        
        /*--------------------------------------------*/
        
        
        /*--------------------------------------------*/
        let margin: CGFloat = MXSSize.Pw + 30.0
        passedView.frame = CGRect.init(x: margin, y: MXSSize.Hh + 5, width: MXSSize.Sw - margin * CGFloat(2), height: MXSSize.Ph)
        passedView.control = self
        view.addSubview(passedView)
        passedView.clearPokersView()
        /*--------------------------------------------*/
        let enterfaceView = UIView.init()
        enterfaceView.backgroundColor = UIColor.init(75, 80, 100)
        enterfaceView.frame = CGRect.init(x: 0, y: MXSSize.Sh - MXSSize.Hh + 15, width: MXSSize.Sw, height: MXSSize.Hh-15)
        view.addSubview(enterfaceView)
        /*--------                         ----------*/
        let middle_width:CGFloat = MXSSize.Sw - 10 - MXSSize.Hw - 10 - 10 - MXSSize.Hw
        let skill_width:CGFloat = MXSSize.Hw
        leadingView.frame = CGRect(x: 10 + MXSSize.Hw + 10, y: enterfaceView.frame.minY - 44, width: middle_width, height: 44)
        view.addSubview(leadingView)
        leadingView.controller = self
        
        playerView.frame = CGRect.init(x: 10, y: MXSSize.Sh - MXSSize.Hh, width: MXSSize.Hw, height: MXSSize.Hh)
        view.addSubview(playerView)
        playerView.controller = self
        self.heroConcreteView.append(playerView)
        
        graspPokerView.frame = CGRect.init(x: 10 + MXSSize.Hw + 10, y: MXSSize.Sh - (MXSSize.Ph + 5.0), width: middle_width, height: MXSSize.Ph + 5.0)
        view.addSubview(graspPokerView)
        graspPokerView.controller = self;
        
        skillDivView.backgroundColor = .brown
        skillDivView.frame = CGRect.init(x: MXSSize.Sw - skill_width, y: enterfaceView.frame.minY, width: skill_width, height: enterfaceView.frame.height)
        view.addSubview(skillDivView)
        /*--------------------------------------------*/
        
        view.addSubview(pickHeroView)
        pickHeroView.belong = self
    }
    
    func readyModelForView() {
        self.numberOfChair = 2
    }
    
    //MARK: - actions
    @objc func didCloseGameBtnClick() {
        MXSPokerCmd.shared.packagePoker()
        MXSJudge.cmd.gameOver()
        self.navigationController?.popViewController(animated: true)
    }
    
    var aimSignDict:[String:CAShapeLayer] = [:]
    
    /*指向动画*/
    func oneAimAnother(from:MXSHero, to:MXSHero) {
        let layer = aimSignDict[from.name+to.name]
        
        let animation = CABasicAnimation(keyPath: "strokeEnd")
        animation.duration = 0.35
        animation.fromValue = 0.0
        animation.toValue = 1.0
//        animation.fillMode = CAMediaTimingFillMode.backwards
        animation.isRemovedOnCompletion = true
        layer?.add(animation, forKey: nil)
        
    }
    //MARK: - Pick hero
    public func pickedHero(_ hero:MXSHero, chairNumb:Int = 0) {
        
        if chairNumb > self.heroConcreteView.count {
            return
        }
        
        let concreteView = self.heroConcreteView[chairNumb-1]
        hero.concreteView = concreteView
        
        let p_self = CGPoint(x: CGRectGetMinX(hero.concreteView!.frame) + CGRectGetWidth(hero.concreteView!.frame)*0.5,
                             y: CGRectGetMinY(hero.concreteView!.frame) + CGRectGetHeight(hero.concreteView!.frame)*0.5)
        for obj in MXSJudge.cmd.subject {
            let p_obj = CGPoint(x: CGRectGetMinX(obj.concreteView!.frame) + CGRectGetWidth(obj.concreteView!.frame)*0.5,
                                 y: CGRectGetMinY(obj.concreteView!.frame) + CGRectGetHeight(obj.concreteView!.frame)*0.5)
            
            let path_to = UIBezierPath.init()
            path_to.move(to: p_self)
            path_to.addLine(to: p_obj)
            let layer_to = CAShapeLayer.init()
            layer_to.path = path_to.cgPath
            layer_to.lineWidth = 4.0
            layer_to.fillColor = UIColor.black.cgColor
            layer_to.strokeColor = UIColor.red.cgColor
//            layer_to.lineCap = .round
            layer_to.strokeEnd = 0.0
            self.view.layer.addSublayer(layer_to)
            aimSignDict[hero.name+obj.name] = layer_to
            
            let path_come = UIBezierPath.init()
            path_come.move(to: p_obj)
            path_come.addLine(to: p_self)
            let layer_come = CAShapeLayer.init()
            layer_come.path = path_come.cgPath
            layer_come.lineWidth = 4.0
            layer_come.fillColor = UIColor.black.cgColor
            layer_come.strokeColor = UIColor.red.cgColor
//            layer_come.lineCap = .round
            layer_come.strokeEnd = 0.0
            self.view.layer.addSublayer(layer_come)
            aimSignDict[obj.name+hero.name] = layer_come
        }
        /**1.逐步拉线，分摊性能
         * 2.先拉线再加入，区分未拉线的点**/
        hero.joingame()
        
    }
    
    //MARK: - Skill
    public func layoutSkillViews(skilles:[MXSSkill]) {
        
        let btn_height:CGFloat = 40.0
        var height_sum:CGFloat = 5.0
        for skill in skilles {
            if skill.power == .blank || skill.power == .unKnown || skill.power == .lock { continue }
            let btn = MXSSkillBtn.init(skill:skill)
            btn.frame = CGRect(x: 5, y: height_sum, width: skillDivView.frame.width-10.0, height: btn_height)
            skillDivView.addSubview(btn)
            height_sum += btn_height+3
            btn.addTarget(self, action: #selector(didSkillBtnClick(btn:)), for: .touchUpInside)
        }
        skillDivView.contentSize = CGSize.init(width: 0, height: height_sum)
    }
    
    @objc func didSkillBtnClick(btn:MXSSkillBtn) {
        
    }
    
    //MARK: - leadingView
    public func offensiveCertain() {
        leadingView.hide()
        
        player.discardPoker(reBlock: { target, pokerWay, pokeres in
            for hero in target {
                oneAimAnother(from: MXSJudge.cmd.currentActiver, to: hero)
            }
            
            if pokerWay == .passed {
                graspPokerView.losePokerView(pokeres, complete: nil)
                self.passedView.depositPoker(pokeres, fromHero: player) {
                    self.waitingForReply()
                }
            }
            else if pokerWay == .awayfrom {//= active give + responder gain
                graspPokerView.losePokerView(pokeres, complete: nil)
                self.pokerHandover(pokers: pokeres, from: player, to: target) {
                    self.waitingForReply()
                }
            }
        })
    }
    public func waitingForReply() { //sub object
        
    }
    
    public func offensiveCancel() {
        for poker in player.picked { poker.concreteView?.isUp = false }
        player.picked.removeAll()
        player.holdAction?.aimClear()
        
    }
    func offensiveCancelSubject() { //sub object
        
    }
        
    public func offensiveEndRound() {
        leadingView.hide()
        
        passedView.fadeout()
        offensiveEndRoundImp()
    }
    func offensiveEndRoundImp() { //sub object
        
    }
    
    public func defensiveCertain() {
        leadingView.hide()
        defensiveCertainImp()
    }
    func defensiveCertainImp() { //sub object
        
    }
        
    public func defensiveCancel() {
        leadingView.hide()
        defensiveCancelImp()
    }
    func defensiveCancelImp() { //sub object
        
    }
        
    override func playerCollectPoker(_ poker: MXSPoker) {
        player.getPokers([poker])
        player.holdHisPokersView([poker]) {
            
        }
        poker.state = .handOn
//        newAndGraspMoreViews([poker])
    }
    
    
    //MARK: - poker
    @objc public func someonePokerTaped(_ pokerView: MXSPokerView) {
        //no action
        if player.holdAction == nil {
            MXSLog("player haven't action")
            return
        }
        
        if let index = player.ownPokers.firstIndex(where: {$0 === pokerView.belong}) {
            MXSLog("controller action pok at " + "\(index)")
        }
        
        pokerView.isUp = !pokerView.isUp
        let poker = pokerView.belong!
        if pokerView.isUp {
            player.pickPoker(poker)
        } else {
            player.freePoker(poker)
        }
        
        checkCanCertainAction()
    }
    
    //MARK: - hero
    public override func someoneHeroTaped(_ heroView: MXSHeroView) {
        MXSLog("controller action hero")
        //no action
        if player.holdAction == nil {
            MXSLog("player haven't action")
            return
        }
        //TODO: - tap oneself -> return
        
        //aoe禁止选择 someone
        if player.holdAction?.aimType == .aoe {
            return
        }
        
        let hero = heroView.belong!
        if heroView.signStatus == .selected {
            player.holdAction?.aimRemove(hero)
        }
        else {
            player.holdAction?.aimAppend(hero)
        }
        
        checkCanCertainAction()
    }
    
    //MARK: - check every one step action
    func checkCanCertainAction() {
        if player.signStatus == .focus {
            if MXSJudge.cmd.canDefence() {
                leadingView.state = .defenseReadyOn
            }
            else {
                leadingView.state = .defenseUnPick
            }
        }
        else {
            if MXSJudge.cmd.playerCanAttack() {
                leadingView.state = .attackReadyOn
            }
            else {
                if player.picked.count > 0 {
                    leadingView.state = .attackPicked
                }
                else { leadingView.state = .attackUnPick }
            }
        }
        
    }
    
    
    public func someHeroHPZero(_ hero:MXSHero) {
        MXSLog(hero.name, "Hero defalt")
        
        let alert = UIAlertController.init(title: "GameOver", message: hero.name+" defalt", preferredStyle: .alert)
        alert.addAction(UIAlertAction.init(title: "ok", style: .cancel, handler: { (act) in
            self.didCloseGameBtnClick()
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    // MARK: - animate
    func pokerHandover(pokers:[MXSPoker], from: MXSHero, to: [MXSHero], completion: @escaping ()->Void) {
        
        guard let poker = pokers.first else {
            completion()
            return }
        
        var tmpView = poker.concreteView
        if tmpView == nil {
            tmpView = MXSPokerView.init(control: self)
            poker.concreteView = tmpView
        }
        //反面
        tmpView?.reverse = true
        
        //tmpView.frame = CGRect(x: fromFrame.minX + (MXSSize.Hw - MXSSize.Pw) * 0.5, y: fromFrame.minY + (MXSSize.Hh - MXSSize.Ph) * 0.5, width: MXSSize.Pw, height: MXSSize.Ph)
        tmpView!.center = from.concreteView!.center
        
        for to_hero in to {
            if from.isPlayer || to_hero.isPlayer {
                tmpView?.reverse = false
            }
            view.addSubview(tmpView!)
            UIView.animate(withDuration: 1.0) {
                tmpView!.center = to_hero.concreteView!.center
            } completion: { success in
                tmpView!.removeFromSuperview()
                completion()
            }
        }
    }
    
    
    //MARK: - application
    override var prefersStatusBarHidden: Bool {
        return true
    }

}
