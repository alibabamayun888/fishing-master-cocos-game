--[[
好运连连规则
]]

local UIBase = require_ex("ui.base.UIBase")
local M = class("RuleUi", UIBase)

local MAX_PAGE = 3

--倍率规则 展示
--local MAX_TYPE_UP   = 1
local MAX_TYPE_DOWN = 8
local ROL = 4


function M:ctor()
	self.funcKey = "rule"
    self.effDark = true
    self.effRipple = true
    
    UIBase.ctor(self)
	self:init()
end

function M:init()
	self._BindWidget = {
		["panel_touch"] = {key = "panel_touch", handle = handler(self, self.onTouchHandler)},
		["panel_center"] = {},
		["panel_center/img_bet_rule"] = {key = "img_bet_rule"},
		["panel_center/img_line_rule"] = {key = "img_line_rule"},
		["panel_center/lv_list"] = {key = "lv_list"},
		["panel_center/btn_left"] = {key = "btn_left"},
		["panel_center/btn_right"] = {key = "btn_right"},
		["panel_1"] = {},
		["panel_1_0"] = {},
		
		["panel_2"] = {key = "panel_2"},
		["panel_2/panel_cen_top"] = {key = "panel_cen_top"},
		["panel_2/panel_cen_buttom"] = {key = "panel_cen_buttom"},
		
		["panel_temp"] = {key = "panel_temp_1"},
		["panel_temp_0"] = {key = "panel_temp_2"},
	}
	
	self:initView()
end

function M:initView()
	local uiNode = createCsbNode("subgame/shz/ui/shz_rule.csb")
    self:addChild(uiNode, 1)
    self._rootNode = uiNode

    bindWidgetList(uiNode, self._BindWidget, self._widgets)
	self:instance()
end

function M:instance()

	self._widgets.lv_list:removeAllItems()
	local panel_1 = self._widgets.panel_1:clone()
	local panel_1_0 = self._widgets.panel_1_0:clone()
	local panel_2 = self._widgets.panel_2:clone()
	self._widgets.lv_list:addPage(panel_1)
	self._widgets.lv_list:addPage(panel_1_0)
	self._widgets.lv_list:addPage(panel_2)
	self._widgets.lv_list:jumpToLeft()
	local _args = {
		leftBtn = self._widgets.btn_left,
		rightBtn = self._widgets.btn_right ,
		turnCallback = handler(self, self.onChangePage),
		pageNum = MAX_PAGE
	}
	self._newListView = require_ex("lib.UIPageViewEx").new(self._widgets.lv_list, _args)
	self:onChangePage(0)
	self:showRule2(panel_2)
end

--==================================倍率规则界面====================================
function M:showRule2(panel_2)
	--local widgetBin = {
	--	["img_icons"] = {},
	--	["img_tips"] = {},
	--}
	--local widgetBinNode = {
	--	["img_icons"] = {},
	--	["img_tips"] = {},
	--}
--	self._up = {}
--	self._line = {}
	local panel_cen_top = panel_2:getChildByName("panel_cen_top")
	local panel_cen_down = panel_2:getChildByName("panel_cen_buttom")
	panel_cen_top:removeAllChildren()
	panel_cen_down:removeAllChildren()
	
	--up
	local cn = self._widgets.panel_temp_1:clone()
	cn:setPosition(200,0)
    cn:setTag(9)
    self:setData(cn)
	panel_cen_top:addChild(cn)
	
	--down
	self.contenntH = panel_cen_down:getContentSize().height-149
	local cn1
	for i=1, MAX_TYPE_DOWN do
		cn1 = self._widgets.panel_temp_2:clone()
		self:setPos(cn1, i)
        cn1:setTag(i)
        self:setData(cn1)
		panel_cen_down:addChild(cn1)
	end
end

--[[
    格子显示
    @param item  table  格子
    @param index number 索引
]]
function M:setPos(item, index)
    local col = index%ROL == 0 and ROL or index%ROL
    local rol = math.ceil(index / ROL) - 1
    item:setPosition(cc.p((col-1)*250, self.contenntH-(rol*149)))
end

--======================================交互========================================
function M:onChangePage(idx)
	if MAX_PAGE-1 == idx then
		self._widgets.img_line_rule:setVisible(false)
		self._widgets.img_bet_rule:setVisible(true)
	else
		self._widgets.img_line_rule:setVisible(true)
		self._widgets.img_bet_rule:setVisible(false)
	end
end

function M:onTouchHandler()
	self:destroy()
end

--[[
设置数据
]]
function M:setData(item)
    local index = item:getTag()
    local cfg = luckLineConfig[index]
    
    local ws = {}
    local BindWidget = {
        ["img_icons"] = {},
        ["txt_count_1"] = {},
        ["txt_count_2"] = {},
		["txt_count_3"] = {},
        ["txt_count_4"] = {},
    }
    bindWidgetList(item, BindWidget, ws)
    if ws.img_icons then
        fitIconSize(ws.img_icons, cfg.icon)
    end
    if ws.txt_count_1 then
        ws.txt_count_1:setString(cfg.all_times)
    end
    if ws.txt_count_2 then
        ws.txt_count_2:setString(cfg.five_times)    
    end
     if ws.txt_count_3 then
        ws.txt_count_3:setString(cfg.four_times)    
    end
     if ws.txt_count_4 then
        ws.txt_count_4:setString(cfg.three_times)    
    end
end


return M