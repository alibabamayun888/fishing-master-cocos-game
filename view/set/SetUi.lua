--[[
好运连连设置
]]

local UIBase = require_ex("ui.base.UIBase")

local M = class("SetUI", UIBase)

function M:ctor()
	self.funcKey = "set"
    self.effDark = true
    self.effRipple = true
    
    UIBase.ctor(self)
	self:init()
end

function M:init()
	self._BindWidget = {
		["panel_touch"] = {key = "panel_center", handle = handler(self, self.onTouchHandler)},
		["cb_music"] = {key = "cb_music",tag=1, handle = handler(self, self.onEffectHandler)},
        ["cb_music_1"] = {key = "cb_music_1",tag=2, handle = handler(self, self.onSoundHandler)},
		["btn_sure"] = {handle = handler(self, self.onSureHandler)}
	}
	
	self:initView()
end

function M:initView()
	local uiNode = createCsbNode("subgame/shz/ui/shz_set.csb")
    self:addChild(uiNode, 1)
    self._rootNode = uiNode

    bindWidgetList(uiNode, self._BindWidget, self._widgets)
    
    local volume = Game.setDB:getVolume() * 100
    local effectvolume = Game.setDB:getEffectsVolume() * 100
    self._widgets.cb_music_1:setSelected(volume==100)
    self._widgets.cb_music:setSelected(effectvolume==100)
end

--[[
	音效控制
]]
function M:onSoundHandler(sender)
    sender = sender.target
    local bSelected = sender:isSelected()
    local volume = bSelected and 100 or 0
    Game.setDB:setVolume(volume / 100)
end

--[[
音乐控制
]]
function M:onEffectHandler(sender)
    sender = sender.target
    local bSelected = sender:isSelected()
    local volume = bSelected and 100 or 0
    Game.setDB:setEffectsVolume(volume / 100)
end

function M:onSureHandler()
    self:destroy()
end

function M:onTouchHandler()
	self:destroy()
end




return M