--[[ 
Shz主界面 
]]

local UIBase = require_ex("ui.base.UIBase")
local Solution = require_ex("games.shz.utils.Solution")
local Player = require_ex("games.shz.view.base.Player")
local Line = require_ex("games.shz.view.base.Line")
local Lapa = require_ex("games.shz.view.base.Lapa")
local M = class("ShzUI", UIBase)

--local COL            = 3 --行
local ROL            = 5 -- 列
--local CARD_MOUNT     = 15  --15张
--local COL_SPACEING   = 15  --行间距
--local ROL_SPACEING   = 15  --列间距

local MAX_COUNT = 3

local _TAG = "LUCK_LINE"


function M:ctor()
    self.funcKey = "Shz"
    self.hideHall = true
    UIBase.ctor(self)
    self._scrollNumer = 1 
	self._isLinePlay = false  	--中奖的线循环跳动
	self.winLineList = {}       --中奖的数据
	
	self._player = {}     --集合
    self._line   = {}     --线集合
    self._iLineTemp   = 1		--控制线播放
	self._lineTime    = 0 
    self._isPlayTurn = false       --是否转动
    self._lapaList = {}             --拉霸机组
    self._scrollNumer = 0           --计数
    self._runLapaCount = 0          --在运行的拉霸机个数
    self._lapaDelay = 0
    
    self:init()
end


function M:registerListenEvent()
    self:listenCustomEvent(GEvent(_TAG, "START_SCROLL"), handler(self, self.onStartScroll))
    self:listenCustomEvent(GEvent(_TAG, "KickOut_line"), handler(self,self.onKickOut))
    self:listenCustomEvent(GEvent("GAME_MONEY_MODIFY_EVENT"), handler(self, self.onGoldChanged))
    self:listenCustomEvent(GEvent(_TAG, "TURN_FAILURE"), handler(self,self.onTurnFailuer))
    self:listenCustomEvent(GEvent("ON_SERVER_GLOBAL_RELOAD"),handler(self,self.reloadGame))
    self:listenCustomEvent(GEvent("SHZ_LAPA_END_EVENT"),handler(self,self.onLapaEndEvent))
    self:listenCustomEvent(GEvent("ON_SERVER_GLOBAL_TIPS"),handler(self,self.onGlobalTips))
    self:listenCustomEvent(GEvent(_TAG, "DEBUG_INFO"),handler(self,self.onDebugInfo))
    self:listenCustomEvent(GEvent("ON_VIP_CHANGE"), handlerSafe(self,self.updateVip))
end

function M:init()
    self._BindWidget = {
        ["panel_center/panel_col_1"] = {key = "panel_col_1"},
        ["panel_center/panel_col_2"] = {key = "panel_col_2"},
        ["panel_center/panel_col_3"] = {key = "panel_col_3"},
        ["panel_center/panel_col_4"] = {key = "panel_col_4"},
        ["panel_center/panel_col_5"] = {key = "panel_col_5"},
        ["panel_center/panel_col_1/panel_node_1"] = {key = "player1"},
        ["panel_center/panel_col_2/panel_node_2"] = {key = "player2"},
        ["panel_center/panel_col_3/panel_node_3"] = {key = "player3"},
        ["panel_center/panel_col_4/panel_node_4"] = {key = "player4"},
        ["panel_center/panel_col_5/panel_node_5"] = {key = "player5"},
        ["panel_center/panel_col_1/panel_node_6"] = {key = "player6"},
        ["panel_center/panel_col_2/panel_node_7"] = {key = "player7"},
        ["panel_center/panel_col_3/panel_node_8"] = {key = "player8"},
        ["panel_center/panel_col_4/panel_node_9"] = {key = "player9"},
        ["panel_center/panel_col_5/panel_node_10"] = {key = "player10"},
        ["panel_center/panel_col_1/panel_node_11"] = {key = "player11"},
        ["panel_center/panel_col_2/panel_node_12"] = {key = "player12"},
        ["panel_center/panel_col_3/panel_node_13"] = {key = "player13"},
        ["panel_center/panel_col_4/panel_node_14"] = {key = "player14"},
        ["panel_center/panel_col_5/panel_node_15"] = {key = "player15"},
        ["panel_center/node_line"] = {key = "node_line"},

        ["panel_center/panel_mask"] = {key = "panel_mask"},

        ["panel_center/img_line_1"] = {key = "img_line_1"},
        ["panel_center/img_line_2"] = {key = "img_line_2"},
        ["panel_center/img_line_3"] = {key = "img_line_3"},
        ["panel_center/img_line_4"] = {key = "img_line_4"},
        ["panel_center/img_line_5"] = {key = "img_line_5"},
        ["panel_center/img_line_6"] = {key = "img_line_6"},
        ["panel_center/img_line_7"] = {key = "img_line_7"},
        ["panel_center/img_line_8"] = {key = "img_line_8"},
        ["panel_center/img_line_9"] = {key = "img_line_9"},

        ["panel_center/list_1"] = {key = "list_1"},
        ["panel_center/list_2"] = {key = "list_2"},
        ["panel_center/list_3"] = {key = "list_3"},
        ["panel_center/list_4"] = {key = "list_4"},
        ["panel_center/list_5"] = {key = "list_5"},

        ["panel_center/temp_item"] = {key = "temp_item", hide = true},
    }

    self:initViews()
end

function M:initViews()
    local uiNode = createCsbNode("subgame/shz/ui/shz_main.csb")
    self:addChild(uiNode, 1)
    self._rootNode = uiNode
    self:adapterScreen()

    bindWidgetList(uiNode, self._BindWidget, self._widgets)

    --背景
    -- local lobbyBg = Game:doPluginAPI("create", "lobbyBg")
    -- uiNode:addChild(lobbyBg, -99)
	self.lineRuleList = Game:doPluginAPI("get", "getLineRule")  --每条线规则
	--子ui
	self.menuUI     = require_ex("games.shz.view.ShzMenuUI").new(self, self._rootNode)
    self._profitUI  = require_ex("games.shz.view.profit.ProfitUi").new(self, self._rootNode, self.menuUI)

    for i=1, SHZ_MAX_ITEM do
        local ctrl = self._widgets["player" .. i]
        self._player[i] = Player:new(self, ctrl)
        self._player[i]:setId(i)
        ctrl:setVisible(false)
    end
    
    for i=1, Shz_cfg.ALL do
        local ctrl= self._widgets["img_line_".. i] 
        self._line[i] = Line:new(self, ctrl)
        self._line[i]:hide()
    end
    
    Game:doPluginAPI("set", "speed", 1)
    self.menuUI:setFirstStartMask(false)
    self:onDebugInfo()
    self:createLapaList()
end

function M:createLapaList()
    local list
    local temp_item = self._widgets.temp_item
    local item
    for i=1,ROL do
        list = self._widgets["list_"..i]
        list:setVisible(true)
        for _ =1,5 do
            item = temp_item:clone()
            list:pushBackCustomItem(item)
        end
        local lapa = Lapa:new(list,i)
        table.insert(self._lapaList,lapa)
    end
end

--重置状态
function M:resetPlayer()
    self._scrollNumer = 1
    self._lineTime = 0
	self._isLinePlay = false
    if self.menuUI then
        self.menuUI:setLightHide()  
    end
    self:stopAllActions()
    self._profitUI:stopAllActions()
    for _,v in ipairs(self._player) do
        v:itemDefaultType()
    end
    
    for _,v in ipairs(self._line) do
        v:hide()
    end
end


function M:onEnter()
    if GARBAGE_DISABLE then
        collectgarbage("stop")
    end
    UIBase.onEnter(self)
	Game:unlockTouch()
	
	if Game.hallUI then
        Game.hallUI:toBack()
    end
    Audio.playSoundConfig(self)
	
	self:onEnterGame()
end

function M:onEnterGame()
	Game:onFore()
	self:scheduleUpdate()
end

--[[
场景生命线
]]
function M:updateFunc(dt)
	if not self.menuUI then return end
	--[[播放]]
	if self._isPlayTurn then
        self.menuUI:playLight(dt)
		self:startPlay()
	end
	--[[中奖线循环跳动]]
	if not self._isPlayTurn and self._isLinePlay and not self:isAllWin() then --not bPlaying and 
        self:playLine(dt)
	end
end

--==========================================播放效果===============================
--[[
播放中
]]
function M:startPlay()
    if self._runLapaCount == ROL then return end
    local speed = Game:doPluginAPI("get","speed")
    self._scrollNumer = self._scrollNumer + speed
    if self._scrollNumer >= MAX_COUNT then
        local lineData = Game:doPluginAPI("get", "getLineData")
        self._runLapaCount = self._runLapaCount + 1
        self:switchVisible(self._runLapaCount)
        self._lapaList[self._runLapaCount]:run(lineData,self._lapaDelay)
        self._lapaDelay = self._lapaDelay + 0.4
        self._scrollNumer = 0
    end
end

--处理显示效果
function M:switchVisible(idx)
    self._widgets["list_"..idx]:setVisible(true)
    for _ =1,3 do
        self._widgets["player"..idx]:setVisible(false)
        idx = idx + ROL
    end
end

function M:onLapaEndEvent(event)
    local param = event.data
    self:onEndScrollIng(param)
end

function M:onEndScrollIng(param)
    local idx = param.idx
    local list = self._widgets["list_"..idx]
    list:setVisible(false)
    local itemData = Game:doPluginAPI("get", "getLineData")
    local num = idx
    for _ =1,3 do
        self._player[num]:setScrollStatus(false) --设置不可滚动状态
        self._player[num]:setSprite(itemData[num] or 1, 1)          --设置最终图片
        self._widgets["player"..num]:setVisible(true)
        num = num + ROL
    end
    if idx >= ROL then                  --最后一列滚动完毕
        self.menuUI:setStartType()
        self:changeStopRunType()
        self.menuUI:setFirstStartMask(false)
        self._runLapaCount = 0
        self._lapaDelay = 0
        Game.ShzDB:clearRewardIdx()
    end   
end


--======================线展示===========================
function M:showWinLine()
    if not self:isHasWin() then  --为中奖   
        self:cycleRotal()
        return
    end
    self.timerInv = 1    --时间间隔
    self.invTemp = 1     --当前步骤
	self.menuUI:setLightHide()
    self:rotateEnd()
    self:showAllWinLine()
end

--[[
展示所有中奖的线和动画
]]
function M:showAllWinLine()
    for _,v in ipairs(self.winLineList) do
        self:playLineEff(v.dir, v.lineNum, v.count)
        if not self:isAllWin() then
            self._line[v.lineNum]:show()
        end
    end
    if self:isAllWin() then 
        return
    end
    self:performWithDelay(function() 
        self._isLinePlay = true
        self._iLineTemp = 10
        for _,v in ipairs(self._line) do
            v:hide()
        end
        for k,v in ipairs(self._player) do
            v:setAnim(k, true)
            v:setDark(false)
        end
	end, 1.5)
    
end

--[[
线动画
]]
function M:playLineEff(dir, lineNum, count)
    local lines = self.lineRuleList[lineNum]
    local iCount = 1
    for i=1, #lines do
        if dir == 1 then
            if i >= iCount and i<= count then
                local card = lines[i]
                self._player[card]:setAnim(lineNum)
                self._player[card]:setDark(false)
            end
        else
            iCount = 5-count
            if i > iCount then
                local card = lines[i]
                self._player[card]:setAnim(lineNum)
                self._player[card]:setDark(false)
            end
        end
    end
    if self:isAllWin() then return end
	self.menuUI:setWinLight(lineNum)
end

--[[
转动结束
是否是自动循环
]]
function M:rotateEnd()
    self._profitUI:playFireWorks(true, Shz_EffType.fireworks, handler(self, self.cycleRotal), false)     --播放烟花
end

--[[
循环抽奖
]]
function M:cycleRotal()
    self.menuUI:rotateEnd()
end

--[[
手动停止转动
]]
function M:stopPlay()
    for _,v in ipairs(self._lapaList) do
        v:stop()
    end
end

--[[
转动结束状态变更
]]
function M:changeStopRunType()
    self:showWinLine()
    self._scrollNumer = 1
    self._isPlayTurn = false
end
--=======================================================
function M:clear()
    local len = #self._player
    for i=len,1,-1 do
        if self._player[i] then
            self._player[i]:clear()
            table.remove(self._player,i)
        end
    end
end


---------------------------------------------------------------
-- 交互及回调
function M:onClose()
    self:destroy()
end

function M:onHelp()
    Game:showExplain(FuncListKeyConfig[self.funcKey].helpId)
end

--[[
开始转动
]]
function M:startHandler()
    self._isPlayTurn = true
    self:resetPlayer()
    --解析每条格子数据
	Solution:resolveLine()
    self.winLineList = Solution:checkLine()  --提前计算好中奖线
end

--======================================线跳动===================================
function M:playLine()
	if self._iLineTemp % 25 ==0 then
		self._lineTime = self._lineTime + 1
		if self._lineTime > #self.winLineList then
			self._lineTime = 1
		end
		self:showLinePlay()
	end	
	self._iLineTemp = self._iLineTemp + 0.5
end
function M:showLinePlay()
	local winList = self.winLineList
	local winNum = winList[self._lineTime].lineNum
	self.line = self._line[winNum]
    for k,v in ipairs(self._player) do
        v:setAnim(k, true)
        v:setDark(true)
    end
   self:playLineEff(winList[self._lineTime].dir, winList[self._lineTime].lineNum, winList[self._lineTime].count)
	if self.line then
        self.line:show()
        self.line:runAnim()
	end
	
end

--[[
全盘奖
]]
function M:isAllWin()
    return #self.winLineList == 9
end
--[[
是否有中奖线
]]
function M:isHasWin()
    return #self.winLineList > 0
end

--=======================================监听====================================
function M:onStartScroll()
    for _,v in ipairs(self._player) do
        v:setDark(false)
    end
    self.menuUI:onStartScroll()
end

function M:onGoldChanged(event)
    self.menuUI:refreshPlayerInfo(event)
end

function M:updateVip()
    self.menuUI:refreshPlayerInfo()
end

function M:onTurnFailuer()
    self.menuUI:onTurnFailure()
end

--=====================================退出游戏==================================
function M:onExit()
	Game.connectHandler:setHeartBeatInterval(HEART_BEAT_DEFAULT)
    Game.ShzCom:onExit()
    Game.ShzDB:init()
    UIBase.onExit(self) 
end

function M:onClose()
	self.menuUI:onClose()
end

function M:destroy()
	if Game.hallUI then
		Game.hallUI:toFront()
	end
	self:unscheduleUpdate()
	UIBase.destroy(self)
end

function M:onKickOut(msg)
	self:clear()
	self:destroy()
	Game.ShzCom:onExit()
    Game.ShzDB:onExit()
	Game:enterScene(ENUM.SCENCE.PLATFORM)
    if msg and msg.data then
        Game:tipError(msg.data)
    end
end

--服务端重启或热更处理
function M:reloadGame()
    self:cycleRotal()
end

function M:onGlobalTips(event)
    local tip_code = event.data
    Game.ShzDB:setServerTipCode(tip_code)
end

function M:onDebugInfo()
    local info = Game.ShzDB:getDebugInfo()
    if info then
        if self.__layout == nil then
            local layout = ccui.Layout:create()
            layout:setContentSize(cc.size(display.width,display.height))

            self._rootNode:addChild(layout,1000)
            local label = ccui.Text:create(tostring(info),"Arial",24)
            layout:addChild(label)
            label:setTextColor(cc.c3b(0,255,100))
            label:setAnchorPoint(cc.p(0.5,0.5))
            label:setPosition(cc.p(display.width/2-400,display.height/2-50))
            label:setName("label")
            layout:setPosition(cc.p(0,0))
            self.__layout = layout
        else
            self.__layout:getChildByName("label"):setString(tostring(info))
        end
    end
end

return M
