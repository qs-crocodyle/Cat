if MPPlayerClass ~= "DRUID" then
	DEFAULT_CHAT_FRAME:AddMessage("You are not druid")
    return  -- 终止文件执行
end

DEFAULT_CHAT_FRAME:AddMessage("You are druid")
-- -------------------------------------
-- 乌龟服 - 鸟德一键宏
-- 更新日期：2025-11-04 （后面根据时间来判断版本）
-- 发布者：妖姬变 - 卡拉赞 - 亚服
-- 有问题游戏里或者kook-德鲁伊频道交流
--
-- 可选条件：无
--
-- 说明：
-- 
-- -------------------------------------
--
-- 功能配置：

-- 以下功能开关：1开启 0关闭
local AUTO_Boomie_Use_Trinket = 1				-- 饰品总开关，是否自动使用爆发饰品

local AUTO_Boomie_Trinket_Upper = 1			-- 是否开启上方饰品
local AUTO_Boomie_Trinket_Below = 1			-- 是否开启下方饰品

local AUTO_Boomie_HealthStone = 1				-- 是否自动使用治疗石
local AUTO_Boomie_HealthStone_Value = 0.3		-- 吃治疗石的血线(百分比，默认0.3 即30%)

local AUTO_Boomie_HerbalTea = 1				-- 是否自动使用草药茶
local AUTO_Boomie_HerbalTea_Value = 0.2		-- 吃草药茶的血线(百分比，默认0.2 即20%)

local AUTO_Boomie_Moonfire = 1					-- 是否自动补月火术
local AUTO_Boomie_InsectSwarm = 1				-- 是否自动补虫群
local AUTO_Boomie_FaerieFire = 0				-- 是否自动补精灵之火

local AUTO_Boomie_Target = 0					-- 自动优化目标选择，远程DPS无效

-- -------------------------------------

-- -------------------------------------
-- 全局变量，可以直接调用，不需要函数访问，以提高宏的性能
-- 以下参数请勿手动修改，插件会自动进行变化

-- 德鲁伊月火术的持续时间
MPDruidMoonfireDuration = 18
-- 德鲁伊虫群的持续时间
MPDruidInsectSwarmDuration = 18
-- 德鲁伊月火术的耗蓝
MPDruidMoonfireMana = 375
-- 德鲁伊虫群的耗蓝
MPDruidInsectSwarmMana = 160
-- 德鲁伊愤怒的耗蓝
MPDruidWrathMana = 210
-- 德鲁伊星火术的耗蓝
MPDruidStarfireMana = 340

-- 德鲁伊 触发自然恩赐后 愤怒的耗蓝
MPDruidPowerGiftWrathMana = 44

-- 枭兽姿态的姿态ID
MPDruidBoomieShapeshiftID = 6

-- -------------------------------------

local MHP,DM


local function MPCastWrath()
	if DM>=MPDruidWrathMana then
		CastSpellByName("Wrath")
	else
		CastSpellByName("Wrath(Rank 1)")
	end
end

local function MPCastStarfire()
	if DM>=MPDruidStarfireMana then
		CastSpellByName("Starfire")
	else
		CastSpellByName("Starfire(Rank 1)")
	end
end

local function MPCastMoonfire()
	if MPDruidBoomieSaved.MILevel==0 then

		if DM>2000 then
			CastSpellByName("Moonfire")
		elseif DM>1000 then
			CastSpellByName("Moonfire(Rank 6)")
		else
			CastSpellByName("Moonfire(Rank 2)")
			--print("月火术(Rank 2)")
		end

	elseif MPDruidBoomieSaved.MILevel==1 then
		CastSpellByName("Moonfire(Rank 2)")
	elseif MPDruidBoomieSaved.MILevel==2 then
		CastSpellByName("Moonfire(Rank 6)")
	elseif MPDruidBoomieSaved.MILevel==3 then
		CastSpellByName("Moonfire")
	end
end

local function MPCastInsectSwarm()
	if MPDruidBoomieSaved.MILevel==0 then

		if DM>2000 then
			CastSpellByName("Insect Swarm")
		elseif DM>1000 then
			CastSpellByName("Insect Swarm(Rank 3)")
		else
			CastSpellByName("Insect Swarm(Rank 1)")
			--print("虫群(Rank 1)")
		end

	elseif MPDruidBoomieSaved.MILevel==1 then
		CastSpellByName("Insect Swarm(Rank 1)")
	elseif MPDruidBoomieSaved.MILevel==2 then
		CastSpellByName("Insect Swarm(Rank 3)")
	elseif MPDruidBoomieSaved.MILevel==3 then
		CastSpellByName("Insect Swarm")
	end

	--CastSpellByName("虫群")
end

function MPBoomie()

	MHP = UnitHealth("player")
	DM = MPDruidMana()

	-- 确保在枭兽形态下
	--[[
	if not MPGetShape(MPDruidBoomieShapeshiftID) and MPDruidBoomieSaved.Shapeshift==1 then
		CastShapeshiftForm(MPDruidBoomieShapeshiftID)
	end
	]]
	if MPDruidBoomieSaved.Shapeshift==1 then
		if not MPBuff("Moonkin Form") then
			CastSpellByName("Moonkin Form")
		end
	end

	-- 确认目标的存活和转火
	MPAutoSwitchTarget(MPDruidBoomieSaved.Target, 2)

	if not UnitExists("target") then return end

	-- 在战斗中
	if MPInCombat then

		-- 自动开启饰品
		if GetInventoryItemCooldown("player",13)==0 and MP_Trinket_Upper==1 and MPDruidBoomieSaved.Trinket_Upper==1 then
			UseInventoryItem(13)
		end
		if GetInventoryItemCooldown("player",14)==0 and MP_Trinket_Below==1 and MPDruidBoomieSaved.Trinket_Below==1 then
			UseInventoryItem(14)
		end

		if MPDruidBoomieSaved.Soulspeed==1 and MPIsBossTarget() then
			MPUseItemByName("Juju Flurry")
		end

		-- 血量危险时处理，潜行下不吃药
		local percent = UnitHealth("player") / UnitHealthMax("player") * 100
		if percent<MPDruidBoomieSaved.HealthStone_Value and MPDruidBoomieSaved.HealthStone==1 then
			MPUseItemByName("Major Healthstone")
		end
		if percent<MPDruidBoomieSaved.HerbalTea_Value and MPDruidBoomieSaved.HerbalTea==1 then
			MPUseItemByName("Sugar Tea")
			MPUseItemByName("Nordanar Herbal Tea")
		end

		local percentMana = UnitMana("player") / UnitManaMax("player") * 100
		if percentMana<MPDruidBoomieSaved.HerbalTeaMana_Value and MPDruidBoomieSaved.HerbalTeaMana==1 then
			MPUseItemByName("Sugar Tea")
			MPUseItemByName("Nordanar Herbal Tea")
		end

	end

	if not MPInCombat and MPDruidBoomieSaved.FirstStarfire==1 then
		MPCastStarfire()
		return
	end



	-- 补 精灵之火
	if MPDruidBoomieSaved.FaerieFireBOSS==1 then
		if not MPBuff("Faerie Fire（Feral）","target") and not MPBuff("Faerie Fire","target") and MPDruidBoomieSaved.FaerieFire==1 and MPIsBossTarget() then
			CastSpellByName("Faerie Fire")
		end
	else
		if not MPBuff("Faerie Fire（Feral）","target") and not MPBuff("Faerie Fire","target") and MPDruidBoomieSaved.FaerieFire==1 then
			CastSpellByName("Faerie Fire")
		end
	end


	local dot = false
	if MPDruidBoomieSaved.BOSS==0 then
		dot = true
	else
		if MPIsBossTarget() then
			dot = true
		end
	end

	if dot then

		if MPDruidBoomieSaved.MoonfireInsectSwarm== 1 then
			-- 补 月火术
			if MPDruidBoomieSaved.Moonfire==1 and not MPGetMoonfireDot() then
				MPCastMoonfire() -- 月火术
				return
			end
			-- 补 虫群
			if MPDruidBoomieSaved.InsectSwarm==1 and not MPGetInsectSwarmDot() then
				MPCastInsectSwarm() -- 虫群
				return
			end
		else
			-- 补 虫群
			if MPDruidBoomieSaved.InsectSwarm==1 and not MPGetInsectSwarmDot() then
				MPCastInsectSwarm() -- 虫群
				return
			end

			-- 补 月火术
			if MPDruidBoomieSaved.Moonfire==1 and not MPGetMoonfireDot() then
				MPCastMoonfire() -- 月火术
				return
			end
		end

	end


	-- or MPBuffed("昼至") 

	-- 日月蚀触发，优先

	if MPBuff("日蚀") then
		MPCastWrath() -- 愤怒
		return
	end

	if MPBuff("月蚀") then

		-- 神像舞
		if MPDruidBoomieSaved.Idol_Dance==1 then
			MPUseItemByName(MPDruidBoomieSaved.Idol_Dance_Starfire)
		end

		MPCastStarfire() -- 星火术
		return
	else
		-- 神像舞
		if MPDruidBoomieSaved.Idol_Dance==1 then
			MPUseItemByName(MPDruidBoomieSaved.Idol_Dance_Normal)
		end
	end


	-- 不存在日月蚀

	-- 免费 星火术
	if MPBuff("Clearcasting") and MPBuff("Astral Boon") then
		MPCastStarfire() -- 星火术
		return
	end

	-- 优先最快 星火术
	if MPBuff("Arcane Eclipse") and MPBuff("Astral Boon") then
		MPCastStarfire() -- 星火术
		return
	end

	-- 昼至 -> 无法 月蚀
	if MPBuffed("Natural Solstice") and (MPBuff("Astral Boon") or MPDruidBoomieSaved.EclipseSun==1) then
		MPCastStarfire() -- 星火术
		return
	end

	-- 夜至 -> 无法 日蚀
	if MPBuffed("Arcane Solstic") then
		MPCastWrath() -- 愤怒
		return
	end

	-- 月火术 -> 自然恩赐 -> 愤怒
	if MPBuff("Natural Boon") then
		MPCastWrath() -- 愤怒
	end

	-- 虫群 -> 万物平衡 -> 星火术

	-- 用愤怒填补空档
	MPCastWrath() -- 愤怒

end


