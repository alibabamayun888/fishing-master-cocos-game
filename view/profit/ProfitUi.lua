--[[
中奖结算
]]

local UIBase = require_ex("ui.base.UIBase")
local Actor = require_ex("ui.base.Actor")

local SpineFloor = {res = "subgame/shz/spine/hyll/by_hyll_2", ani=1, isLoop=false, release = true}
local SpineStart = {res = "subgame/shz/spine/hyll/by_hyll_4", ani=1, isLoop=false, release = true }
local SpineOver =  {res=  "subgame/shz/spine/hyll/by_hyll_5", ani=1, isLoop=false, release = true}

local M = class("ShzProfit", UIBase)
function M:ctor(mainUI, parent, menuUI) 
    self.ignoreTop = true
    self.mainUI = mainUI
    self._menuUI = menuUI
    UIBase.ctor(self)
    self._menuCenter = self._menuUI:getWidget("panel_center1")
    self:init()
    parent:addChild(self, ENUM.UI_Z.DIALOG)
end

function M:init()
    self._BindWidget = {
        ["panel_mask"] = {},
        ["fnt_num"]    = {},
        ["panel_spine"]= {},
        ["panel_spine_1"] = {},
    }
    
    self:initView()
end

function M:initView()
	local uiNode = createCsbNode("subgame/shz/ui/shz_temp.csb")
    self:addChild(uiNode, 1)
    self._rootNode = uiNode

    bindWidgetList(uiNode, self._BindWidget, self._widgets)
    
    self:instance()
end

function M:instance()
    self._widgets.panel_mask:setVisible(false)
    self._widgets.fnt_num:setVisible(false)
    self._widgets.panel_spine:setVisible(false)
    self._widgets.panel_spine_1:setVisible(false)
    if not Assist.isEmpty(self._widgets.__EFFSTART__) then
        self._widgets.__EFFSTART__:removeFromParent(true)
    end
    self._widgets.__EFFSTART__ = nil
    if not Assist.isEmpty(self._widgets.__PROFIT_ANI__) then
        self._widgets.__PROFIT_ANI__:removeFromParent(true)
    end
    self._widgets.__PROFIT_ANI__ = nil
     if not Assist.isEmpty(self._widgets.__EFFFLOOR__) then
        self._widgets.__EFFFLOOR__:removeFromParent(true)
    end
    self._widgets.__EFFFLOOR__ = nil
end

--===================================动画========================================
--[[
播放烟花
]]
function M:playFireWorks(isShow, temp, callback)
    self._widgets.panel_spine:setVisible(true)
    if not Game.ShzDB:getBigBet() then    
        Audio.playSoundConfig(self, "zjyx")
    end
    if Game.ShzDB:getBigBet() then  --只有大奖才播放烟花动画
        if Assist.isEmpty(self._widgets.__EFFFLOOR__) then
            self._widgets.__EFFFLOOR__ = Actor:new(SpineFloor.res, SpineFloor)
            self._widgets.panel_spine:addChild(self._widgets.__EFFFLOOR__)
        end
    end

    if temp == Shz_EffType.fireworks then
        -- self:performWithDelay(function()
            self:instance()
            if not Game.ShzDB:getBigBet() then
				if not Game.ShzDB:getBigBet() then
                    self._menuUI:refreshCoin()
                end
                self:performWithDelay(function()
                    if callback then  --and Game.ShzDB:getAutoRun()
                        callback()
                    end
                end,1.5)
            else
                self:settlementProfit(true, callback)  --结算 
                self._widgets.panel_mask:setVisible(true)
            end
        -- end, 1.5)  
    end
end

--[[
结算动画
]]
function M:settlementProfit(isShow, callback)
    Audio.playSoundConfig(self, "bigwinstart")
    self._menuCenter:setVisible(false)
    self._widgets.panel_spine:setVisible(true)
    self._widgets.panel_spine_1:setVisible(true)  
    --[[飘字动画]]
    self._widgets.__EFFSTART__  = Actor:new(SpineStart.res, SpineStart)
    self._widgets.panel_spine:addChild(self._widgets.__EFFSTART__)
    --[[飘字闪光动画]]
    self._widgets.__PROFIT_ANI__ = Actor:new(SpineOver.res, SpineOver)
    self._widgets.panel_spine_1:addChild(self._widgets.__PROFIT_ANI__)
    
    self._widgets.fnt_num:setVisible(false)
    local function over()
        local seq = {   
        cc.DelayTime:create(0.5),
        cc.CallFunc:create(function()
            self._widgets.fnt_num:setVisible(true)
            self._widgets.fnt_num:rollString(Game.ShzDB:getWinCount(), 1, 0)
        end),
        cc.DelayTime:create(2.5),
        cc.CallFunc:create(function()  
			if Game.ShzDB:getBigBet() then
                self._menuUI:refreshCoin()
            end
            if callback then  -- and Game.ShzDB:getAutoRun() 
                callback()
            end
            self._menuCenter:setVisible(true)
            -- Audio.playSoundConfig(self, "bigwinend")
            self:instance()
        end)
        }
        self._widgets.fnt_num:runAction(transition.sequence(seq))
    end
    
    self:performWithDelay(function() 
        over(callback)
    end, 3.2)
end

function M:stopAllAction()
    self:stopAllActions()
end

return M