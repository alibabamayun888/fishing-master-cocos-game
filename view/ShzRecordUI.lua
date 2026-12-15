--[[
好运连连大奖记录
]]

local UIBase = require_ex("ui.base.UIBase")

local M = class("SetUI", UIBase)

function M:ctor(info)
	self.funcKey = "set"
    self.effDark = true
    self.effRipple = true
    
    UIBase.ctor(self)
    
    self._params = info
	self:init()
end

function M:init()
	self._BindWidget = {
		["panel_touch"] = {key = "panel_center", handle = handler(self, self.onTouchHandler)},
        ["panel_center/lv_rank"] = {key = "lv_rank"},
        ["panel_temp"] = {},
	}
	
	self:initView()
end

function M:initView()
	local uiNode = createCsbNode("subgame/shz/ui/shz_rank.csb")
    self:addChild(uiNode, 1)
    self._rootNode = uiNode

    bindWidgetList(uiNode, self._BindWidget, self._widgets)
    self:instance()
    
end


---------------------------------------点击交互------------------------------------
function M:onTouchHandler()
    self:destroy()
end

function M:instance()
    self._widgets.lv_rank:removeAllItems()  
    if #self._params.data < 1 then return end
    self._widget = {
        ["txt_nick"] = {},
        ["txt_bet"] = {},
        ["txt_win"] = {},
        ["txt_time"] = {},
    }
    local value, item
    for i=1, #self._params.data do
        value = self._params.data[i]
        item = self._widgets.panel_temp:clone()
        self:addItem(item, value)
    end
end
local function setTextMaxLength(label, width)
    if not label then return end
    if not label.__clippedLayer__ then
        local layout = ccui.Layout:create()
        --layout:setContentSize(cc.size(width,label:getFontSize()+2))
        layout:setAnchorPoint(label:getAnchorPoint())
        layout:setPosition(label:getPosition())
        layout:setClippingEnabled(true)
        label:getParent():addChild(layout,label:getLocalZOrder())
        label:removeFromParent(false)
        layout:addChild(label)
        label:setAnchorPoint(cc.p(0,label:getAnchorPoint().y))
        label.__clippedLayer__ = layout
    end
    label.__clippedLayer__:setContentSize(cc.size(width,label:getFontSize()+2))
    label:setPosition(cc.p(0,label.__clippedLayer__:getAnchorPointInPoints().y))
end
function M:addItem(item, value)
    local widget = {}
    bindWidgetList(item, self._widget, widget)
    item:setVisible(true)
    -- execute(setTextMaxLength,txt_name,160)
    widget.txt_nick:setString(String.toFixed(value.nick, 6))
    Assist.checkTTF(widget.txt_nick)
    widget.txt_bet:setString(value.multiple)
    widget.txt_win:setString(value.win)
    widget.txt_time:setString(Timer:formatDateTime(value.tt,"/", false, true))
     self._widgets.lv_rank:pushBackCustomItem(item)
end

return M