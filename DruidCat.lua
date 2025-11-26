if MPPlayerClass ~= "DRUID" then
    return  -- 终止文件执行
end

-- -------------------------------------
-- 乌龟服 - 猫德一键宏
-- 更新日期：2025-11-09 （后面根据时间来判断版本）
-- 发布者：妖姬变 - 卡拉赞 - 亚服
-- 有问题游戏里或者kook-德鲁伊频道交流
--
-- 可选条件：SuperWoW
-- SuperWoW优势1可以更加准确获得扫击、撕扯的持续时间（特别是在团队副本，避免目标身上debuff过多时可能丢失的可能性），可支持多只猫的环境下计算自己的扫击、撕扯
--
-- -------------------------------------
--
-- 功能配置：
-- 注：修改以下配置，需要在游戏中/reload，或者小退让配置生效
-- 
-- 主开关

-- 以下功能开关：1开启 0关闭

local AUTO_Cat_Trinket_Delay = 3			-- 进入战斗后，3秒后才允许使用饰品


-- 进阶配置（非熟练，请勿使用）：


-- -------------------------------------


-- -------------------------------------
-- 全局变量，可以直接调用，不需要函数访问，以提高宏的性能
-- 以下参数请勿手动修改，插件会自动进行变化


-- 德鲁伊爪击所需要的能量值（自动算神像“凶猛神像”+ T2.5三件套效果）
MPDruidClawEnergy = 40
-- 德鲁伊扫击所需要的能量值（自动算神像“凶猛神像”+ T2.5三件套效果）
MPDruidRakeEnergy = 35
-- 德鲁伊撕碎所需要的能量值（自动计算天赋“强化撕碎”+ T2.5三件套效果）
MPDruidShredEnergy = 60

-- 德鲁伊扫击的持续时间（自动算神像“野蛮神像”+ K40老三披风）
MPDruidRakeDuration = 9
-- 德鲁伊撕扯的持续时间（自动算神像“野蛮神像”+ K40老三披风）
MPDruidRipDuration = 12
-- 德鲁伊血袭的持续时间 
MPDruidRavageDuration = 18

-- 德鲁伊变身所需要消耗的蓝量
MPDruidShapeshiftMana = 435

-- 德鲁伊当前自身的蓝量
MPDruidManaValue = 1000

-- 猫姿态的姿态ID
MPDruidCatShapeshiftID = 3

-- 激怒天赋是否点满
MPDruidCatFuror = 0

-- T3.5套装 原始凶猛 层数
MPDruidPrimalFury = 0
-- T3.5套装 爆发 阿莎曼之怒
MPDruidAshamane = 0


-- 天赋系别
MPDruidTalent = 0

-- 猛虎时间
MPMHTimer = 10

-- 双流血AP快照
MPDruidMaxRipAP = 0
MPDruidMaxRakeAP = 0

-- 临时变量 -------------------------------------

local myPower,DM,GCD,GCP,QX,JNSF,THP,MPRake,MPRip,BEHIND,PCD,WS,JLZH

-------------------------------------------------


-- 命令入口
function MPCat(type)


	-- 无参数强制打法类型，则通过配置来决定
	-- 一键宏的技能模式，取值范围(1,2,3)
	if not type then
		type = 1
	else
		if type < 1 or type > 6 then
			DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Cat()传递错误参数，将自动使用默认值！|r")
			type = 1
		end
	end

	-- 存储变量转化 --

	------------------

	myPower = UnitMana("player")
	DM = MPDruidMana()
	GCD = MPGetGCD()
	GCP = GetComboPoints("target")
	QX = MPBuff("潜行")
	JNSF = MPGetOmen()
	BEHIND = MPCheckBehind(MPDruidCatSaved.UnitXP)
	WS = MPSpellReady("畏缩")
	JLZH = MPSpellReady("精灵之火（野性）")

	-- 确保在豹子形态下
	if not MPGetShape(MPDruidCatShapeshiftID) and MPDruidCatSaved.Shapeshift==1 then
		CastShapeshiftForm(MPDruidCatShapeshiftID)
		return
	end

	--[[
	if MPDruidCatSaved.Shapeshift==1 then
		if not MPBuff("猎豹形态") then
			CastSpellByName("猎豹形态")
		end
	end
	]]

	-- 在潜行状态
	if QX and MPDruidCatSaved.Prowl==1 then

		if MPBuff("放逐术", "target") then
			return
		end

		MPStopAttack()

		-- 潜行时，可以预先开启猛虎之怒
		if (not MPMHTimer or GetTime()-MPMHTimer>10) and myPower>=80 and MPDruidCatSaved.TigerFury==1 then
			CastSpellByName("猛虎之怒")
			MPMHTimer=GetTime()
		end

		if MPTargetBleed then
			-- 目标可流血用突袭
			CastSpellByName("突袭")
			return
		else
			-- 目标不可流血就毁灭
			CastSpellByName("毁灭")
			return
		end

		-- 潜行下，无需后续流程
		return

	end

	-- 确认目标的存活和转火
	MPAutoSwitchTarget(MPDruidCatSaved.Target)

	-- 开启自动攻击
	MPStartAttack()


	if MPBuff("放逐术", "target") then
		return
	end


	-- 在战斗中
	if MPInCombat then

		if MPDruidCatSaved.Ashamane==1 then
			if GCP>=(25-MPDruidPrimalFury-2) and MPDruidPrimalFury>=20 then
				-- 自动开启饰品
				if GetInventoryItemCooldown("player",13)==0 and MP_Trinket_Upper==1 and MPGetTargetDistance() and MPDruidCatSaved.Trinket_Upper==1 and MPIsBossTarget() then
					UseInventoryItem(13)
				end
				if GetInventoryItemCooldown("player",14)==0 and MP_Trinket_Below==1 and MPGetTargetDistance() and MPDruidCatSaved.Trinket_Below==1 and MPIsBossTarget() then
					UseInventoryItem(14)
				end
				if MPDruidCatSaved.Soulspeed==1 and MPIsBossTarget() then
					MPUseItemByName("魂能之速")
				end
			end
		else
			-- 自动开启饰品
			if GetInventoryItemCooldown("player",13)==0 and MP_Trinket_Upper==1 and GetTime()-MPInCombatTime>AUTO_Cat_Trinket_Delay and MPGetTargetDistance() and MPDruidCatSaved.Trinket_Upper==1 then
				UseInventoryItem(13)
			end
			if GetInventoryItemCooldown("player",14)==0 and MP_Trinket_Below==1 and GetTime()-MPInCombatTime>AUTO_Cat_Trinket_Delay and MPGetTargetDistance() and MPDruidCatSaved.Trinket_Below==1 then
				UseInventoryItem(14)
			end
			if MPDruidCatSaved.Soulspeed==1 and MPIsBossTarget() then
				MPUseItemByName("魂能之速")
			end
		end

		-- 血量危险时处理
		local percent = UnitHealth("player") / UnitHealthMax("player") * 100

		if percent<MPDruidCatSaved.Barkskin_Value and MPDruidCatSaved.Barkskin==1 and MPGetShape(MPDruidCatShapeshiftID) then
			CastSpellByName("树皮术（野性）")
		end
		if percent<MPDruidCatSaved.HealthStone_Value and MPDruidCatSaved.HealthStone==1 then
			MPUseItemByName("特效治疗石")
		end
		if percent<MPDruidCatSaved.HerbalTea_Value and MPDruidCatSaved.HerbalTea==1 then
			MPUseItemByName("糖水茶")
			MPUseItemByName("诺达纳尔草药茶")
		end
	end

	-- 非BOSS 使用背刺流
	if MPDruidCatSaved.BOSS==1 and not MPIsBossTarget() then
		type = 2
	end

	if type == 2 then
		MPCatBackstab()			-- 背刺流
	elseif type == 3 then
		if MPTargetBleed then	-- 目标可流血
			MPCatBleedTest()
		else					-- 目标不可流血
			MPCatBackstab()
		end
	else
		if MPTargetBleed then	-- 目标可流血
			MPCatBleed()
		else					-- 目标不可流血
			MPCatBackstab()
		end
	end


	-- 神像舞
	MPCatIdolDance()


	-- 远距离补精灵之火
	MPFaerieFire()

end


function MPCatIdolDance()
	-- 检测开关，同时交互交互界面的安全检测
	if MPDruidCatSaved.Idol_Dance==1 and not MPCheckUIStatus() then
		-- 几星切换神像，根据撕咬的星数来决定
		if GCP>=MPDruidCatSaved.Idol_Dance_Point then
			if GCD<0.3 then
				MPUseItemByName(MPDruidCatSaved.Idol_Dance_High)
			end
		else
			if GCD<0.3 then
				MPUseItemByName(MPDruidCatSaved.Idol_Dance_Low)
			end
		end
	end
end


-- 德鲁伊切换目标神像事件
function MPDruidSwapIdol(value)

	value = value or 0

	-- 开关检测
	if MPDruidCatSaved.Target_Swap_Idol == 0 then
		return
	end

	--[[
	-- 非德鲁伊，则无效执行
	local _, class = UnitClass("player")
	if class ~= "DRUID" then
		return
	end
	]]

	-- 天赋检测，野性
	if MPDruidTalent ~= 2 then
		return
	end



	-- 目标类型
	if not UnitExists("target") then
		return
	end

	if MPCheckUIStatus() then
		return
	end


	if value==0 then

		-- 熊形态下，神像固定
		if MPGetShape(MPDruidBearShapeshiftID) then
			MPUseItemByName(MPDruidCatSaved.Target_Swap_Idol_Bear)
			return
		elseif MPGetShape(MPDruidCatShapeshiftID) then
			-- 流血状态，且没有打开银行等窗口
			if MPTargetBleed then
				MPUseItemByName(MPDruidCatSaved.Target_Swap_Idol_Bleed)
			else
				MPUseItemByName(MPDruidCatSaved.Target_Swap_Idol_Shred)
			end
		end

	-- 强制熊
	elseif value==1 then

		MPUseItemByName(MPDruidCatSaved.Target_Swap_Idol_Bear)
		return

	-- 强制猫德
	elseif value==2 then
		-- 流血状态，且没有打开银行等窗口
		if MPTargetBleed then
			MPUseItemByName(MPDruidCatSaved.Target_Swap_Idol_Bleed)
		else
			MPUseItemByName(MPDruidCatSaved.Target_Swap_Idol_Shred)
		end
	end

end


-- 中间距离的精灵火
function MPFaerieFire()

	-- 先检查目标是否存在
	local hasTarget = UnitExists("target")
	if not hasTarget then
		return
	end

	-- 是不是敌人
    if not UnitCanAttack("player", "target") then
        return
    end

	-- 自己在战斗中，目标也在战斗中
	if MPInCombat and UnitAffectingCombat("target") then
		-- 不在近战范围
		if not MPGetTargetDistance("target",6) and MPIsFaerieFire() then
			CastSpellByName("精灵之火（野性）")
		end
	end

end


-- 参数，饰品位置：13 上，14 下，默认上
function MPCastShortBlade(slot, trinket)

	slot = slot or 13
	trinket = trinket or "破盾护符"

	local tex=GetInventoryItemTexture("player", slot)
	if tex=="Interface\\Icons\\Inv_weapon_shortblade_23" then

		local begin,dru = GetInventoryItemCooldown("player",slot)
		-- 装备了镰刀
		if begin==0 then
			-- 已经冷却
			UseInventoryItem(slot)
		end

		if (dru-(GetTime()-begin)) > 1 then
			MPEquipItemByName(trinket, slot)
		end
	end

end


-- 爪击处理
local function MPCastClaw()

	if UnitExists("target") then
		local n = UnitExists("targettarget")
		if n and n==UnitName("player") then
			MPCastWithNampower("爪击")
		else
			if myPower>70 then
				MPCastWithNampower("爪击")
			end
			if JNSF and myPower>=60 then
				MPCastWithNampower("爪击")
			end
		end
	end

end


-- 是否满足终结技条件
-- 阿莎曼之怒的星优先于配置星
local function AllowFerocious(Bite)

	if MPDruidCatSaved.Ashamane==1 then
		local last = 25-MPDruidPrimalFury
		if last < 5 then
			if GCP>=last then
				return true
			end
		end
	end

	if GCP>=Bite then
		return true
	end

	return false
end






-- 背刺猫攻击流程
function MPCatBackstab()
	PCD = MPGetRestoredEnergy()

	if MPDruidCatSaved.TigerFury==1 then
		if MPDruidCatSaved.Shapeshift==0 then
			-- 走地猫的开启猛虎优化
			if (not MPMHTimer or GetTime()-MPMHTimer>18) and myPower>=30 then
				MPCastWithNampower("猛虎之怒")
				MPMHTimer=GetTime()
			end
		else
			-- 变身猫的猛虎策略
			if (not MPMHTimer or GetTime()-MPMHTimer>18) and myPower>=30 then
				MPCastWithNampower("猛虎之怒")
				MPMHTimer=GetTime()
			elseif (not MPMHTimer or GetTime()-MPMHTimer>16) and myPower>=60 then
				MPCastWithNampower("猛虎之怒")
				MPMHTimer=GetTime()
			end
		end
	end

	if AllowFerocious(MPDruidCatSaved.ShredFerocious_Bite) and myPower<MPDruidCatSaved.ShredModeShapeshift and JNSF then
		MPCastWithNampower("凶猛撕咬")
		return
	end

	-- 清晰预兆触发时，根据正反面选择撕碎/爪击
	if JNSF then
		if BEHIND then
			MPCastWithNampower("撕碎")
			return
		else
			MPCastClaw()
			return
		end
	end

	-- 仇恨高的时候畏缩
	-- 仇恨高于90
	if MPDruidCatSaved.Cower==1 and WS and myPower>=20 and MPGetHatredFromTWT()>=90 then
		MPCastWithNampower("畏缩")
		return
	end

	-- 无清晰预兆，再撕咬
	if AllowFerocious(MPDruidCatSaved.ShredFerocious_Bite) and myPower<MPDruidCatSaved.ShredFerocious_Value and not JNSF then
		MPCastWithNampower("凶猛撕咬")
		return
	end


	if GetTime()-MPMHTimer>9 then
		if MPDruidCatSaved.Shapeshift==1 and DM>=MPDruidShapeshiftMana and GCD>0.9 and not MPBuff("狂暴") then
			if myPower<MPDruidCatSaved.ShredModeShapeshift then
				MPCastWithNampower("重整")
				MPMHTimer=0
				return
			end

			if GetTime()-MPMHTimer>15 and myPower<35 then
				MPCastWithNampower("重整")
				MPMHTimer=0
				return
			end
		end
	else
		-- 空挡仇恨高于85
		if MPDruidCatSaved.Cower==1 and WS and myPower>=20 and MPGetHatredFromTWT()>=85 then
			MPCastWithNampower("畏缩")
			return
		end

		-- 空挡时补精灵之火
		if MPDruidCatSaved.FaerieFire==1 and MPIsFaerieFire() then
			if MPGetShape(MPDruidCatShapeshiftID) and MPInCombat and MPGetTargetDistance() and not JNSF and JLZH then
				if myPower<=20 then
					MPCastWithNampower("精灵之火（野性）")
				end
			end
		end
	end

	-- 根据正反面撕碎/爪击填充空挡
	if BEHIND then
		MPCastWithNampower("撕碎")
		return
	else
		MPCastWithNampower("爪击")
		return
	end

end













-- 流血猫攻击流程
function MPCatBleed()

	local BeginShapeshift = 8

	THP = UnitHealth("target")
	MPRake = MPGetRakeDot()
	MPRip = MPGetRipDot()
	MPRavage = MPGetRavageDot()
	local _,guid = UnitExists("target")


	if MPDruidCatSaved.TigerFury==1 then

		if MPDruidCatSaved.Shapeshift==0 then
			-- 走地猫的开启猛虎优化
			if (not MPMHTimer or GetTime()-MPMHTimer>18) and myPower>=30 then
				CastSpellByName("猛虎之怒")
				MPMHTimer=GetTime()
			end
		else
			-- 变身猫的猛虎策略
			if (not MPMHTimer or GetTime()-MPMHTimer>17) and myPower>=30 then
				CastSpellByName("猛虎之怒")
				MPMHTimer=GetTime()
			end
		end
	end


	-- 补撕扯
	if not MPRip and GCP>=5 and THP>MPDruidCatSaved.OutHPRip and (myPower>=30 or JNSF) then
		MPCastWithNampower("撕扯")
		return
	end

	if AllowFerocious(MPDruidCatSaved.Ferocious_Bite) and myPower<MPDruidCatSaved.BleedModeShapeshift and JNSF and MPRip then
		MPCastWithNampower("凶猛撕咬")
		return
	end

	if JNSF and BEHIND then
		MPCastWithNampower("撕碎")
		return
	end

	-- 补扫击
	if not MPRake and not AllowFerocious(MPDruidCatSaved.Ferocious_Bite) then 
		MPCastWithNampower("扫击")
		return
	end

	-- 仇恨高的时候畏缩
	-- 仇恨高于90
	if MPDruidCatSaved.Cower==1 and WS and MPGetHatredFromTWT()>=90 then
		MPCastWithNampower("畏缩")
		return
	end

	-- 撕咬
	if AllowFerocious(MPDruidCatSaved.Ferocious_Bite) and myPower<MPDruidCatSaved.Ferocious_Value and MPRip then
		MPCastWithNampower("凶猛撕咬")
		return
	end
	

	if GetTime()-MPMHTimer>BeginShapeshift then

		-- 变身基本条件
		if MPDruidCatSaved.Shapeshift==1 and not MPBuff("狂暴") and GCD>0.9 then

			if AllowFerocious(MPDruidCatSaved.Ferocious_Bite) then
				if myPower<15 then
					MPCastWithNampower("重整")
					MPMHTimer=0
					return
				end
			else
				if myPower<MPDruidCatSaved.BleedModeShapeshift then
					MPCastWithNampower("重整")
					MPMHTimer=0
					return
				end

				if GetTime()-MPMHTimer>15 and myPower<35 then
					MPCastWithNampower("重整")
					MPMHTimer=0
					return
				end
			end
		end

	end

	-- 补充畏缩
	if MPDruidCatSaved.Cower==1 and WS and MPGetHatredFromTWT()>=85 then
		MPCastWithNampower("畏缩")
		return
	end

	-- 允许精灵之火
	if MPDruidCatSaved.FaerieFire==1 and MPIsFaerieFire() then


		-- 必要条件
		if MPGetTargetDistance() and MPGetShape(MPDruidCatShapeshiftID) and MPInCombat and not JNSF and JLZH then

			if myPower<15 then
				MPCastWithNampower("精灵之火（野性）")
				return
			end

			if myPower<(MPDruidClawEnergy-20) and GCP<MPDruidCatSaved.Ferocious_Bite then
				MPCastWithNampower("精灵之火（野性）")
				return
			end

		end

	end

	-- 基础技能
	if MPDruidCatSaved.Style==1 then

		-- 爪击流
		MPCastWithNampower("爪击")
		return

	elseif MPDruidCatSaved.Style==2 then

		-- 均衡
		if BEHIND then
			if myPower>=MPDruidShredEnergy then
				MPCastWithNampower("撕碎")
			else
				MPCastWithNampower("爪击")
			end
			return
		else
			MPCastWithNampower("爪击")
			return
		end

	else

		-- 撕碎流
		if BEHIND then
			MPCastWithNampower("撕碎")
			return
		else
			MPCastClaw()
			return
		end

	end

end






-- 测试流血猫攻击流程
function MPCatBleedTest()

	local BeginShapeshift = 8

	THP = UnitHealth("target")
	MPRake = MPGetRakeDot()
	MPRip = MPGetRipDot()
	MPRavage = MPGetRavageDot()
	local _,guid = UnitExists("target")


	if MPDruidCatSaved.TigerFury==1 then

		-- 变身猫的猛虎策略
		if (not MPMHTimer or GetTime()-MPMHTimer>17) then
			MPCastWithNampower("猛虎之怒")
		end
	end


	-- 补撕扯
	--[[
	if not MPRip then
		if GetInventoryItemCooldown("player",13)==0 and MP_Trinket_Upper==1 and MPGetTargetDistance() then
			UseInventoryItem(13)
		end
		if GetInventoryItemCooldown("player",14)==0 and MP_Trinket_Below==1 and MPGetTargetDistance() then
			UseInventoryItem(14)
		end
	end
	]]
	if not MPRip and GCP>=5 and THP>MPDruidCatSaved.OutHPRip and (myPower>=30 or JNSF) then
		MPCastWithNampower("撕扯")
		return
	end

	--[[
	if MPDruidCatSaved.Ashamane==1 then
		if MPBuff("阿莎曼之怒") and MPBuff("屠龙者的纹章") then
			if MPGetAP()>(MPDruidMaxRipAP+500) and GCP>=5 and THP>MPDruidCatSaved.OutHPRip and (myPower>=30 or JNSF) and THP>200000 then
				MPCastWithNampower("撕扯")
				return
			end
		end
	end
	]]

	if AllowFerocious(MPDruidCatSaved.Ferocious_Bite) and myPower<MPDruidCatSaved.BleedModeShapeshift and JNSF and MPRip then
		MPCastWithNampower("凶猛撕咬")
		return
	end

	if JNSF and BEHIND then
		MPCastWithNampower("撕碎")
		return
	end

	-- 补扫击
	if not MPRake and GCP<MPDruidCatSaved.Ferocious_Bite then 
		MPCastWithNampower("扫击")
		return
	end

	-- 仇恨高的时候畏缩
	-- 仇恨高于90
	if MPDruidCatSaved.Cower==1 and WS and MPGetHatredFromTWT()>=90 then
		MPCastWithNampower("畏缩")
		return
	end

	-- 撕咬
	if AllowFerocious(MPDruidCatSaved.Ferocious_Bite) and myPower<MPDruidCatSaved.Ferocious_Value and MPRip then
		MPCastWithNampower("凶猛撕咬")
		return
	end
	
	-- 变身基本条件
	if MPDruidCatSaved.Shapeshift==1 then --and not MPBuff("狂暴") 

		if GetTime()-MPMHTimer>15 and myPower<30 then

			MPCastWithNampower("重整")
			return

		elseif GetTime()-MPMHTimer>8 then

			if AllowFerocious(MPDruidCatSaved.Ferocious_Bite) then
				if myPower<15 then
					MPCastWithNampower("重整")
					return
				end
			else
				if myPower<MPDruidCatSaved.BleedModeShapeshift then
					MPCastWithNampower("重整")
					return
				end
			end

		--[[
		elseif GetTime()-MPMHTimer>1 and myPower<15 and not JNSF then

			MPCastWithNampower("重整")
			return
		]]
		end



		if GetTime()-MPMHTimer<=8 then

			-- 变身保护期

			if MPDruidCatSaved.Cower==1 and WS and MPGetHatredFromTWT()>=85 then
				MPCastWithNampower("畏缩")
				return
			end

			-- 允许精灵之火
			if MPDruidCatSaved.FaerieFire==1 and MPIsFaerieFire() then

				-- 必要条件
				if MPGetTargetDistance() and MPGetShape(MPDruidCatShapeshiftID) and MPInCombat and not JNSF and JLZH then

					if myPower<35 then
						MPCastWithNampower("精灵之火（野性）")
						return
					end

				end

			end

		end

	end




	-- 基础技能
	if MPDruidCatSaved.Style==1 then

		-- 爪击流
		MPCastWithNampower("爪击")
		return

	elseif MPDruidCatSaved.Style==2 then

		-- 均衡
		if BEHIND then
			if myPower>=MPDruidShredEnergy then
				MPCastWithNampower("撕碎")
			else
				MPCastWithNampower("爪击")
			end
			return
		else
			MPCastWithNampower("爪击")
			return
		end

	else

		-- 撕碎流
		if BEHIND then
			if myPower>=41 then
				MPCastWithNampower("撕碎")
				return
			end
		else
			MPCastClaw()
			return
		end

	end

end

