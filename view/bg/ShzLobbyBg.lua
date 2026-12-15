--[[
水浒传大厅背景层
]]

local UIBase = require_ex("ui.base.UIBase")
local M = class("ShzLobbyBg", UIBase)

function M:ctor()
    UIBase.ctor(self)
    self:init()
end
function M:init()
    self._BindWidget = {
        ["panel_decorate"] = {},
    }

    self:initViews()
end

function M:initViews()
    local uiNode = createCsbNode("ui/mainhall/hall_ui.csb")
    self:addChild(uiNode, 1)
    self._rootNode = uiNode

    bindWidgetList(uiNode, self._BindWidget, self._widgets)
end

return M