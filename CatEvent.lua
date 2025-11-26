-- 创建一个 Frame 并监听事件
local frame = CreateFrame("Frame")

frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("UI_ERROR_MESSAGE")
frame:RegisterEvent("UNIT_INVENTORY_CHANGED")
frame:RegisterEvent("PLAYER_TARGET_CHANGED")
frame:RegisterEvent("UNIT_ENERGY")
frame:RegisterEvent("PLAYER_DEAD")

frame:RegisterEvent("SPELLCAST_START")
frame:RegisterEvent("SPELLCAST_STOP")
frame:RegisterEvent("SPELLCAST_FAILED")
frame:RegisterEvent("SPELLCAST_INTERRUPTED")

frame:RegisterEvent("PLAYER_REGEN_DISABLED")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
frame:RegisterEvent("PLAYER_ENTER_COMBAT")
frame:RegisterEvent("PLAYER_LEAVE_COMBAT")

frame:RegisterEvent("CHAT_MSG_SPELL_SELF_DAMAGE")
frame:RegisterEvent("CHAT_MSG_COMBAT_SELF_MISSES")
frame:RegisterEvent("CHAT_MSG_COMBAT_SELF_HITS")
frame:RegisterEvent("CHAT_MSG_ADDON")


-- SuperWow专有事件
frame:RegisterEvent("UNIT_CASTEVENT")
frame:RegisterEvent("RAW_COMBATLOG")


UnitXP_SP3 = pcall(UnitXP, "nop", "nop");
SuperWow = false
nampower = false
CatMod = false
CatModVersion = 0
CatModVersionStr = ""
ClientLanguage = GetLocale()  --"zhCN"
textSystemInfo = ""

-- 是否能打背标记变量
local ErrorBehind = true
local ErrorBehindTimer = 0

-- 普攻计时器(主手)
local MainHandBeginTime = 0
local MainHandDuration = 0

-- GCD计时器
local gcdtimer = 0
local isCast = false
local gcdmax = 1.5

-- 回能监测
local OldEnergy = 0
local RestoredEnergyTime=0

-- 自己的GUID
local PLAYER_GUID = 0

-- 周围的guid
local ObjectArray = {}

-- 团队的guid
local PlayerArray = {}
local PlayerArrayOrigin = {}

local function ResetData()
    MPInCombat = false
    isCast = false
    MPAutoAttack = false
    MPAutoAttackLock = false
end

local function BeginHit()

    -- 记录挥击开始时间
    MainHandBeginTime = GetTime()
    -- 记录挥击时的普攻总时长
    MainHandDuration = UnitAttackSpeed("player")

end

function MPPushObject(inGUID)

    if inGUID and not ObjectArray[inGUID] then
        if UnitCanAttack("player", inGUID) and not UnitIsDead(inGUID) then
            ObjectArray[inGUID] = GetTime()
        end
    end

end

local function OnEvent()

    -- 初始化
    if event == "PLAYER_LOGIN" then
        DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Cat Addon["..MPCatAddonVer.."] loaded！ Meow~|r")

        if SUPERWOW_STRING then
            SuperWow = true
            -- 获取并保存自己的GUID
            local a,guid = UnitExists("player")
            PLAYER_GUID = guid
        end

        if type(GetNampowerVersion) == "function" then
            nampower = true
        end
        
        if type(GetCatVersion) == "function" then
            local modString = GetCatVersion()
            local vPos = string.find(modString, "v")
            if vPos then
                CatModVersionStr = string.sub(modString, vPos + 1)
                CatModVersion = MPToNumber(CatModVersionStr)
            else
                CatModVersion = 10
            end
            CatMod = true
        end


        -- 检测模组相关，优化性能，预制
        textSystemInfo = "|cFFAAAAAA - System information - |r\n\n"

        if string.find(TURTLE_WOW_VERSION,"1.18.0") then
            if ClientLanguage == "zhCN" or ClientLanguage == "enUS" then
                textSystemInfo = textSystemInfo .. "Client Language "..ClientLanguage
            else
                textSystemInfo = textSystemInfo .. "Client Language "..ClientLanguage.." |cFFff5c36(not supported)|r"
            end
        else
            textSystemInfo = textSystemInfo .. "Game Version is not 1.18 |cFFff5c36(not supported)|r"
        end

        if SUPERWOW_STRING then
            
            if string.find(SUPERWOW_STRING,"1.5") then
                textSystemInfo = textSystemInfo .. "\nFound |cFF6dff7bSuperWoW module "..SUPERWOW_VERSION.."|r"
            else
                textSystemInfo = textSystemInfo .. "\nFound |CFFFF0000SuperWoW module "..SUPERWOW_VERSION.." (exception)|r"
                DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."|CFFFF3030Found SuperWoW module version exception，some features may not function！|r")
            end
        else
            DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."|CFFFF3030No SuperWoW module found，some features may not function！|r")
        end

        if UnitXP_SP3 then
            local compileTime = UnitXP("version", "coffTimeDateStamp");
            textSystemInfo = textSystemInfo .. "\nFound |cFF6dff7bUnitXP module "..date("%Y-%m-%d", compileTime).."|r"
        else
            DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."|CFFFF3030UnitXP module not found，some features may not function！|r")
        end

        if nampower then
            local major, minor, patch=GetNampowerVersion()
            textSystemInfo = textSystemInfo .. "\nFound |cFF6dff7bnampower module "..major.."."..minor.."."..patch.."|r"
        end
        
        if CatMod then
            textSystemInfo = textSystemInfo .. "\nFound |cFF6dff7bCat module "..CatModVersionStr.."|r"
        end

	    if MPIsAddOnLoaded("MacroPlus") then
		    DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."|CFFFF0000Found old version of MacroPlus，which may cause conflict！|r")
            textSystemInfo = textSystemInfo .. "\nConflict |CFFFF0000MacroPlus Addon|r"
	    end

	    if MPIsAddOnLoaded("CatPaw-Turtle") then
		    DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."|CFFFF0000Found addon CatPaw-Turtle，which may cause conflict！|r")
            textSystemInfo = textSystemInfo .. "\nConflict |CFFFF0000CatPaw-Turtle addon|r"
	    end

        textSystemInfo = textSystemInfo .. "\n"


    elseif event == "ADDON_LOADED" then

        _, MPPlayerClass = UnitClass("player")

        -- 初始化全局存储（如果不存在）
        if MPPublicSaved and MPPublicSaved.DebugWindowDisplay then
            if MPPublicSaved.DebugWindowDisplay==0 then
                CatDebugWindow:Hide()
            else
                CatDebugWindow:Show()
            end
        else
            CatDebugWindow:Show()
        end

        -- 初始化界面相关参数
        MPInitMiniButton()
        MPCatSettingsCloseAll()

    -- 进入游戏世界刷新常量值
    elseif event == "PLAYER_ENTERING_WORLD" then
        -- 刷新角色属性状态值
        MPRefreshInfo()
        ResetData()

    -- 装备变化刷新常量值
    elseif event == "UNIT_INVENTORY_CHANGED" then
        -- 刷新角色属性状态值
        if arg1=="player" then
            MPRefreshInfo()
        end

    -- 目标变化事件
    elseif event == "PLAYER_TARGET_CHANGED" then
        -- 检测目标是否可以流血
        -- MPTargetBleed = MPCanBleed()

        -- 重置当前目标的战斗事件
        if MPInCombat then
            MPInCombatTime = GetTime()
        end

        MPSendCatMsg()

    -- 背面判断
    elseif event == "UI_ERROR_MESSAGE" then
        if arg1=="You must attack from behind" then
            ErrorBehindTimer = GetTime()
            ErrorBehind = false
        end

    -- 进入战斗事件
    elseif event == "PLAYER_REGEN_DISABLED" then

        -- 刷新角色属性状态值
        MPRefreshInfo()

        -- 战斗标记
        MPInCombat = true
        MPInCombatTime = GetTime()

    -- 离开战斗事件
    elseif event == "PLAYER_REGEN_ENABLED" then
        ResetData()

    -- 玩家死亡，重置一些参数
    elseif event == "PLAYER_DEAD" then
        ResetData()

    -- 施法事件处理，读条类，读条也要处理GCD
    elseif event == "SPELLCAST_START" then
        -- GCD时间处理
        isCast = true
        gcdtimer = GetTime()
        gcdmax = 1.5

        if MPPlayerClass=="DRUID" then
            if MPGetShape(MPDruidCatShapeshiftID) then
                gcdmax = 1.0
            end
        elseif MPPlayerClass=="ROGUE" then
            gcdmax = 1.0
        end

    elseif event == "SPELLCAST_STOP" then
        -- GCD时间处理
        if isCast then
            isCast = false
        else

            -- 未读条，应该是瞬发，GCD时间启动
            gcdtimer = GetTime()
            gcdmax = 1.5

            if MPPlayerClass=="DRUID" then
                if MPGetShape(MPDruidCatShapeshiftID) then
                    gcdmax = 1.0
                end
            elseif MPPlayerClass=="ROGUE" then
                gcdmax = 1.0
            end

        end

    elseif event == "SPELLCAST_FAILED" then
        -- GCD时间处理
        if isCast then
            isCast = false
        end

    elseif event == "SPELLCAST_INTERRUPTED" then
        -- GCD时间处理
        if isCast then
            isCast = false
        end

    -- 回能量事件处理
    elseif event == "UNIT_ENERGY" and arg1 == "player" then
        local eMax = UnitManaMax("player")

        -- 防止非能量
        if eMax<150 then

            -- 计算差值
            local eNow = UnitMana("player")
            if eNow-OldEnergy==20 then

                -- 重置回能时钟
                RestoredEnergyTime = GetTime()
                --message(OldEnergy.." -> "..eNow)
            end

        end

    -- 躲避miss等
    elseif event == "CHAT_MSG_COMBAT_SELF_MISSES" then
        --message(arg1)
        --message("----CHAT_MSG_COMBAT_SELF_MISSES----")

        if string.find( arg1, "你发起了攻击.*" ) then
            BeginHit()
        elseif string.find( arg1, "你没有击中.*" ) then
            BeginHit()
        end

    elseif event == "CHAT_MSG_COMBAT_SELF_HITS" then
        --message(arg1)
        --message("----CHAT_MSG_COMBAT_SELF_HITS----")

        if string.find( arg1, "你对.*" ) then
            BeginHit()
        elseif string.find( arg1, "你击中.*" ) then
            BeginHit()
        end


    -- 开启自动攻击的状态处理，未必进入战斗
    elseif event == "PLAYER_ENTER_COMBAT" then
        MPAutoAttack = true
        --message("PLAYER_ENTER_COMBAT")

    elseif event == "PLAYER_LEAVE_COMBAT" then
        MPAutoAttack = false
        --message("PLAYER_LEAVE_COMBAT")


    --[[
    elseif event == "UNIT_COMBAT" then
        if SuperWow then

            --只有SuperWoW才有arg1=guid的效果
            local objectGUID = MPMatchGUID(arg1)
            MPPushObject(objectGUID)

        end
    ]]

    --[[
    elseif event == "CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS" then
        --message(arg1)
        --message("-----------")

    elseif event == "CHAT_MSG_SPELL_AURA_GONE_SELF" then
        --message(arg1)
        --message("-----------")

        ]]
    --[[ 自己受到的诅咒之类
    elseif event == "CHAT_MSG_SPELL_PERIODIC_SELF_DAMAGE" then
        message(arg1)
        message("-----------")
    ]]

    --[[ 队友受到的诅咒之类
    elseif event == "CHAT_MSG_SPELL_PERIODIC_PARTY_DAMAGE" then
        message(arg1)
        message("-----------")
    ]]


    ---------------------------
    -- SuperWoW事件 -----------
    ---------------------------

    -- 施法、攻击事件处理
    elseif event == "UNIT_CASTEVENT" then

        MPPushObject(arg1)
        MPPushObject(arg2)
        
        -- 施法事件监测
        if arg3 == "START" then

            if arg1 == PLAYER_GUID then
                isCast = true
            end

        elseif arg3 == "CAST" then

            -- 仅监控自己放出的技能
            if arg1 == PLAYER_GUID then
                isCast = false
            end

        elseif arg3 == "FAIL"  then
            if arg1 == PLAYER_GUID then
                isCast = false
            end

        end


    elseif event == "CHAT_MSG_ADDON" then

        if arg1=="Cat" then
            MPPushPlayer(arg2, arg3)
        end

        --[[
        if string.find(arg2, 'limit=', 1, true) then
            local limit = string.sub(arg2, 6)
            message( "twt="..limit )
        end
        ]]

    end


end

local interval = 0.05  -- 轮询间隔（秒）
local elapsed = 0
local UIinterval = 0.1  -- 轮询间隔（秒）
local UIelapsed = 0

local RefreshInfo_elapsed = 3
local RefreshInfo_count = 0

local prevX, prevY = 0, 0
-- 角色移动状态（全局）
MPPlayerIsMoving = false

local function EventPollingFunction()

    if RefreshInfo_count<3 then
        RefreshInfo_elapsed = RefreshInfo_elapsed + 0.05
        if RefreshInfo_elapsed >= 5 then
            RefreshInfo_elapsed = 0
            RefreshInfo_count = RefreshInfo_count + 1
            -- 刷新角色属性状态值
            MPRefreshInfo()
        end
    end


    -- 处理自动攻击
    if MPAutoAttackLock then
        if GetTime()-MPAutoAttackLockTimer > 0.2 then
            MPAutoAttackLock = false
        end
    end

    -- 计算角色是否在移动
    local x, y = GetPlayerMapPosition("player")
    if x ~= prevX or y ~= prevY then
        if not MPPlayerIsMoving then
            MPPlayerIsMoving = true
        end
    else
        if MPPlayerIsMoving then
            MPPlayerIsMoving = false
        end
    end
    prevX, prevY = x, y

    MPCatUIMeleeRun()

    OldEnergy = UnitMana("player")
end



local function OnUpdate()
    elapsed = elapsed + arg1
    if elapsed >= interval then
        elapsed = 0  -- 重置计时器
        EventPollingFunction()  -- 调用轮询函数
    end

    UIelapsed = UIelapsed + arg1
    if UIelapsed >= UIinterval then
        UIelapsed = 0  -- 重置计时器

        if type(MPRefreshInfoUI) == "function" then
            MPRefreshInfoUI()
        end
    end

end


-- 设置事件处理函数
frame:SetScript("OnEvent", OnEvent)
frame:SetScript("OnUpdate", OnUpdate)


-- 获取当前回能时间（盗贼、猫德使用）
-- 注：双流血猫德不建议使用
-- return 返回值在0.0-2.0 为有效范围，超过2.0则无效
function MPGetRestoredEnergy()
    local timer = GetTime()-RestoredEnergyTime
    local fullCycles = math.floor(timer / 2)  -- 完整的2秒周期数
    local cyclePos = timer - (fullCycles * 2)  -- 当前周期中的位置
    return cyclePos
end

-- 获取当前技能GCD
-- 适用于瞬发技能，读条技能不适用
-- return 0-1.5 有效范围，超出则GCD已经完成
function MPGetGCD()
    return GetTime()-gcdtimer
end

-- 获取当前技能GCD的剩余时间
function MPGetLeftGCD()
    if MPGetGCD() < MPGCDMax() then
        return MPGCDMax()-MPGetGCD()
    end

    return 0
end

-- 获取当前技能GCD的时长，如：1.5秒 1.0秒
function MPGCDMax()
    return gcdmax
end

-- 获取当前是否在读条
function MPGetCast()
    return isCast
end

-- 获取目标的朝向
-- return 获取成立返回真
function MPCheckBehind(value)

    -- 任意参数，则不进行UnitXP调用，用于特殊情况下，UnitXP无法正常使用下的临时处理
    if not value then
        value=0
    end

    -- 如果UnityXP模组存在，通过模组返回
    if UnitXP_SP3 and value==1 then
        return UnitXP("behind", "player", "target")
    else
        -- 检测异常捕获的方向错误
        if ErrorBehind == false then
            if GetTime() - ErrorBehindTimer > 0.6 then
                ErrorBehind = true
            else
                return false
            end
        end
    end

    return true
end


-- 获取普攻剩余时间（主手）
-- return 返回下一次攻击的剩余时间
function MPGetMainHandLeft()
    local t = GetTime() - MainHandBeginTime
    local left = MainHandDuration - t;

    if left < 0 then
        return 0
    end

    return left
end

-- 获取普攻消耗掉的时间（主手）
function MPGetMainHandTime()
    return GetTime() - MainHandBeginTime
end


-- 搜索身边的敌人数量
-- return 敌人数量
local MPNearEmeny = 0
local MPNearEmenyTimer = 0
local MPMaxCount = 0
local MPNearEmenyList = {}
local MPEmenyExecuteList = {}
local MPEmenyList = {}


function MPScanEnemy()

    -- 未安装SuperWoW
    if not SuperWow then
        return
    end

    local a,targetGUID = UnitExists("target")  -- 保存当前目标GUID

    for i = 1, 8 do
        TargetNearestEnemy(i)
        has,objectGUID = UnitExists("target")
        MPPushObject(objectGUID)
    end

    -- 恢复原始目标
    if targetGUID then
        TargetUnit(targetGUID)
    else
        ClearTarget()
    end

end

function MPScanNearbyEnemiesCount(range)

    range = range or 2.0;

    -- 未安装SuperWoW
    if not SuperWow then
        return 0,0
    end

    --[[ 缓存
    if GetTime()-MPNearEmenyTimer<0.6 then
        return MPNearEmeny,MPMaxCount,MPNearEmenyList,MPEmenyExecuteList,MPEmenyList
    end
    ]]

    local count = 0
    local inMeleeRange
    local a,targetGUID = UnitExists("target")  -- 保存当前目标GUID
    local toRemove = {}  -- 存储待删除的键

    MPMaxCount = 0
    MPNearEmenyList = {}
    MPEmenyExecuteList = {}
    MPEmenyList = {}

    -- 检查自己的目标
    if a then
        MPPushObject(targetGUID)
    end

    --MPScanEnemy()

    --[[ 优化部分A
    local i,has,objectGUID
    for i = 1, 8 do
        TargetNearestEnemy(i)
        local has,objectGUID = UnitExists("target")
        if has and objectGUID and not ObjectArray[objectGUID] then
            MPPushObject(objectGUID)
        end

        TargetNearestEnemy(i)
        local has,objectGUID = UnitExists("target")
        if has and objectGUID and not ObjectArray[objectGUID] then
            MPPushObject(objectGUID)
        end

        TargetNearestEnemy(i)
        local has,objectGUID = UnitExists("target")
        if has and objectGUID and not ObjectArray[objectGUID] then
            MPPushObject(objectGUID)
        end
    end

    -- 优化部分A+
    for i = 1, 18 do
        TargetNearestEnemy()
        has,objectGUID = UnitExists("target")
        --message( i.."="..objectGUID)
        if has then
            MPPushObject(objectGUID)
        end
    end
    ]]
    


    -- 优化部分B


 

    -- 检查团队成员（1-40），仅在团队中时生效
    if GetNumRaidMembers() > 0 then  -- 替代 IsInRaid()
        for i = 1, 40 do
            local unit = "raid" .. i
            if UnitExists(unit) then
                local targetUnit = unit .. "target"
                local r, raidtargetGUID = UnitExists(targetUnit)
                if r then
                    MPPushObject(raidtargetGUID)
                end
            end
        end
    elseif GetNumPartyMembers() > 0 then
        -- 检查小队成员（1-4）
        for i = 1, 4 do
            local unit = "party" .. i
            if UnitExists(unit) then
                local targetUnit = unit .. "target"
                local p, partytargetGUID = UnitExists(targetUnit)
                if p then
                    MPPushObject(partytargetGUID)
                end
            end
        end
    end


    -- 基础部分

    for key, value in pairs(ObjectArray) do
        if GetTime()-value < 60 then
            local t = UnitExists(key)
            if t then
                if UnitCanAttack("player", key) and not UnitIsDead(key) then        -- 这里本可以去掉，但是为了安全防护，暂时留着
                    MPEmenyList[key] = true
                    -- 是否在近战距离
                    if UnitXP_SP3 then
                        inMeleeRange = UnitXP("distanceBetween", "player", key)
                        if inMeleeRange and inMeleeRange<range then
                            count = count + 1
                            MPNearEmenyList[key] = true

                            -- 收集斩杀线近战敌人
                            local percent = UnitHealth(key) / UnitHealthMax(key)
                            if percent < 0.2 then
                                MPEmenyExecuteList[key] = true
                            end
                        end
                    else
                        inMeleeRange = CheckInteractDistance(key, 3)
                        if inMeleeRange then
                            count = count + 1
                            MPNearEmenyList[key] = true

                            -- 收集斩杀线近战敌人
                            local percent = UnitHealth(key) / UnitHealthMax(key)
                            if percent < 0.2 then
                                MPEmenyExecuteList[key] = true
                            end
                        end
                    end
                else
                    table.insert(toRemove, key)
                end
            else
                table.insert(toRemove, key)
            end

        else
            table.insert(toRemove, key)
        end

        MPMaxCount = MPMaxCount + 1
    end

    -- 循环结束后统一删除
    for _, k in ipairs(toRemove) do
        ObjectArray[k] = nil
    end

    --[[
    -- 恢复原始目标
    if targetGUID then
        TargetUnit(targetGUID)
    else
        ClearTarget()
    end
    ]]

    -- 存储计时，用于缓存，优化性能
    MPNearEmenyTimer = GetTime()
    MPNearEmeny = count

    return MPNearEmeny,MPMaxCount,MPNearEmenyList,MPEmenyExecuteList,MPEmenyList  -- 返回近战数量和整体数量，近战列表，斩杀线列表,敌人全列表
end



-- 获取目标与自己是否在近战距离
-- return 真/否
function MPGetTargetDistance(unit,range)

    unit = unit or "target";
    range = range or 2.0
    local inMeleeRange = 0

    -- 对象检测
    if not UnitExists(unit) then
        return false
    end

    -- 是否在近战距离
    if UnitXP_SP3 then
        inMeleeRange = UnitXP("distanceBetween", "player", unit)
        --inMeleeRange = UnitXP("distanceBetween", "player", unit, "meleeAutoAttack")
        if inMeleeRange and inMeleeRange>range then
            return false
        end
    else

        -- 判断近战距离
        if range < 3.0 then
            inMeleeRange = CheckInteractDistance(unit, 3)
            if inMeleeRange then
                return true
            else
                return false
            end
        end
    end

    return true
end



function MPIsAutoAttack()
    return MPAutoAttack
end


function MPSendCatMsg()

    if GetTime()-MPSendCatMsgTimer>60 then

        -- reset time
        MPSendCatMsgTimer = GetTime()

        -- send message
        local name = UnitName("player")

        local inRaid = GetNumRaidMembers() > 0
        local inParty = GetNumPartyMembers() > 0

        SendAddonMessage("Cat", name.." ["..MPCatAddonVer.."]", "GUILD")
        if inRaid then
            -- 当前在团队中（可能是团队或者团队中的小队）
            SendAddonMessage("Cat", name.." ["..MPCatAddonVer.."]", "RAID")
        elseif inParty then
            -- 当前在小队中（但不是团队）
            SendAddonMessage("Cat", name.." ["..MPCatAddonVer.."]", "PARTY")
        else
            -- 单独一人
        end
        --print("cat msg")

    end

end

function MPPushPlayer(inGUID, Origin)

    PlayerArray[inGUID] = GetTime()
    PlayerArrayOrigin[inGUID] = Origin

    local toRemove = {}  -- 存储待删除的键

    for key, value in pairs(PlayerArray) do
        if GetTime()-value > 601 then
            table.insert(toRemove, key)
        end
    end

    for _, k in ipairs(toRemove) do
        PlayerArray[k] = nil
        PlayerArrayOrigin[k] = nil
    end

end

function MPPlayerList()
    local Count = 0
    local PartyCount = 0
    local RaidCount = 0
    local GuildCount = 0
    DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Users installed CAT:")
    for key, value in pairs(PlayerArray) do
        if GetTime()-value <= 600 then
            Count = Count + 1
            if PlayerArrayOrigin[key]=="RAID" then
                DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."|cffFF7D0A"..key.." - "..PlayerArrayOrigin[key])
                RaidCount = RaidCount + 1
            elseif PlayerArrayOrigin[key]=="PARTY" then
                DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."|cffAAAFFF"..key.." - "..PlayerArrayOrigin[key])
                PartyCount = PartyCount + 1
            elseif PlayerArrayOrigin[key]=="GUILD" then
                DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."|cff00FF00"..key.." - "..PlayerArrayOrigin[key])
                GuildCount = GuildCount + 1
            else
                DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor..""..key.." - "..PlayerArrayOrigin[key])
            end
        end
    end

    DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Total: "..Count.."  |cffFF7D0ARaid: "..RaidCount.."|r  |cffAAAFFFParty: "..PartyCount.."|r  |cff00FF00Guild: "..GuildCount)
end