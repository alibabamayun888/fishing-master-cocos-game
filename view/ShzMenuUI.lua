--[[
连线游戏界面菜单操作界面
]]

local UIBase = require_ex("ui.base.UIBase")
local Actor = require_ex("ui.base.Actor")

local M = class("ShzMenuUI", UIBase)
local SpineStart = {res="subgame/shz/spine/hyll/by_hyll_3", ani="2", isLoop = true}
local SpineStartEnd = {res="subgame/shz/spine/hyll/by_hyll_3", ani="1", isLoop = false}
local SpineAuto = {res = "subgame/shz/spine/hyll/by_hyll_6", ani="1", isLoop = true}
local MAX_LINE = 9


function M:ctor(mainUI, parent)
    self.ignoreTop = true
    self.mainUI = mainUI
    UIBase.ctor(self)

	self.isAuto    = false  	--是否自动状态
	self._isRoundOver = true  	--一局是否结束
	
	self._lightTemp   = 1    	--灯泡播放步奏
	self._lightTime   = 0       
	    
    self._bet         = 10* MAX_LINE      --默认倍率
    self:init()
	parent:addChild(self, ENUM.UI_Z.DIALOG)
end

function M:init()
	self._BindWidget = {
		-- ["panel_center/panel_buttom"] = {},
		["panel_buttom/btn_start"] = {key = "btn_start", handle=handler(self, self.onStartClick)},
		["panel_buttom/btn_start/img_stop"] = {key = "img_stop"},
		["panel_buttom/btn_start/img_run"] = {key = "img_run"},
		["panel_buttom/img_eff_run"] = {key = "img_eff_run"},
		["panel_buttom/btn_auto"] = {key = "btn_auto", tag=1, handle=handler(self, self.onAutoClick)},
		["panel_buttom/btn_auto_canecl"] = {key = "btn_auto_canecl", tag=2, handle=handler(self, self.onAutoClick)},
        ["panel_buttom/auto_spine"] = {key = "auto_spine"},
		["panel_buttom/btn_bet"] = {key = "btn_bet", handle = handler(self, self.onBetClick)},
		["panel_buttom/btn_bet/txt_bet_num"] = {key = "txt_bet_num"},
        ["panel_center1"] = {},
		["panel_center1/fnt_win_num"] = {key = "fnt_win_num"},
		["panel_player_info/img_head"] = {key = "img_head"},
		["panel_player_info/txt_id"] = {key = "txt_id"},
		["panel_player_info/txt_gold"] = {key = "txt_gold"},
        ["panel_player_info/fnt_vip"] = {key = "fnt_vip"},
		["panel_player_info/btn_add"] = {key = "btn_add", handle=handler(self, self.onBuyClick)},
        ["panel_player_info/fnt_coin"] = {key = "fnt_coin"},
		["panel_buttom/panel_lv"] = {key = "panel_lv"},
		["panel_buttom/panel_lv/lv_bet"] = {key = "lv_bet"},
		["cb_node"] = {},
		
		["panel_top"] = {key = "panel_top"},
		["panel_top/btn_back"] = {key = "btn_back", handle = handler(self, self.onClose)},
		["panel_top/btn_buy"] = {key = "btn_buy", handle = handler(self, self.onBuyClick)},
		["panel_top/btn_help"] = {key = "btn_help", handle = handler(self, self.onHelpClick)},
		["panel_top/btn_set"] = {key = "btn_set", handle = handler(self, self.onSetClick)},
        ["panel_top/btn_record"] = {key = "btn_record",handle = handler(self, self.onRecordClick)},
		
		["panel_center/panel_left"] = {key = "panel_left"},
		["panel_center/panel_left/img_1"] = {key = "img_left_1"},
		["panel_center/panel_left/img_2"] = {key = "img_left_2"},
		["panel_center/panel_left/img_3"] = {key = "img_left_3"},
		["panel_center/panel_left/img_4"] = {key = "img_left_4"},
		["panel_center/panel_left/img_5"] = {key = "img_left_5"},
		["panel_center/panel_left/img_6"] = {key = "img_left_6"},
		["panel_center/panel_left/img_7"] = {key = "img_left_7"},
		["panel_center/panel_left/img_8"] = {key = "img_left_8"},
		["panel_center/panel_left/img_9"] = {key = "img_left_9"},
		
		["panel_center/panel_right"] = {key = "panel_right"},
		["panel_center/panel_right/img_1"] = {key = "img_right_1"},
		["panel_center/panel_right/img_2"] = {key = "img_right_2"},
		["panel_center/panel_right/img_3"] = {key = "img_right_3"},
		["panel_center/panel_right/img_4"] = {key = "img_right_4"},
		["panel_center/panel_right/img_5"] = {key = "img_right_5"},
		["panel_center/panel_right/img_6"] = {key = "img_right_6"},
		["panel_center/panel_right/img_7"] = {key = "img_right_7"},
		["panel_center/panel_right/img_8"] = {key = "img_right_8"},
		["panel_center/panel_right/img_9"] = {key = "img_right_9"},
		
        ["panel_masks"] = {handle = handler(self, self.onCloseBet)},
        ["panel_masks_1"] = {},
        ["panel_center/panel_spine"] = {key = "panel_spine"}
	}
	
	self:initView()
end

function M:initView()
	local uiNode = createCsbNode("subgame/shz/ui/shz_ui.csb")
    self:addChild(uiNode, 1)
    self._rootNode = uiNode
    self:adapterScreen()
    bindWidgetList(uiNode, self._BindWidget, self._widgets)
	self._widgets.panel_left:setVisible(true)
	self._widgets.panel_right:setVisible(true)
	
    if Assist.isEmpty(self._widgets.__START_EFF__) then
        self._widgets.__START_EFF__ = Actor:new(SpineStart.res, SpineStart)
        self._widgets.img_eff_run:addChild(self._widgets.__START_EFF__)
    end

    if Assist.isEmpty(self._widgets.__AUTO_EFF__) then
        self._widgets.__AUTO_EFF__ = Actor:new(SpineAuto.res, SpineAuto)
        self._widgets.auto_spine:addChild(self._widgets.__AUTO_EFF__)
    end

    self._widgets.btn_buy:setVisible(Game:funcIsOpen("shop"))
    self._widgets.btn_add:setVisible(Game:funcIsOpen("shop"))
    if not self._widgets.btn_buy:isVisible() then
        self._widgets.btn_record:setPosition(self._widgets.btn_buy:getPositionX(), self._widgets.btn_buy:getPositionY())
    end
	self:setStartType()
	self:setAutoType()
    
    
	self._widgets.panel_lv:setVisible(false)
    self:changeBetOtherOpert(false)
	--[[设置灯泡状态]]
	self._lightLeftList = {"img_left_4", "img_left_2", "img_left_6", "img_left_8", "img_left_1", "img_left_9", "img_left_7", "img_left_3", "img_left_5"}
	self._lightRightList = {"img_right_4", "img_right_2", "img_right_6", "img_right_8", "img_right_1", "img_right_9", "img_right_7", "img_right_3", "img_right_5"}
	self:setLightHide()  
	--[[设置线状态]]
	-- self:setLineStatus()
	
	--Game:doEffectAPI(EffType.blink, self._widgets.img_eff_run, 0,250, 1)
    
    self:refreshPlayerInfo()
    self:onSelectItem(Shz_BetData[1])
    -- self:onTab(1, true)
end

--[[
灯炮置灰
]]
function M:setLightHide()
	for i=1, #self._lightLeftList do
		local img_idex = self._lightLeftList[i]
		self._widgets[img_idex]:setVisible(false)
	end
	for i=1, #self._lightRightList do
		local img_idex = self._lightRightList[i]
		self._widgets[img_idex]:setVisible(false)
	end
end

--[[
显示中奖的灯泡
@param num  number  播放步奏
]]
function M:setWinLight(num)
	local curNum = num or self._lightTemp
	if not num then
		local img_idx = self._lightLeftList[num or self._lightTemp ]
		self._widgets[img_idx]:setVisible(true)
		img_idx = self._lightRightList[num or self._lightTemp]
		self._widgets[img_idx]:setVisible(true)
	else
		self._widgets["img_left_" .. curNum]:setVisible(true)
		self._widgets["img_right_" .. curNum]:setVisible(true)
	end
    
end
--[[
播放灯炮
@param dt number 时间
]]
function M:playLight()
	if self._lightTime  % 3 == 0 then 
		if self._lightTemp > 9 then
			self._lightTemp  = 1
		end
		self:setLightHide()
		self:setWinLight()
		self._lightTemp = self._lightTemp + 1
	end
	
	self._lightTime = self._lightTime + 1
end
--[[
服务端通知回调
]]
function M:onStartScroll()
    -- self._widgets.fnt_win_num:setString("0")
    self._isRoundOver = false
    Game.ShzDB:setAutoRun(self.isAuto)
    self.mainUI:startHandler()
end

--[[
服务端失败返回
]]
function M:onTurnFailure()
    self._isRoundOver = true
    self:setStartType()
end

--[[
转动
@sender table 对象
]]
function M:onStartClick()
    print("onStartClick~~~~~~~~~~~~~~~~")
    --炮倍选择界面打开禁止其他事件
    if self._widgets.panel_masks:isVisible() then
        self:changeBetOtherOpert(false)
        print("panel_masks isVisible")
        return
    end
	-- 停止转动后，状态调整
	if not self._isRoundOver then
        -- self._isRoundOver = true
        print("self._isRoundOver~~~~~~~~~~~~~~~~~")
        self:setStartType(true)
        self.mainUI:stopPlay()
        return 
	end
    
    self._widgets.__START_EFF__:changeAnimation(SpineStartEnd.ani, true, nil) 
    --[[设置开始按钮状态 or 停止]]
    self._isRoundOver = false
    self:setStartType()
	Audio.playSoundConfig(self, "kaishi")
    --[[判断是继续转动还是请求转动，依据是：按钮显示开始]]
    if not self._widgets.img_run:isVisible() then
        if not self:checkCoinIsFull() then
            Game:tipError(17002008)
            self.isAuto = false
            self._isRoundOver = true
            Game.ShzDB:setAutoRun(self.isAuto)
            self:setAutoType()
            self:rotateEnd()
            return
        end
        Game:doPluginAPI("get", "ShzData", self._bet)
    else
        print("onStartScroll")
        self:onStartScroll()
	end
end

--[[
检测金币是否够玩游戏
]]
function M:checkCoinIsFull()
    local totalBetCoin = tonumber(self._widgets.txt_bet_num:getString())  
    local totalCoin    = Game:doPluginAPI("get", "playerCoin")
    if totalCoin < totalBetCoin then
        return false
    end
    return true
end

--[[
自动转动
@sender table 对象
@tag number 1:自动 0：取消 
]]
function M:onAutoClick(sender)
    --炮倍选择界面打开禁止其他事件
    if self._widgets.panel_masks:isVisible() then
        self:changeBetOtherOpert(false)
        return
    end  

	self.isAuto = not self.isAuto
    Game.ShzDB:setAutoRun(self.isAuto)
	self:setAutoType()
    --自动循环转动
    if sender:getTag() == 1 and self._isRoundOver then
        self:onStartClick(nil)
    end
end

--=========================================炮倍选择============================================
--[[
押倍
]]
function M:onBetClick()
    if Game.ShzDB:getAutoRun() then
        return 
    end

	local isTrue = self._widgets.panel_lv:isVisible()
	-- self._widgets.panel_lv:setVisible(not isTrue)
    self:changeBetOtherOpert(not isTrue)
	if isTrue then return end
	if not self.hasBetList then
		self.hasBetList = true
		self._widgets.lv_bet:removeAllItems()
		
		local cb
        local iTemp = 1
		for i=1, 12  do
			cb = self._widgets.cb_node:clone()
            cb:getChildByName("txt"):setVisible(false)
            cb:getChildByName("txt_force"):setVisible(false)
            cb:getChildByName("Image_3"):setVisible(false)
            if i >=3 and i <= 9 then
                cb:getChildByName("txt"):setString(Shz_BetData[iTemp])
                cb:getChildByName("txt_force"):setString(Shz_BetData[iTemp])
                cb:getChildByName("txt_force"):setVisible(true)
                cb:getChildByName("Image_3"):setVisible(true)
                iTemp = iTemp + 1
            end
             
			self._widgets.lv_bet:pushBackCustomItem(cb)
		end
        
        local _args = {
            callBackPos = handler(self, self.callBackPos),
            callback    = handler(self, self.callBackPos),
            itemNum = 7
        }
        self._betViewList = require_ex("lib.UIListViewEx").new(self._widgets.lv_bet,_args)
        
	end
end
--设置选中坐标
function M:callBackPos(pos)
    self:chageItemSelect(Number.ceil((pos.y-40)/65))
end

function M:chageItemSelect(index)
    index = 7 - Number.abs(index)
    local count = self._widgets.lv_bet:getChildrenCount()
    local item
    for i=1, count do
        if i >=3 and i <= 9 then
            item = self._widgets.lv_bet:getItem(i-1)
            item:getChildByName("txt"):setVisible(false)
            item:getChildByName("txt_force"):setVisible(true)
        end
    end
    item = self._widgets.lv_bet:getItem(2 + index-1)
    if not item then return end
    item:getChildByName("txt"):setVisible(true)
    item:getChildByName("txt_force"):setVisible(false)
   
    self:onSelectItem(tonumber(item:getChildByName("txt"):getString()))
end

function M:onSelectItem(num)
    self._bet = num * MAX_LINE
    self._widgets.txt_bet_num:setString(self._bet)
end


--[[
返回游戏
]]
function M:onClose()
	Audio.playSoundConfig("all", "back")
	local tipKey = "fish_exit_confirm"
	local params = {
        sTip = Config.localize(tipKey),
        sBtnName1 = Config.localize("que_ding"),
        sBtnName2 = Config.localize("qu_xiao"),
        fCallBack1 = function()
            self.mainUI:onKickOut()
        end,
    }
	showComTip(params)
end

--====================================================================
--[[
设置转动状态
停止or转动
@param isHide boolean 区分转动中停止在启动连续的bug
]]
function M:setStartType(isHide)
    if isHide then
        self._widgets.img_stop:setVisible(false)
        self._widgets.img_run:setVisible(true)
        return 
    end
	self._widgets.img_stop:setVisible(self._isRoundOver == false)
	self._widgets.img_run:setVisible(self._isRoundOver == true)
    self:performWithDelay(function()
        self._widgets.__START_EFF__:changeAnimation(SpineStart.ani, true, nil) 
    end, 1)
end
--[[
设置自动状态
]]
function M:setAutoType()
	self._widgets.btn_auto:setVisible(self.isAuto == false)
	self._widgets.btn_auto_canecl:setVisible(self.isAuto == true)
    
    self._widgets.btn_bet:setPressedActionEnabled(self.isAuto == false)
    self:setStartBtnEnabled(self.isAuto == false)

    self._widgets.img_eff_run:setVisible(self.isAuto == false)
    self._widgets.auto_spine:setVisible(self.isAuto == true)
end

function M:setStartBtnEnabled(enabled)
    self._widgets.btn_start:setEnabled(enabled)
    self._widgets.img_run:setGray(not enabled)
    self._widgets.img_stop:setGray(not enabled)
end

--[[
转动结束
]]
function M:rotateEnd()
	self._lightTemp   = 1    	--灯泡播放步奏
	self._lightTime   = 0
	self:setLightHide()
	self._isRoundOver = true  --一局结束
    self:setStartType()
    if not self.mainUI:isHasWin() then
        self._widgets.fnt_win_num:setString("0")
    end
    local tip_code = Game.ShzDB:getServerTipCode()
    if tip_code>0 then
        Game:tipError(tip_code)
        Game.ShzDB:setServerTipCode(0)  --重置
    end
	if Game.ShzDB:getAutoRun() then
        self:performWithDelay(function() 
            self:onStartClick(nil)
        end, 0.5)
	end
end

--[[
游戏结束
]]
function M:isGameOver()
    return self._isRoundOver
end

--[[
炮倍界面禁掉其他操作
]]
function M:changeBetOtherOpert(boolean)
    self._widgets.btn_start:setPressedActionEnabled(not boolean)
    self._widgets.btn_auto:setPressedActionEnabled(not boolean)
    self._widgets.btn_auto_canecl:setPressedActionEnabled(not boolean)
    self._widgets.panel_masks:setVisible(boolean)
    self._widgets.panel_lv:setVisible(boolean)
end

function M:onCloseBet()
    self:onBetClick()
end

--[[
第一次进场景自动播放不能触发其他事件
]]
function M:setFirstStartMask(boolean)
    self._widgets.panel_masks_1:setVisible(boolean)
end

--[[
自动循环中，停止后不能在操作
]]
function M:autoRunNoStart(sender)  --self.isAuto 
    if self.isAuto and self._widgets.img_run:isVisible() and sender  then
        return false
    end
    return true
end


--=========================================事件发生============================================
--[[
更新玩家信息
@param conus number 消耗金币或者增加
]]
function M:refreshPlayerInfo()
    self._widgets.txt_gold:setString(Game:doPluginAPI("get", "playerCoin"))
    self._widgets.txt_id:setString("ID:"..Game:doPluginAPI("get", "playerUid"))
    self._widgets.fnt_vip:setString("vip"..Game:doPluginAPI("get", "playerVIP"))
    self._widgets.fnt_vip:setVisible(Game:funcIsOpen("vip"))
    Game:doPluginAPI("set", "headIcon", self._widgets.img_head)
end

--金币动画
function M:refreshCoin()
    local time = Game.ShzDB:getBigBet() == true and 0 or 0.2
    self._widgets.fnt_win_num:rollString(Game.ShzDB:getWinCount(), time, 0) 
	self._widgets.fnt_coin:stopAllActions()
    local moveY = 20
	local seq = {
        cc.DelayTime:create(0.1),
        cc.CallFunc:create(function()
            self._widgets.fnt_coin:setVisible(true)
            self._widgets.fnt_coin:setString(string.format("+%d", Game.ShzDB:getWinCount())) 
        end),
		cc.Show:create(),
        cc.MoveBy:create(0.2,cc.p(0,moveY)),
		cc.DelayTime:create(1.5),
		cc.Hide:create(),
        cc.CallFunc:create(function()
            self._widgets.fnt_coin:setVisible(false)
            self._widgets.fnt_coin:moveVec2(cc.p(0,-moveY))  
        end)
	}
	self._widgets.fnt_coin:runAction(transition.sequence(seq))
end

--[[
购买
]]
function M:onBuyClick()
	Game:doPluginAPI("enter", "shop") 
end
--[[
规则
]]
function M:onHelpClick()
	Game:doPluginAPI("create", "rule") 
end
--[[
设置
]]
function M:onSetClick()
	Game:doPluginAPI("create", "set")
end
--[[
大奖记录
]]
function M:onRecordClick()
    Game.ShzCom:getRecordData()
end

return M


