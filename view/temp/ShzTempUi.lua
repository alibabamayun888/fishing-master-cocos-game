--[[ 
各种模板UI
]]

local UIBase = require_ex("ui.base.UIBase")
local M = class("ShzTempUi", UIBase)

function M:ctor(pond, parentForAdd)
    self._pond = pond
    self.ignoreTop = true
    
    UIBase.ctor(self)
    self:init()

    if parentForAdd then
        parentForAdd:addChild(self, ENUM.UI_Z.DIALOG)
    end
    self:setVisible(false)
end

function M:init()
    self._BindWidget = {
        ["fnt_num"] = {}
    }
    
    self:initViews()
end

function M:initViews()
    local uiNode = createCsbNode("subgame/shz/ui/shz_temp.csb")
    self:addChild(uiNode, 1)
    self._rootNode = uiNode

    bindWidgetList(uiNode, self._BindWidget, self._widgets)
end

----------------------------------
-- 交互及回调
function M:onClose(sender, eventType)
    -- do nothing
end

return M