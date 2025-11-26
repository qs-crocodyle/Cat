if MPPlayerClass ~= "DRUID" then
    return -- 终止文件执行
end


-- 创建一个 Frame 并监听事件
local frame = CreateFrame("Frame")

frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("PLAYER_TARGET_CHANGED")
frame:RegisterEvent("SPELLCAST_START")
frame:RegisterEvent("SPELLCAST_STOP")
frame:RegisterEvent("SPELLCAST_FAILED")
frame:RegisterEvent("SPELLCAST_INTERRUPTED")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
frame:RegisterEvent("PLAYER_REGEN_DISABLED")
frame:RegisterEvent("CHAT_MSG_SPELL_SELF_DAMAGE")
frame:RegisterEvent("PLAYER_DEAD")
frame:RegisterEvent("CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS")
frame:RegisterEvent("CHAT_MSG_SPELL_AURA_GONE_SELF")

-- SuperWow专有事件
frame:RegisterEvent("UNIT_CASTEVENT")
frame:RegisterEvent("RAW_COMBATLOG")


-- 节能施法(清晰预兆)是否存在
local DruidOmen = false
local DruidOmenTimer = 0

-- Rake、撕碎、血袭监测
local RakeCheck = {}
local RakeDelayTime = {}
local RakeRefill = {}
local RakeCheckUnSW = 0 -- 没有superwow的处理
local RipCheck = {}
local RipDelayTime = {}
local RipRefill = {}
local RipCheckUnSW = 0 -- 没有superwow的处理
local RavageCheck = {}
local RavageDelayTime = {}

-- 月火术、虫群监测
local MoonfireCheck = {}
local MoonfireDelayTime = {}
local MoonfireCheckUnSW = 0 -- 没有superwow的处理
local InsectSwarmCheck = {}
local InsectSwarmDelayTime = {}
local InsectSwarmCheckUnSW = 0 -- 没有superwow的处理


-- 续杯
local RefillTimer = 0
local RefillGUID = 0
local Refill = false

local ComboPoints = 0

-- 等待技能反馈的等待时间
local BLEENCHECKDELAY = 0.2

-- DOT持续时间的网络延迟减少
local DOT_DURATION_DELAY = 0.04

-- 自己的GUID
local PLAYER_GUID = 0


local DruidUnOmenList = {

    -- 猫德技能
    [9904] = true,  -- Rake
    [9896] = true,  -- Rip
    [9827] = true,  -- Ravage
    [9850] = true,  -- Claw
    [45969] = true, -- Shred
    [31018] = true, -- Ferocious Bite

    -- 熊德技能
    [9881] = true,  -- Maul
    [9908] = true,  -- Swipe
    [45739] = true, -- Savage Bite

    -- 鸟德技能（这里默认最高等级）
    [45967] = true, -- Wrath
    [25298] = true, -- Starfire
    [9835] = true,  -- Moonfire
    [24977] = true, -- Insect Swarm

    -- 奶德技能（这里默认最高等级）
    [9858] = true,  -- Regrowth
    [25299] = true, -- Rejuvenation
    [25297] = true, -- Healing Touch
}


local function ResetData()
    --DruidOmen = false
    DruidOmenTimer = 0

    RakeCheck = {}
    RakeDelayTime = {}
    RakeRefill = {}
    RipCheck = {}
    RipDelayTime = {}
    RipRefill = {}
    MoonfireCheck = {}
    MoonfireDelayTime = {}
    InsectSwarmCheck = {}
    InsectSwarmDelayTime = {}

    MPDruidCastHeal = 0

    ComboPoints = 0

    MPDruidMaxRipAP = 0
    MPDruidMaxRakeAP = 0
end

local function OnEvent()
    -- 初始化
    if event == "PLAYER_LOGIN" then
        if SUPERWOW_STRING then
            -- 获取并保存自己的GUID
            local a, guid = UnitExists("player")
            PLAYER_GUID = guid
        end

        -- 进入游戏世界刷新常量值
    elseif event == "PLAYER_ENTERING_WORLD" then
        ResetData()

        -- 目标变化事件
    elseif event == "PLAYER_TARGET_CHANGED" then
        -- 将目标切换的事件传递给猫德宏
        MPDruidSwapIdol()

        -- 进入战斗事件
    elseif event == "PLAYER_REGEN_DISABLED" then
        -- 将目标切换的事件传递给猫德宏
        MPDruidSwapIdol()

        -- 离开战斗事件
    elseif event == "PLAYER_REGEN_ENABLED" then
        ResetData()

        -- 玩家死亡，重置一些参数
    elseif event == "PLAYER_DEAD" then
        ResetData()

        -- 施法事件处理，读条类，读条也要处理GCD
    elseif event == "SPELLCAST_START" then
        -- 德鲁伊治疗读条处理
        if arg1 == "Regrowth" then MPDruidCastHeal = GetTime() end
        if arg1 == "Healing Touch" then MPDruidCastHeal = GetTime() end
    elseif event == "SPELLCAST_STOP" then
        MPDruidCastHeal = 0
    elseif event == "SPELLCAST_FAILED" then
        MPDruidCastHeal = 0
    elseif event == "SPELLCAST_INTERRUPTED" then
        MPDruidCastHeal = 0
    elseif event == "CHAT_MSG_SPELL_SELF_DAMAGE" then
        -- message(arg1)
        -- message("---CHAT_MSG_SPELL_SELF_DAMAGE-----")
        -- Rip - 异常流血目标记录
        if string.find(arg1, "Your Rip failed.*immune.*") then
            local creature = UnitCreatureType("target") or "Others"
            local position = string.find("Undead,Dragonkin,Demon", creature)
            -- 此记录只对亡灵类怪物进行处理
            if position then
                local targetName = UnitName("target")
                DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor .. "Find[" .. targetName .. "] immune to bleed")
                -- 将该目标加入流血表（临时，重登后丢失）
                MPmonsterList[targetName] = true
            end
        elseif string.find(arg1, "Your Rake.*parried.*") or string.find(arg1, "Your Rake.*dodged.*") or string.find(arg1, "Your Rake.*blocked.*") or string.find(arg1, "Your Rake.*missed.*") then
            -- 必须留空
        elseif string.find(arg1, "Your Rake.*") then
            RakeCheckUnSW = GetTime()
        elseif string.find(arg1, "Your Moonfire.*resisted.*") then
            -- 必须留空
        elseif string.find(arg1, "Your Moonfire.*") then
            MoonfireCheckUnSW = GetTime()
        end
    elseif event == "CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS" then
        -- message(arg1)
        -- message("---CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS-----")

        if string.find(arg1, ".*Clearcasting.*") then
            DruidOmenTimer = GetTime()
        elseif string.find(arg1, "You gain Primal Fury.*") then
            local number = MPExtractNumber(arg1)
            if number then
                MPDruidPrimalFury = MPToNumber(number)
            else
                MPDruidPrimalFury = 1
            end
        elseif string.find(arg1, "You gain Ashamane's Frenzy") then
            MPDruidAshamane = GetTime()
            MPDruidPrimalFury = 0
        end
    elseif event == "CHAT_MSG_SPELL_AURA_GONE_SELF" then
        --message(arg1)
        if string.find(arg1, ".*Clearcasting.*") then
            DruidOmenTimer = 0
        elseif string.find(arg1, ".*Primal Fury.*") then
            MPDruidPrimalFury = 0
        end


        ---------------------------
        -- SuperWoW事件 -----------
        ---------------------------

        -- 施法、攻击事件处理
    elseif event == "UNIT_CASTEVENT" then
        if arg3 == "CAST" then
            -- 仅监控自己放出的技能
            if arg1 == PLAYER_GUID then
                --MPMsg(arg4)

                -- 监控蓝量消耗，特别是猫德变身
                --if arg4 == 768 then
                --    MPDruidManaValue = MPDruidManaValue - MPDruidShapeshiftMana
                --elseif arg4 == 9634 then
                --    MPDruidManaValue = MPDruidManaValue - MPDruidShapeshiftMana

                -- 监控双流血
                -- Rake
                if arg4 == 9904 then
                    MPMsg("Rake")

                    RakeDelayTime[arg2] = GetTime()

                    -- 优质Rake
                    if UnitAttackPower("player") > MPDruidMaxRakeAP then
                        MPDruidMaxRakeAP = UnitAttackPower("player")
                    end

                    -- Rip
                elseif arg4 == 9896 then
                    -- 优质Rip
                    if MPGetAP() > MPDruidMaxRipAP then
                        MPDruidMaxRipAP = MPGetAP()
                    end
                    MPMsg("Rip " .. ComboPoints .. " AP=" .. MPDruidMaxRipAP)

                    RipDelayTime[arg2] = GetTime()
                    -- 动态调整持续时间
                    MPDruidRipDuration = 8 + ComboPoints * 2


                    -- 续杯机制
                    Refill = true
                    RefillTimer = GetTime()
                    RefillGUID = arg2

                    -- Ravage
                elseif arg4 == 9827 then
                    RavageDelayTime[arg2] = GetTime()

                    -- 监控月火术、虫群
                    -- 月火术
                elseif arg4 == 8921 or arg4 == 8924 or arg4 == 8925 or arg4 == 8926 or arg4 == 8927 or arg4 == 8928 or arg4 == 8929 or arg4 == 9833 or arg4 == 9834 or arg4 == 9835 then
                    MoonfireDelayTime[arg2] = GetTime()
                    -- 虫群
                elseif arg4 == 5570 or arg4 == 24974 or arg4 == 24975 or arg4 == 24976 or arg4 == 24977 then
                    InsectSwarmDelayTime[arg2] = GetTime()

                    -- 清晰预兆
                elseif arg4 == 16870 then
                    DruidOmenTimer = GetTime()

                    -- Ferocious Bite 31018
                elseif arg4 == 31018 then
                    MPMsg("Ferocious Bite " .. ComboPoints)

                    -- 续杯机制
                    Refill = true
                    RefillTimer = GetTime()
                    RefillGUID = arg2

                    --[[
                    -- 要检测是否存在
                    --if MPGetRakeDot() then RakeDelayTime[arg2] = GetTime() end
                    --if MPGetRipDot() then RipDelayTime[arg2] = GetTime() end
                    if MPGetRakeDot() then RakeRefill[arg2] = GetTime() end
                    if MPGetRipDot() then RipRefill[arg2] = GetTime() end
                    ]]

                    --MPMHTimer = MPMHTimer - 8

                    -- 重整
                elseif arg4 == 768 then
                    MPMHTimer = 0
                    MPMsg("|cFFFF7D0ACatForm|r")
                    -- 将目标切换的事件传递给猫德宏
                    MPDruidSwapIdol(2)
                elseif arg4 == 9634 then
                    MPMHTimer = 0
                    MPMsg("|cFFFF7D0ABearForm|r")
                    -- 将目标切换的事件传递给猫德宏
                    MPDruidSwapIdol(1)
                elseif arg4 == 9846 then
                    MPMHTimer = GetTime()
                    MPMsg("Tiger's Fury")
                elseif arg4 == 45730 then
                    --MPMHTimer=GetTime()
                    --MPMsg("血性狂乱")
                elseif arg4 == 9005 then
                    MPMsg("Pounce")
                elseif arg4 == 9850 then
                    MPMsg("Claw")
                elseif arg4 == 45969 then
                    MPMsg("Shred")
                elseif arg4 == 17392 then
                    MPMsg("Faerie Fire (Feral)")
                end


                -- 反向清除清晰预兆
                if DruidUnOmenList[arg4] == true then
                    DruidOmenTimer = 0
                end
            end
        end

        -- 战斗日志事件处理
    elseif event == "RAW_COMBATLOG" then
        -- 自己的攻击
        if arg1 == "CHAT_MSG_SPELL_SELF_DAMAGE" then
            -- Rake
            if string.find(arg2, "Your Rake.*parried.*") or string.find(arg2, "Your Rake.*dodged.*") or string.find(arg2, "Your Rake.*blocked.*") or string.find(arg2, "Your Rake.*missed.*") then
                local targetGUID = MPMatchGUID(arg2)
                if RakeDelayTime[targetGUID] then
                    local timer = GetTime() - RakeDelayTime[targetGUID]
                    if timer <= BLEENCHECKDELAY then
                        RakeDelayTime[targetGUID] = nil
                    end
                end
            end

            -- Rip
            if string.find(arg2, "Your Rip.*parried.*") or string.find(arg2, "Your Rip.*dodged.*") or string.find(arg2, "Your Rip.*blocked.*") or string.find(arg2, "Your Rip.*missed.*") then
                local targetGUID = MPMatchGUID(arg2)
                if RipDelayTime[targetGUID] then
                    local timer = GetTime() - RipDelayTime[targetGUID]
                    if timer <= BLEENCHECKDELAY then
                        RipDelayTime[targetGUID] = nil
                    end
                end
            end

            if string.find(arg2, "Your Ferocious Bite.*parried.*") or string.find(arg2, "Your Ferocious Bite.*dodged.*") or string.find(arg2, "Your Ferocious Bite.*blocked.*") or string.find(arg2, "Your Ferocious Bite.*missed.*") then
                Refill = false
                RefillGUID = 0
                RefillTimer = 0
            end
            --[[ 撕咬
            if string.find( arg2, "Your Ferocious Bite.*招架.*" ) or string.find( arg2, "Your Ferocious Bite.*躲闪.*" ) or string.find( arg2, "Your Ferocious Bite.*格挡.*" ) or string.find( arg2, "Your Ferocious Bite.*没有击中.*" ) then
                local targetGUID = MPMatchGUID(arg2)
                if RipRefill[targetGUID] then
                    local timer = GetTime() - RipRefill[targetGUID]
                    if timer <= BLEENCHECKDELAY then
                        RipRefill[targetGUID] = nil
                    end
                end
                if RakeRefill[targetGUID] then
                    local timer = GetTime() - RakeRefill[targetGUID]
                    if timer <= BLEENCHECKDELAY then
                        RakeRefill[targetGUID] = nil
                    end
                end
            end
            ]]

            -- 月火术
            if string.find(arg2, "Your moonfire.*resisted.*") then
                local targetGUID = MPMatchGUID(arg2)
                if MoonfireDelayTime[targetGUID] then
                    local timer = GetTime() - MoonfireDelayTime[targetGUID]
                    if timer <= BLEENCHECKDELAY then
                        MoonfireDelayTime[targetGUID] = nil
                    end
                end
            end

            -- 虫群
            if string.find(arg2, "Your insect swarm.*resisted.*") then
                local targetGUID = MPMatchGUID(arg2)
                if InsectSwarmDelayTime[targetGUID] then
                    local timer = GetTime() - InsectSwarmDelayTime[targetGUID]
                    if timer <= BLEENCHECKDELAY then
                        InsectSwarmDelayTime[targetGUID] = nil
                    end
                end
            end
        end
    end
end



local function EventDruidPollingFunction()
    -- 更新德鲁伊蓝量
    --if not SuperWow then
    -- 没有SuperWoW模组则通过判断获取并实时存储
    local manaMax = UnitManaMax("player")
    if manaMax > 100 then
        MPDruidManaValue = UnitMana("player")
    end
    --end
end


local interval = 0.05 -- 轮询间隔（秒）
local elapsed = 0

local RefreshInfo_elapsed = 3
local RefreshInfo_count = 0

local AheadCombo = 0
local AheadTarget = 0

local function OnUpdate()
    --[[
    elapsed = elapsed + arg1
    if elapsed >= interval then
        elapsed = 0  -- 重置计时器
        EventDruidPollingFunction()  -- 调用轮询函数
    end
    ]]

    -- 有目标才有星计算
    local a, guid = UnitExists("target")
    if not a then
        return
    end

    -- 计算Combo
    ComboPoints = GetComboPoints("target")

    --[[    if AheadCombo ~= ComboPoints then
        message(GetTime().." 变化："..ComboPoints)
        AheadCombo = ComboPoints
    end
    ]]

    if SuperWow then
        if Refill then
            if RefillGUID == guid then
                local time = GetTime() - RefillTimer
                if time > BLEENCHECKDELAY then
                    if ComboPoints == 1 then
                        if MPGetRakeDot() then RakeDelayTime[RefillGUID] = RefillTimer end
                        if MPGetRipDot() then RipDelayTime[RefillGUID] = RefillTimer end
                        --message(GetTime().." 清星-续杯 ")
                    else
                        --message(GetTime().." 清星-失败 ")
                    end

                    Refill = false
                end
            else
                Refill = false
            end
        end
    else
        if AheadTarget ~= guid then
            AheadCombo = GetComboPoints("target")
            AheadTarget = guid
        end

        if ComboPoints < AheadCombo then
            AheadCombo = 0
            if ComboPoints == 1 then
                if MPGetRakeDot() then RakeDelayTime[guid] = GetTime() end
                if MPGetRipDot() then RipDelayTime[guid] = GetTime() end
                --message(GetTime().." 清星-续杯 ")
            else
                --message(GetTime().." 清星-失败 ")
            end
        end

        if ComboPoints > AheadCombo then AheadCombo = ComboPoints end
    end
end



-- 设置事件处理函数
frame:SetScript("OnEvent", OnEvent)
frame:SetScript("OnUpdate", OnUpdate)




---------事件计算部分------------------------------------

-- 获取当前目标是否有Rake效果
-- 注：SuperWow支持更加准确
-- return 存在返回真
function MPGetRakeDot()
    -- 检测是否有SuperWow模组
    if not SuperWow then
        if GetTime() - RakeCheckUnSW < MPDruidRakeDuration then
            return true
        end

        return false
    end

    -- 获取目标GUID，并确保其存在
    local a, guid = UnitExists("target")
    if not guid then
        return false
    end

    -- 0.2秒监测期里
    if RakeDelayTime[guid] then
        local timer = GetTime() - RakeDelayTime[guid]
        if timer <= BLEENCHECKDELAY then
            -- 还在等待认证期
            return MPGetRakeDotCheck(guid)
        else
            -- 已经过了认证期
            RakeCheck[guid] = RakeDelayTime[guid]
            RakeDelayTime[guid] = nil
        end
    end

    if RakeRefill[guid] then
        local timer = GetTime() - RakeRefill[guid]
        if timer > BLEENCHECKDELAY then
            -- 已经过了认证期
            RakeCheck[guid] = RakeRefill[guid]
            RakeRefill[guid] = nil
        end
    end

    return MPGetRakeDotCheck(guid)
end

function MPGetRakeDotCheck(guid)
    if RakeCheck[guid] then
        local timer = GetTime() - RakeCheck[guid]
        if timer < (MPDruidRakeDuration - DOT_DURATION_DELAY) then
            return true
        end
    end

    return false
end

-- 获取当前目标是否有Rip效果
-- 注：SuperWow支持更加准确
-- return 存在返回真
function MPGetRipDot()
    -- 检测是否有SuperWow模组
    if not SuperWow then
        return MPBuff("Rip", "target")
    end

    -- 获取目标GUID，并确保其存在
    local a, guid = UnitExists("target")
    if not guid then
        return false
    end

    -- 0.2秒监测期里
    if RipDelayTime[guid] then
        local timer = GetTime() - RipDelayTime[guid]
        if timer <= BLEENCHECKDELAY then
            -- 还在等待认证期
            return MPGetRipDotCheck(guid)
        else
            -- 已经过了认证期
            RipCheck[guid] = RipDelayTime[guid]
            RipDelayTime[guid] = nil
        end
    end

    if RipRefill[guid] then
        local timer = GetTime() - RipRefill[guid]
        if timer > BLEENCHECKDELAY then
            -- 已经过了认证期
            RipCheck[guid] = RipRefill[guid]
            RipRefill[guid] = nil
        end
    end

    return MPGetRipDotCheck(guid)
end

function MPGetRipDotCheck(guid)
    if RipCheck[guid] then
        local timer = GetTime() - RipCheck[guid]
        if timer < (MPDruidRipDuration - DOT_DURATION_DELAY) then
            return true
        end
    end

    return false
end

-- 获取当前目标是否有血袭效果
-- 注：SuperWow支持更加准确
-- return 存在返回真
function MPGetRavageDot()
    -- 检测是否有SuperWow模组
    if not SuperWow then
        -- return MPBuff("Bleed","target")
    end

    -- 获取目标GUID，并确保其存在
    local a, guid = UnitExists("target")
    if not guid then
        return false
    end

    -- 0.2秒监测期里
    if RavageDelayTime[guid] then
        local timer = GetTime() - RavageDelayTime[guid]
        if timer <= BLEENCHECKDELAY then
            -- 还在等待认证期
            return MPGetRavageDotCheck(guid)
        else
            -- 已经过了认证期
            RavageCheck[guid] = RavageDelayTime[guid]
        end
    end

    return MPGetRavageDotCheck(guid)
end

function MPGetRavageDotCheck(guid)
    if RavageCheck[guid] then
        local timer = GetTime() - RavageCheck[guid]
        if timer < (MPDruidRavageDuration - DOT_DURATION_DELAY) then
            return true
        end
    end

    return false
end

-- 获取当前目标是否有月火术效果
-- 注：SuperWow支持更加准确
-- return 存在返回真
function MPGetMoonfireDot(unit)
    unit = unit or "target"

    -- 检测是否有SuperWow模组
    if not SuperWow then
        if GetTime() - MoonfireCheckUnSW < MPDruidMoonfireDuration then
            return true
        end

        return false
    end

    -- 获取目标GUID，并确保其存在
    local a, guid = UnitExists(unit)
    if not guid then
        return false
    end

    -- 0.2秒监测期里
    if MoonfireDelayTime[guid] then
        local timer = GetTime() - MoonfireDelayTime[guid]
        if timer <= BLEENCHECKDELAY then
            -- 还在等待认证期
            return MPGetMoonfireDotCheck(guid)
        else
            -- 已经过了认证期
            MoonfireCheck[guid] = MoonfireDelayTime[guid]
        end
    end

    return MPGetMoonfireDotCheck(guid)
end

function MPGetMoonfireDotCheck(guid)
    if MoonfireCheck[guid] then
        local timer = GetTime() - MoonfireCheck[guid]
        if timer < (MPDruidMoonfireDuration - DOT_DURATION_DELAY) then
            return true
        end
    end

    return false
end

-- 获取当前目标是否有虫群效果
-- 注：SuperWow支持更加准确
-- return 存在返回真
function MPGetInsectSwarmDot(unit)
    unit = unit or "target"

    -- 检测是否有SuperWow模组
    if not SuperWow then
        if GetTime() - InsectSwarmCheckUnSW < MPDruidInsectSwarmDuration then
            return true
        end

        return false
    end

    -- 获取目标GUID，并确保其存在
    local a, guid = UnitExists(unit)
    if not guid then
        return false
    end

    -- 0.2秒监测期里
    if InsectSwarmDelayTime[guid] then
        local timer = GetTime() - InsectSwarmDelayTime[guid]
        if timer <= BLEENCHECKDELAY then
            -- 还在等待认证期
            return MPGetInsectSwarmDotCheck(guid)
        else
            -- 已经过了认证期
            InsectSwarmCheck[guid] = InsectSwarmDelayTime[guid]
        end
    end

    return MPGetInsectSwarmDotCheck(guid)
end

function MPGetInsectSwarmDotCheck(guid)
    if InsectSwarmCheck[guid] then
        local timer = GetTime() - InsectSwarmCheck[guid]
        if timer < (MPDruidInsectSwarmDuration - DOT_DURATION_DELAY) then
            return true
        end
    end

    return false
end

function MPGetRakeCheck()
    return RakeCheck
end

function MPGetRipCheck()
    return RipCheck
end

function MPGetRavageCheck()
    return RavageCheck
end

function MPGetMoonfireCheck()
    return MoonfireCheck
end

function MPGetInsectSwarmCheck()
    return InsectSwarmCheck
end

function MPGetRakeCheckUnSW()
    return RakeCheckUnSW
end

function MPGetMoonfireCheckUnSW()
    return MoonfireCheckUnSW
end

-- 获取清晰预兆状态
function MPGetOmen()
    -- 兼容性检测
    --local buff, count = MPBuff("节能施法")
    --if MPBuff("节能施法") then
    --    return true
    --end

    --[[
    if DruidOmen then
        return true
    end
    ]]

    -- 检测是否有SuperWow模组
    --if SuperWow then
    if GetTime() - DruidOmenTimer < 15 then
        return true
    end
    --end

    return false
end

function MPGetOmenTimer()
    return DruidOmenTimer
end

function MPFerociousBite(point)
    if point > 4 then
        -- 五星撕咬
        --print("五星撕咬")
    end
end

-- T3.5套装buff获取
function MPGetDruidAshamane()
    if GetTime() - MPDruidAshamane < 10 then
        return true
    end

    return false
end

--------------------------------------------


-- 精灵之火黑名单
MPFaerieFireBlcokList = {

    -- NAXX
    ["鬼灵训练师"] = true,
    ["鬼灵坐骑"] = true,
    ["鬼灵骑兵"] = true,

    -- TAQ
    ["维克洛尔大帝"] = true,
    ["维克尼拉斯大帝"] = true,

    -- 神庙
    ["德拉维沃尔"] = true,

    -- 世界
    ["熔岩元素"] = true,

    -- test
    --["学徒训练假人"] = true,
}

-- 检测单位是否吃精灵之火
--- return boolean can 返回真，否则返回假
function MPIsFaerieFire(unit)
    unit = unit or "target"
    local name = UnitName(unit)

    if not name then
        return false
    end

    -- 判断精灵之火名单
    if MPFaerieFireBlcokList[name] == true then
        return false
    end

    return true
end

--------------------------------------------


-- 德鲁伊刷新特性状态
function MPDruidRefreshInfo()
    -- 非德鲁伊，则无效执行
    local _, class = UnitClass("player")
    if class ~= "DRUID" then
        return 0
    end

    -- 测定当前系别
    if MPIsTalentLearned(1, 15) == 1 then
        MPDruidTalent = 1
    elseif MPIsTalentLearned(2, 18) == 1 then
        MPDruidTalent = 2
    elseif MPIsTalentLearned(3, 9) > 0 then
        MPDruidTalent = 3
    else
        MPDruidTalent = 0
    end

    local count = 0
    local rage = 0

    -- -------------------------------------
    -- 猫德特性 --
    -- -------------------------------------

    for i = 1, 9 do
        local _, name, _, id = GetShapeshiftFormInfo(i)
        if name then
            MPCleanString(name)
            if name == "Cat Form" then
                MPDruidCatShapeshiftID = i
                break
            end
        end
        --[[
		if icon then
			if icon=="Interface\\Icons\\Ability_Druid_CatForm" then
				MPDruidCatShapeshiftID = i
			end
		end
        ]]
    end

    -- 猫德T2.5套装特效
    if MPCheckInventoryItemName(1, "起源皮盔") then count = count + 1 end
    if MPCheckInventoryItemName(3, "起源肩垫") then count = count + 1 end
    if MPCheckInventoryItemName(5, "起源长袍") then count = count + 1 end
    if MPCheckInventoryItemName(7, "起源短裤") then count = count + 1 end
    if MPCheckInventoryItemName(8, "起源便靴") then count = count + 1 end
    if count > 2 then rage = 3 end

    -- 保存撕碎能量为常量
    -- 60固定 - 天赋（强化撕碎）- T2.5三件套
    MPDruidShredEnergy = 60 - MPIsTalentLearned(2, 13) * 6 - rage

    if MPCheckInventoryItemName(18, "凶猛神像") then rage = rage + 3 end

    -- 常量回归，重新检测
    MPDruidRakeDuration = 9
    --MPDruidRipDuration = 12

    if MPCheckInventoryItemName(15, "血腥掠夺者斗篷") then
        MPDruidRakeDuration = MPDruidRakeDuration - (9 * 0.05)
        --MPDruidRipDuration = MPDruidRipDuration - (12 * 0.05)
    end


    if MPCheckInventoryItemName(18, "野蛮神像") then
        MPDruidRakeDuration = MPDruidRakeDuration - (9 * 0.1)
        --MPDruidRipDuration = MPDruidRipDuration - (12 * 0.1)
    end

    -- 保存爪击能量为常量
    MPDruidClawEnergy = 45 - MPIsTalentLearned(2, 1) - rage
    MPDruidRakeEnergy = 40 - MPIsTalentLearned(2, 1) - rage

    -- 保存变身所需要的蓝量
    if MPCheckInventoryItemName(18, "狂野变形者神像") then
        MPDruidShapeshiftMana = 435 - 75
    else
        MPDruidShapeshiftMana = 435
    end
    MPDruidShapeshiftMana = MPFloor(MPDruidShapeshiftMana * (1 - MPIsTalentLearned(1, 8) * 0.1))

    -- 保存天赋中，激怒的标记
    if MPIsTalentLearned(3, 2) >= 5 then
        MPDruidCatFuror = 1
    else
        MPDruidCatFuror = 0
    end


    -- -------------------------------------
    -- 鸟德特性 --
    -- -------------------------------------

    for i = 1, 9 do
        local _, name, _, id = GetShapeshiftFormInfo(i)
        if name then
            MPCleanString(name)
            if name == "Moonkin Form" then
                MPDruidBoomieShapeshiftID = i
                break
            end
        end
        --[[
		local icon,_,a=GetShapeshiftFormInfo(i)
		if icon then
			if icon == "Interface\\Icons\\Spell_Nature_ForceOfNature" then
				MPDruidBoomieShapeshiftID = i
			end
		end
        ]]
    end


    -- 鸟德T3套装特效
    count = 0
    if MPCheckInventoryItemName(1, "梦游者帽盔") then count = count + 1 end
    if MPCheckInventoryItemName(3, "梦游者肩垫") then count = count + 1 end
    if MPCheckInventoryItemName(5, "梦游者外衣") then count = count + 1 end
    if MPCheckInventoryItemName(6, "梦游者腰带") then count = count + 1 end
    if MPCheckInventoryItemName(7, "梦游者长裤") then count = count + 1 end
    if MPCheckInventoryItemName(8, "梦游者便鞋") then count = count + 1 end
    if MPCheckInventoryItemName(9, "梦游者腕带") then count = count + 1 end
    if MPCheckInventoryItemName(10, "梦游者裹手") then count = count + 1 end
    if MPCheckInventoryItemName(11, "梦游者指环") then count = count + 1 end
    if MPCheckInventoryItemName(12, "梦游者指环") then count = count + 1 end
    if count >= 4 then
        MPDruidMoonfireDuration = 18 + 3
        MPDruidInsectSwarmDuration = 18 + 2
    end

    -- 计算天赋对月火术、虫群、愤怒、星火术的耗蓝影响
    local percent = 1 - MPIsTalentLearned(1, 13) * 0.03 -- - MPIsTalentLearned(1,15)*0.2
    -- 只有在枭兽形态才有耗蓝减少
    if MPIsTalentLearned(1, 15) == 1 then
        percent = percent - 0.2
    end

    MPDruidMoonfireMana = MPFloor(375 * percent)
    MPDruidInsectSwarmMana = MPFloor(160 * percent)
    MPDruidWrathMana = MPFloor(210 * percent)
    MPDruidStarfireMana = MPFloor(340 * percent)

    -- 存在 万物平衡 天赋的话，预计算自然恩赐的愤怒耗蓝
    MPDruidPowerGiftWrathMana = MPFloor(210 * (percent - MPIsTalentLearned(1, 18) * 0.1))


    -- -------------------------------------
    -- 奶德特性 --
    -- -------------------------------------

    for i = 1, 9 do
        local _, name, _, id = GetShapeshiftFormInfo(i)
        if name then
            MPCleanString(name)
            if name == "Tree of Life Form" then
                MPDruidTreeShapeshiftID = i
                break
            end
        end
        --[[
		local icon,_,a=GetShapeshiftFormInfo(i)
		if icon then
			if icon == "Interface\\Icons\\Ability_Druid_TreeofLife" then
				MPDruidTreeShapeshiftID = i
			end
		end
        ]]
    end

    -- 奶德T3套装特效
    count = 0
    percent = 1
    if MPCheckInventoryItemName(1, "梦游者头饰") then count = count + 1 end
    if MPCheckInventoryItemName(3, "梦游者肩饰") then count = count + 1 end
    if MPCheckInventoryItemName(5, "梦游者外套") then count = count + 1 end
    if MPCheckInventoryItemName(6, "梦游者束带") then count = count + 1 end
    if MPCheckInventoryItemName(7, "梦游者护腿") then count = count + 1 end
    if MPCheckInventoryItemName(8, "梦游者长靴") then count = count + 1 end
    if MPCheckInventoryItemName(9, "梦游者腕甲") then count = count + 1 end
    if MPCheckInventoryItemName(10, "梦游者护手") then count = count + 1 end
    if MPCheckInventoryItemName(11, "梦游者之戒") then count = count + 1 end
    if MPCheckInventoryItemName(12, "梦游者之戒") then count = count + 1 end
    if count >= 4 then
        percent = percent - 0.03
    end

    -- 天赋-月光
    percent = percent - MPIsTalentLearned(1, 13) * 0.03

    -- 只有在树形态才有耗蓝减少
    if MPIsTalentLearned(3, 16) == 1 then
        percent = percent - 0.2
    end


    -- 回春术
    MPDruidRejuvenation1 = MPFloor(25 * percent)
    MPDruidRejuvenation7 = MPFloor(195 * percent)
    MPDruidRejuvenation11 = MPFloor(360 * percent)

    MPDruidRejuvenation[1] = MPFloor(25 * percent)
    MPDruidRejuvenationEffect[1] = 32 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[2] = MPFloor(40 * percent)
    MPDruidRejuvenationEffect[2] = 56 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[3] = MPFloor(75 * percent)
    MPDruidRejuvenationEffect[3] = 116 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[4] = MPFloor(105 * percent)
    MPDruidRejuvenationEffect[4] = 180 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[5] = MPFloor(135 * percent)
    MPDruidRejuvenationEffect[5] = 244 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[6] = MPFloor(160 * percent)
    MPDruidRejuvenationEffect[6] = 304 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[7] = MPFloor(195 * percent)
    MPDruidRejuvenationEffect[7] = 388 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[8] = MPFloor(235 * percent)
    MPDruidRejuvenationEffect[8] = 488 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[9] = MPFloor(280 * percent)
    MPDruidRejuvenationEffect[9] = 608 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[10] = MPFloor(335 * percent)
    MPDruidRejuvenationEffect[10] = 756 + (MPHealingPower * MPDruidRejuvenationFactor)
    MPDruidRejuvenation[11] = MPFloor(360 * percent)
    MPDruidRejuvenationEffect[11] = 888 + (MPHealingPower * MPDruidRejuvenationFactor)


    -- 天赋-宁静之魂，该天赋只对愈合、触有效
    percent = percent - MPIsTalentLearned(3, 10) * 0.02

    -- 愈合
    MPDruidRegrowth1 = MPFloor(96 * percent)
    MPDruidRegrowth3 = MPFloor(224 * percent)
    MPDruidRegrowth6 = MPFloor(408 * percent)
    MPDruidRegrowth9 = MPFloor(704 * percent)

    MPDruidRegrowth[1] = MPFloor(96 * percent)
    MPDruidRegrowthEffect[1] = 100 + (MPHealingPower * MPDruidRegrowthFactor)
    MPDruidRegrowth[2] = MPFloor(164 * percent)
    MPDruidRegrowthEffect[2] = 188 + (MPHealingPower * MPDruidRegrowthFactor)
    MPDruidRegrowth[3] = MPFloor(224 * percent)
    MPDruidRegrowthEffect[3] = 272 + (MPHealingPower * MPDruidRegrowthFactor)
    MPDruidRegrowth[4] = MPFloor(280 * percent)
    MPDruidRegrowthEffect[4] = 357 + (MPHealingPower * MPDruidRegrowthFactor)
    MPDruidRegrowth[5] = MPFloor(336 * percent)
    MPDruidRegrowthEffect[5] = 451 + (MPHealingPower * MPDruidRegrowthFactor)
    MPDruidRegrowth[6] = MPFloor(408 * percent)
    MPDruidRegrowthEffect[6] = 566 + (MPHealingPower * MPDruidRegrowthFactor)
    MPDruidRegrowth[7] = MPFloor(492 * percent)
    MPDruidRegrowthEffect[7] = 711 + (MPHealingPower * MPDruidRegrowthFactor)
    MPDruidRegrowth[8] = MPFloor(592 * percent)
    MPDruidRegrowthEffect[8] = 887 + (MPHealingPower * MPDruidRegrowthFactor)
    MPDruidRegrowth[9] = MPFloor(704 * percent)
    MPDruidRegrowthEffect[9] = 1061 + (MPHealingPower * MPDruidRegrowthFactor)

    -- 树形态返还耗蓝
    if MPIsTalentLearned(3, 16) == 1 then
        percent = percent + 0.2
    end

    -- 治疗之触
    MPDruidHealingTouch[1] = 25 * percent
    MPDruidHealingTouchEffect[1] = 48 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[2] = 55 * percent
    MPDruidHealingTouchEffect[2] = 108 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[3] = 110 * percent
    MPDruidHealingTouchEffect[3] = 230 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[4] = 185 * percent
    MPDruidHealingTouchEffect[4] = 420 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[5] = 270 * percent
    MPDruidHealingTouchEffect[5] = 650 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[6] = 335 * percent
    MPDruidHealingTouchEffect[6] = 840 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[7] = 405 * percent
    MPDruidHealingTouchEffect[7] = 1050 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[8] = 495 * percent
    MPDruidHealingTouchEffect[8] = 1340 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[9] = 600 * percent
    MPDruidHealingTouchEffect[9] = 1630 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[10] = 720 * percent
    MPDruidHealingTouchEffect[10] = 2100 + (MPHealingPower * MPDruidHealingTouchFactor)
    MPDruidHealingTouch[11] = 800 * percent
    MPDruidHealingTouchEffect[11] = 2450 + (MPHealingPower * MPDruidHealingTouchFactor)



    -- 自然赐福 天赋
    local NatureGrace = 1 + MPIsTalentLearned(3, 9) * 0.02

    -- 自然赐福 修正治疗效果
    if NatureGrace > 0 then
        for i = 1, 11 do
            MPDruidRejuvenationEffect[i] = MPDruidRejuvenationEffect[i] * NatureGrace
        end

        for i = 1, 9 do
            MPDruidRegrowthEffect[i] = MPDruidRegrowthEffect[i] * NatureGrace
            MPDruidRegrowthEffect[i] = MPDruidRegrowthEffect[i] * 1.5
        end
    end

    -- 是否点出迅捷治愈
    MPDruidSwiftmend = MPIsTalentLearned(3, 6)

    -- 是否点出生命之树形态
    MPDruidTreeForm = MPIsTalentLearned(3, 16)


    -- -------------------------------------
    -- 熊德特性 --
    -- -------------------------------------

    for i = 1, 9 do
        local _, name, _, id = GetShapeshiftFormInfo(i)
        if name then
            MPCleanString(name)

            if name == "巨熊形态" then
                MPDruidBearShapeshiftID = i
                break
            end
            if name == "Bear Form" then
                MPDruidBearShapeshiftID = i
                break
            end
        end
    end

    -- 获取 野蛮撕咬、槌击、挥击 消耗怒气值
    MPDruidFerociousBitePower = 30 - MPIsTalentLearned(2, 1)
    MPDruidManglePower = 15 - MPIsTalentLearned(2, 1)
    MPDruidSwipePower = 20 - MPIsTalentLearned(2, 1)

    if MPCheckInventoryItemName(18, "Idol of Ferocity") then
        MPDruidManglePower = MPDruidManglePower - 3
        MPDruidSwipePower = MPDruidSwipePower - 3
    end

    -- 狂暴天赋是否存在
    MPDruidBerserk = MPIsTalentLearned(2, 15)
end
