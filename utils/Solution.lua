--[[
    解算工具
    水浒传游戏中各种配置和解算，减少耦合
    @param 2018.6.25
]]
cc.exports.Shz_cfg = {
    CARD_SIZE = 168,
    ALL       = 9 ,   --癞子
}
--押倍数据
cc.exports.Shz_BetData = {
    10, 50, 100, 500, 1000, 5000, 10000
}

--动画类型
cc.exports.Shz_EffType = {
    cardEff         = 1,  --中奖的牌
    fireworks       = 1,  --烟花
    profit          = 2,  --结局获利
    profitAni       = 3,  --结局动画
}

cc.exports.SHZ_MAX_ITEM = 15

--[[--线规则
local line = {
    [1] = {6,7,8,9,10},
    [2] = {1,2,3,4,5},
    [3] = {11,12,13,14,15},
    [4] = {1,7,13,9,5},
    [5] = {11,7,3,9,5},
    [6] = {1,2,8,4,5},
    [7] = {11,12,8,14,15},
    [8] = {6,12,13,14,10},
    [9] = {6,2,3,4,10},
}--]]
--中奖规则 必须从第一个或者从最后一个开始
--[[local lineRule = {
    [1] = {6, 10},
    [2] = {1, 5},
    [3] = {11, 15},
    [4] = {1, 5},
    [5] = {11, 5},
    [6] = {1, 5},
    [7] = {11, 15},
    [8] = {6, 10},
    [9] = {6, 10},
}--]]
--倍率
--[[local bornLine = {
    [1] = {{3, 2}, {4, 3}, {5, 4}, {6,50}},
    [2] = {{3, 3}, {4, 10}, {5, 20}, {6,100}},
    [3] = {{3, 4}, {4, 11}, {5, 21}, {6,150}},
    [4] = {{3, 5}, {4, 12}, {5, 22}, {6,200}},
    [5] = {{3, 6}, {4, 13}, {5, 23}, {6,250}},
    [6] = {{3, 7}, {4, 14}, {5, 24}, {6,300}},
    [7] = {{3, 8}, {4, 15}, {5, 25}, {6,350}},
    [8] = {{3, 9}, {4, 16}, {5, 26}, {6,400}},
    [9] = {{3, 10}, {4, 17}, {5, 27}, {6,500}},
}--]]
--[[
    服务端数据最终奖励结构
    key   格子
    value icon标示id
]]
--[[local showLine = {
    [1]={ 3},
    [2]={ 3},
    [3]={ 3},
    [4]={ 3},
    [5]={ 1},
    [6]={ 3},
    [7]={ 4},
    [8]={ 2},
    [9]={ 6},
    [10]={ 7},
    [11]={ 5},
    [12]={ 5},
    [13]={ 5},
    [14]={ 5},
    [15]={ 5},
}--]]

local M = class("Solution")

function M:ctor()
    self.newLine={}
end

--[[
    解析线，并且计算奖励
    @list table 服务端传过来的最终中奖line
]]
function M:resolveLine()
    local line =  Game:doPluginAPI("get", "getLineRule")
    -- local len = #line--#line
    -- if len < 1 then return false end
    self.newLine = {}
    local itemData = Game:doPluginAPI("get", "getLineData")
    for k,v in ipairs(line) do
        self:resolve(v, k, itemData)
    end
end
--[[
    计算线上的数据，并且计算奖励
    根据配置上的格子找出对应的格子数据icon id
    @list table  线配置
]]
function M:resolve(list, key, itemData)
    self.newLine[key] = {}
    local num
    for i=1, #list do
        -- print(list[i])
        num = itemData[list[i]]
        table.insert(self.newLine[key], num)
    end
end

function M:checkLine()
    local bHave = false  --是否有中奖
    local winLineList = {}
    for j=1, 9 do
        local nSameCnt = 1  --相同id个数
        local nTmpID = self.newLine[j]   --先j上的类型
        local nTempIdClone =table.newclone(self.newLine[j])  --clone一个 从后往前走时数据被篡改
        --==============================从左边到右============================
        for i=1, 4 do
            if nTmpID[i] ~= Shz_cfg.ALL and nTmpID[i+1] ~= Shz_cfg.ALL then   --都不是癞子
                if nTmpID[i] == nTmpID[i+1] then
                    nSameCnt = nSameCnt + 1
                else break
                end
            elseif nTmpID[i] == Shz_cfg.ALL and nTmpID[i+1] ~= Shz_cfg.ALL then   --左边为癞子
                nSameCnt = nSameCnt + 1
            elseif nTmpID[i] ~= Shz_cfg.ALL and nTmpID[i+1] == Shz_cfg.ALL then    --右边为癞子
                nSameCnt = nSameCnt + 1
                nTmpID[i+1] = nTmpID[i]
            elseif nTmpID[i] == Shz_cfg.ALL and nTmpID[i+1] == Shz_cfg.ALL then    --都为癞子
                nSameCnt = nSameCnt + 1
            end     
        end
        --五连线
        if nSameCnt == 5 then 
            bHave = true 
            local obj = {lineNum=j, count=nSameCnt, dir=1, list=nTmpID}
            table.insert(winLineList, obj)
        end
        --四连线
        if nSameCnt == 4 then 
            bHave = true 
            local obj = {lineNum=j, count=nSameCnt, dir=1, list=nTmpID}
            table.insert(winLineList, obj)
        end
        --三连线
        if nSameCnt == 3 then 
            bHave = true
            local obj = {lineNum=j, count=nSameCnt, dir=1, list=nTmpID}
            table.insert(winLineList, obj)  
        end
        if bHave then
           Log.I("-------nSameCnt-------", nSameCnt, "luckLine")
        end
        --==============================从右边到左============================
        if nSameCnt ~= 5 then
            nSameCnt = 1 
            -- nTmpID = newLine[j]
            for i=5, 2, -1 do
                if nTempIdClone[i] ~= Shz_cfg.ALL and nTempIdClone[i-1] ~= Shz_cfg.ALL  then  --都不是癞子
                    if nTempIdClone[i] == nTempIdClone[i-1] then
                        nSameCnt = nSameCnt + 1
                    else break 
                    end
                elseif nTempIdClone[i] == Shz_cfg.ALL and nTempIdClone[i-1] ~= Shz_cfg.ALL then
                    nSameCnt = nSameCnt + 1
                elseif nTempIdClone[i] ~= Shz_cfg.ALL and nTempIdClone[i-1] == Shz_cfg.ALL then
                    nSameCnt = nSameCnt + 1
                    nTempIdClone[i-1] = nTempIdClone[i]
                elseif nTempIdClone[i] == Shz_cfg.ALL and nTempIdClone[i-1] == Shz_cfg.ALL then
                     nSameCnt = nSameCnt + 1
                end
            end
            --四连线
            if nSameCnt == 4 then
                bHave = true  
                 local obj = {lineNum=j, count=nSameCnt, dir=2, list=nTempIdClone}
                table.insert(winLineList, obj)
            end
            --三连线
            if nSameCnt == 3 then
                bHave = true  
                local obj = {lineNum=j, count=nSameCnt, dir=2, list=nTempIdClone}
                table.insert(winLineList, obj)     
            end
            if bHave then
                print("===2===nSameCnt======",nSameCnt)
            end
        end
    end
    winLineList = self:checkLineFirefunction(winLineList)
    return winLineList
end

--[[
检测1,2,3线如果有5个万事如意，者删掉其他线
]]
function M:checkLineFirefunction(winLineList)
    local list = {}
    local count = 0
    for _,v in ipairs(winLineList) do
        if (v.lineNum == 1 or v.lineNum == 2 or v.lineNum == 3)  and v.count == 5 then
            count = count + 1
            local isTrue =v.list[1] == 9 and  v.list[3] == 9 and v.list[5] == 9  
            if isTrue then
                table.insert(list, v)
            end
        end
    end  
    if #list > 0 and  #list < 3 then
        return list
    end
    return winLineList
end

return M.new()