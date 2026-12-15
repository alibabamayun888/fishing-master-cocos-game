--[[
    水浒传图标
]]

local M = class("CardItem", ccui.Widget)

local Actor = require_ex("ui.base.Actor")
local SpineItem = { res="subgame/shz/spine/hyll/by_hyll", ani= Shz_EffType.cardEff, isLoop = true}
--local img_path = "res/subgame/shz/tp/"
--local CARD_SIZE      = 150 --格子宽高

local iconList = {
	[1] = "res/subgame/shz/tp/game_hyll_icon_",   --图标
	[0] = "res/subgame/shz/tp/game_hyll_blurry_",   --模糊图标
}

function M:ctor(args, data)
    self.widget = args.item
    self.data = data
    self:init()
end

function M:init()
    self:bindFromWidget()
end

function M:bindFromWidget()
    local clone = self.widget:clone()
    self:addChild(clone)
    clone:setPosition(0,0)
    clone:setContentSize(cc.size(Shz_cfg.CARD_SIZE, Shz_cfg.CARD_SIZE))
    clone:setAnchorPoint(0, 0)
    self._BindWidget = {
        ["img_effect"] 	= {key = "img_effect"},  --, spine = "gameres/general/spine/qiandao/dt_qd_wp"
        ["img_icon"] 	= {key = "img_icon"},
		["img_win_1"] 	= {key = "img_win_1"},
        ["img_win_2"] 	= {key = "img_win_2"},
		["img_blink"]   = {key = "img_blink"},
    }
    
    self._widgets = {}
    
    bindWidgetList(clone, self._BindWidget, self._widgets)
    
    self._widgets.img_effect:setAnchorPoint(0.5, 0.5)
	self._widgets.img_win_1:setVisible(false)
	self._widgets.img_win_2:setVisible(false)
	self._widgets.img_blink:setVisible(false)
end

--[[
    给格子唯一标示
    @param index number 标示
]]
function M:setId( index)
    self.id = index
end

--[[
    获取格子唯一标示
]]
function M:getId()
    return self.id
end

--[[
    设置格子滚动状态
]]
function M:setScrollStatus( b)
    self.scrollStatus = b
end

--[[
    获取格子滚动状态
]]
function M:getScrollStatus()
    return self.scrollStatus
end

--[[
    给格子设置图片
    @params spId  number 1.png
	@params type  number 1:正常图片  0：模糊图片
]]
function M:setSprite(spId, type)
	if type == 1 then
		print("icon===", iconList[type]..spId .. ".png")
	end
    fitIconSize(self._widgets.img_icon, iconList[type]..spId .. ".png" )
end

--[[
    格子音效
]]
function M:setAnim()
    if SpineItem then
        local anim = Actor:new(SpineItem.res,SpineItem)
        self._widgets.img_effect:addChild(anim)
    end
	self._widgets.img_win_1:setVisible(true)
	self._widgets.img_win_2:setVisible(true)

	
	local action = cc.RepeatForever:create(cc.RotateBy:create(1, 360))
	self._widgets.img_blink:runAction(action)
	self._widgets.img_blink.action = action
end
--[[
    clear
]]
function M:clear()
--    stopAllActions()
    self:removeAllChildren()
end
return M