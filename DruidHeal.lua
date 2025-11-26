if MPPlayerClass ~= "DRUID" then
    return  -- 终止文件执行
end

-- -------------------------------------
-- 乌龟服 - 全自动奶德一键宏
-- 更新日期：2025-10-18 （后面根据时间来判断版本）
-- 发布者：妖姬变 - 卡拉赞 - 亚服
-- 有问题游戏里或者kook-德鲁伊频道交流
--
-- 可选条件：SuperWoW
--
-- 说明：
-- 
-- -------------------------------------
-- 功能配置：
-- 注：修改以下配置，需要在游戏中/reload，或者小退让配置生效
-- 
-- 主开关

-- 以下功能开关：1开启 0关闭

local AUTO_DH_Shapeshift = 0                -- 是否自动进入树形态
local AUTO_DH_Swiftmend = 1				    -- 是否自动使用迅捷治愈

local AUTO_DH_HealthStone = 1				-- 是否自动使用治疗石
local AUTO_DH_HealthStone_Value = 0.3		-- 吃治疗石的血线(百分比，默认0.3 即30%)

local AUTO_DH_HerbalTea = 1			    	-- 是否自动使用草药茶
local AUTO_DH_HerbalTea_Value = 0.2		    -- 吃草药茶的血线(百分比，默认0.2 即20%)


-- -------------------------------------
-- 全局变量，可以直接调用，不需要函数访问，以提高宏的性能
-- 以下参数请勿手动修改，插件会自动进行变化

-- 树姿态的姿态ID
MPDruidTreeShapeshiftID = 5

-- 愈合技能的1、3、6、9等级耗蓝
MPDruidRegrowth1 = 96
MPDruidRegrowth3 = 224
MPDruidRegrowth6 = 408
MPDruidRegrowth9 = 704

MPDruidRegrowth = {}
MPDruidRegrowthEffect = {}
MPDruidRegrowthFactor = 0.4

-- 回春术的1、7、11等级耗蓝
MPDruidRejuvenation1 = 25
MPDruidRejuvenation7 = 195
MPDruidRejuvenation11 = 360

MPDruidRejuvenation = {}
MPDruidRejuvenationEffect = {}
MPDruidRejuvenationFactor = 0.8

-- 治疗之触
MPDruidHealingTouch = {}
MPDruidHealingTouchEffect = {}
MPDruidHealingTouchFactor = 0.2

-- 是否点出迅捷治愈天赋
MPDruidSwiftmend = 0

-- 是否点出生命之树形态
MPDruidTreeForm = 0

-- 治疗量
MPDruidTotalHealing = 0

-- -------------------------------------

MPDruidCastHeal = -5
MPDruidCastHealTarget = nil
local MPHealTargetDelay = {}
local MPHealthUnit = nil

function MPDruidAutoHealth()

    -- 愈合正在读条
    if GetTime()-MPDruidCastHeal<3 then

        -- 是否有治疗目标
        if MPHealthUnit and MPDruidHealSaved.Overflow==1 then
            -- 被治疗目标状态
            local target_percent = UnitHealth(MPHealthUnit) / UnitHealthMax(MPHealthUnit) * 100
            if target_percent > MPDruidHealSaved.Begin_Value then
                SpellStopCasting()
            end
        end

        return
    end

    -- 是否需要在树形态下
    --[[
	if MPDruidHealSaved.Shapeshift==1 and MPDruidTreeForm==1 and not MPGetShape(MPDruidTreeShapeshiftID) then
		CastShapeshiftForm(MPDruidTreeShapeshiftID)
	end
    ]]
	if MPDruidHealSaved.Shapeshift==1 and MPDruidTreeForm==1 then
		if not MPBuff("生命之树形态") then
			CastSpellByName("生命之树形态")
		end
	end

	-- 在战斗中
	if MPInCombat then
	    -- 血量危险时处理，潜行下不吃药
	    local percent = UnitHealth("player") / UnitHealthMax("player") * 100
	    if percent<MPDruidHealSaved.HealthStone_Value and MPDruidHealSaved.HealthStone==1 then
		    MPUseItemByName("特效治疗石")
	    end
	    if percent<MPDruidHealSaved.HerbalTea_Value and MPDruidHealSaved.HerbalTea==1 then
		    MPUseItemByName("糖水茶")
		    MPUseItemByName("诺达纳尔草药茶")
	    end
		local percentMana = UnitMana("player") / UnitManaMax("player") * 100
		if percentMana<MPDruidHealSaved.HerbalTeaMana_Value and MPDruidHealSaved.HerbalTeaMana==1 then
			MPUseItemByName("糖水茶")
			MPUseItemByName("诺达纳尔草药茶")
		end
    end

	local GCD = MPGetGCD()

    if GCD<1.3 then
        return
    end

    -- 目标
    if UnitExists("target") and MPDruidHealSaved.TargetFirst==1 then
        if MPDruidHealth("target") then
            return
        end
    end

    -- 目标 的 目标
    if UnitExists("target") and UnitExists("targettarget") and MPDruidHealSaved.TargetTarget==1 then
        if MPDruidHealth("targettarget") then
            return
        end
    end

    -- 自己
    if MPDruidHealSaved.SelfFirst==1 then
        if MPDruidHealth("player") then
            return
        end
    end

    -- 队伍里的其他人
    if MPDruidHealSaved.ScanTeam==1 then

        local sortedMembers = MPGetSortedGroupByHealth()
        for i, member in ipairs(sortedMembers) do
            if MPDruidHealth(member.unit) then
                return
            end
        end

    end
end



function MPDruidHealth(unit)

    if not unit then
        return false
    end

	local DM = MPDruidMana()
    local health = UnitHealth(unit)
    local maxHealth = UnitHealthMax(unit)
    local percentHealth = 0
    local HealthDec = 0
    local XJZY=MPSpellReady("迅捷治愈")

    if UnitIsDeadOrGhost(unit) then
        return false
    end

    if health==0 or maxHealth == 0 then
        -- 离线忽略 死亡忽略
        return false
    end

    -- 敌人
    if UnitCanAttack("player", unit) then
        return false
    end


    percentHealth = health/maxHealth * 100
    HealthDec = maxHealth - health
    --print(string.format("[查询] %s: %d/%d (%f%%)", name, health, maxHealth, percentHealth))

    if MPDruidHealSaved.Begin_Value <= percentHealth then
        return false
    end


    -- 用于防止同一目标多次治疗
    --if MPDruidCastHealTarget == unit then
        local targetName = UnitName(unit)
        MPDruidCastHealTarget = nil
    --end

    if MPHealTargetDelay[targetName] and GetTime()-MPHealTargetDelay[targetName] < 1.2 then
        --print("return "..targetName)
        return false
    else
        --print(targetName)
        --MPHealTargetDelay[targetName] = GetTime()
    end

    --MPDruidCastHealTarget = unit
    -- 危机抢救
    if percentHealth < MPDruidHealSaved.Swiftmend_Value and (MPBuff("愈合",unit) or MPBuff("回春术",unit)) and XJZY and MPDruidSwiftmend==1 and MPDruidHealSaved.Swiftmend==1 then
        MPHealTargetDelay[targetName] = GetTime()
        return MPCastSpellWithoutTarget("迅捷治愈", unit, MPDruidHealSaved.Tip)
    end


    if (MPPlayerIsMoving or MPDruidHealSaved.Regrowth==0) and MPDruidHealSaved.MoveRejuvenation==1 then
        -- 目标是否已经有回春术
        if not MPBuff("回春术",unit) then
            MPHealTargetDelay[targetName] = GetTime()

            if MPDruidRejuvenationEffect[11]<HealthDec or MPDruidHealSaved.Force==1 then
                if DM >= MPDruidRejuvenation[11] then
                    return MPCastSpellWithoutTarget("回春术(等级 11)", unit, MPDruidHealSaved.Tip)
                elseif DM >= MPDruidRejuvenation[9] then
                    return MPCastSpellWithoutTarget("回春术(等级 9)", unit, MPDruidHealSaved.Tip)
                elseif DM >= MPDruidRejuvenation[6] then
                    return MPCastSpellWithoutTarget("回春术(等级 6)", unit, MPDruidHealSaved.Tip)
                elseif DM >= MPDruidRejuvenation[3] then
                    return MPCastSpellWithoutTarget("回春术(等级 3)", unit, MPDruidHealSaved.Tip)
                else
                    return MPCastSpellWithoutTarget("回春术(等级 1)", unit, MPDruidHealSaved.Tip)
                end

            end

            for i = 11, 2, -1 do
                if MPDruidRejuvenationEffect[i] < HealthDec then

                    if DM >= MPDruidRejuvenation[i] then
                        return MPCastSpellWithoutTarget("回春术(等级 "..i..")", unit, MPDruidHealSaved.Tip)
                    else
                        return MPCastSpellWithoutTarget("回春术(等级 1)", unit, MPDruidHealSaved.Tip)
                    end

                end
            end

            return MPCastSpellWithoutTarget("回春术(等级 1)", unit, MPDruidHealSaved.Tip)


        end

    else

        -- 触有开，优先触
        if MPDruidHealSaved.HealingTouch==1 then
            MPHealthUnit = unit

            MPHealTargetDelay[targetName] = GetTime()

            if HealthDec>MPDruidHealingTouchEffect[11] or MPDruidHealSaved.Force==1 then
                if DM >= MPDruidHealingTouch[11] then
                    return MPCastSpellWithoutTarget("治疗之触(等级 11)", unit, MPDruidHealSaved.Tip)
                elseif DM >= MPDruidHealingTouch[8] then
                    return MPCastSpellWithoutTarget("治疗之触(等级 8)", unit, MPDruidHealSaved.Tip)
                elseif DM >= MPDruidHealingTouch[4] then
                    return MPCastSpellWithoutTarget("治疗之触(等级 4)", unit, MPDruidHealSaved.Tip)
                else
                    return MPCastSpellWithoutTarget("治疗之触(等级 1)", unit, MPDruidHealSaved.Tip)
                end
            end

            for i = 11, 2, -1 do
                if MPDruidHealingTouchEffect[i] < HealthDec then

                    if DM >= MPDruidHealingTouch[i] then
                        return MPCastSpellWithoutTarget("治疗之触(等级 "..i..")", unit, MPDruidHealSaved.Tip)
                    else
                        return MPCastSpellWithoutTarget("治疗之触(等级 1)", unit, MPDruidHealSaved.Tip)
                    end

                end
            end

            return MPCastSpellWithoutTarget("治疗之触(等级 1)", unit, MPDruidHealSaved.Tip)

        end



        -- 目标是否已经有愈合
        if not MPBuff("愈合",unit) or (MPDruidHealSaved.RegrowthAgain==1 and MPGetShape(MPDruidTreeShapeshiftID) and percentHealth<=MPDruidHealSaved.RegrowthAgain_Value) then
--        print(HealthDec)
            MPHealthUnit = unit

            MPHealTargetDelay[targetName] = GetTime()

            if HealthDec>MPDruidRegrowthEffect[9] or MPDruidHealSaved.Force==1 then
                if DM >= MPDruidRegrowth[9] then
                    return MPCastSpellWithoutTarget("愈合(等级 9)", unit, MPDruidHealSaved.Tip)
                elseif DM >= MPDruidRegrowth[6] then
                    return MPCastSpellWithoutTarget("愈合(等级 6)", unit, MPDruidHealSaved.Tip)
                elseif DM >= MPDruidRegrowth[3] then
                    return MPCastSpellWithoutTarget("愈合(等级 3)", unit, MPDruidHealSaved.Tip)
                else
                    return MPCastSpellWithoutTarget("愈合(等级 1)", unit, MPDruidHealSaved.Tip)
                end
            end

            for i = 9, 2, -1 do
                if MPDruidRegrowthEffect[i] < HealthDec then

                    if DM >= MPDruidRegrowth[i] then
                        return MPCastSpellWithoutTarget("愈合(等级 "..i..")", unit, MPDruidHealSaved.Tip)
                    else
                        return MPCastSpellWithoutTarget("愈合(等级 1)", unit, MPDruidHealSaved.Tip)
                    end

                end
            end

            return MPCastSpellWithoutTarget("愈合(等级 1)", unit, MPDruidHealSaved.Tip)
        end

    end



    return false
end



-- 获取团队成员并按血量降序排序
function MPGetSortedGroupByHealth()
    local members = MPGetGroupHealthList()
    return MPSortByHealthPercentAsc(members)
end

function MPSortByHealthPercentAsc(members)
    table.sort(members, function(a, b)
        local aPercent = a.health / a.maxHealth
        local bPercent = b.health / b.maxHealth
        return aPercent < bPercent
    end)
    return members
end


function MPGetGroupHealthList()
    local groupMembers = {}
    
    -- 先检查是否在团队（经典旧世团队和队伍互斥）
    local numRaidMembers = GetNumRaidMembers()
    if numRaidMembers > 0 then
        -- 处理团队（最多40人）
        for i = 1, numRaidMembers do
            local unit = "raid" .. i
            if UnitExists(unit) and UnitIsVisible(unit) then
                table.insert(groupMembers, {
                    name = UnitName(unit),
                    health = UnitHealth(unit),
                    maxHealth = UnitHealthMax(unit),
                    unit = unit,
                    isPlayer = UnitIsUnit(unit, "player")
                })
            end
        end
    else
        -- 不在团队，检查是否在队伍
        local numPartyMembers = GetNumPartyMembers()
        
        -- 先添加玩家自己
        table.insert(groupMembers, {
            name = UnitName("player"),
            health = UnitHealth("player"),
            maxHealth = UnitHealthMax("player"),
            unit = "player",
            isPlayer = true
        })
        
        -- 添加队友（如果有）
        if numPartyMembers > 0 then
            for i = 1, numPartyMembers do
                local unit = "party" .. i
                if UnitExists(unit) and UnitIsVisible(unit) then
                    table.insert(groupMembers, {
                        name = UnitName(unit),
                        health = UnitHealth(unit),
                        maxHealth = UnitHealthMax(unit),
                        unit = unit,
                        isPlayer = false
                    })
                end
            end
        end
    end
    
    return groupMembers
end








