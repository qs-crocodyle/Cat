-- -------------------------------------
-- 乌龟服 - 多线Dot一键宏
-- 发布日期：2025-10-20 （后面根据时间来判断版本）
-- 发布者：妖姬变 - 卡拉赞 - 亚服
-- 有问题游戏里或者kook-德鲁伊频道交流
--
-- 必要条件：SuperWoW
--
--
-- -------------------------------------
--
-- 功能配置：


-- -------------------------------------

function MPMuiltlineDot()

    -- 检测是否有SuperWow模组
    if not SuperWow then
        DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."未加载SuperWow，自动多线Dot功能无效。|r")
        return 
    end

	-- 非战斗中，不施放群体dot
	if not MPInCombat and MPMultiTargetDotSaved.InFight==1 then
		return
	end


    local list = {}
    local count = 0

    -- 主动索敌
    if MPMultiTargetDotSaved.ScanEnemy==1 then
        MPScanEnemy()
    end

    _,count,_,_,list = MPScanNearbyEnemiesCount()

    if count==0 then
        --pirnt("周围没有敌人")
        return
    end

    -- 条件3：目标是不是玩家
    if MPMultiTargetDotSaved.NOPlayer==1 and UnitIsPlayer(key) then
        return
    end


    local _, englishClass = UnitClass("player")

	for key, value in pairs(list) do


        -- 条件1：目标状态正常，未被CC
        if MPMultiTargetDotSaved.NoCC==1 and MPCheckAllowAttack(key) then

        -- 条件2：目标是否在战斗状态
        if MPMultiTargetDotSaved.NoCombat==1 or (UnitAffectingCombat(key) and MPMultiTargetDotSaved.NoCombat==0) then -- 


            -- 全职业打断技能判断
            if englishClass == "PRIEST" then

		        if not MPGetPainDot(key) and MPMultiTargetDotSaved.Pain==1 then
			        CastSpellByName("暗言术：痛", key)
		        end

            elseif englishClass == "WARLOCK" then

		        if not MPGetCurseAgonyDot(key) and MPMultiTargetDotSaved.CurseAgony==1 then
                    if MPMultiTargetDotSaved.CurseEvil==1 and MPWarlockCurseEvil==1 then
                        if MPMultiTargetDotSaved.CurseRecklessness==1 and not MPBuff("鲁莽诅咒","target") then
                            CastSpellByName("鲁莽诅咒", key)
                        elseif MPMultiTargetDotSaved.CurseElements==1 and not MPBuff("元素诅咒","target") then
                            CastSpellByName("元素诅咒", key)
                        elseif MPMultiTargetDotSaved.CurseShadow==1 and not MPBuff("暗影诅咒","target") then
                            CastSpellByName("暗影诅咒", key)
                        else
                            CastSpellByName("痛苦诅咒", key)
                        end
                    else
			            CastSpellByName("痛苦诅咒", key)
                    end
		        end
		        if not MPGetCorruptionDot(key) and MPMultiTargetDotSaved.Corruption==1 then
			        CastSpellByName("腐蚀术", key)
		        end
		        if not MPGetSiphonLifeDot(key) and MPMultiTargetDotSaved.SiphonLife==1 and MPIsDrain() then
			        CastSpellByName("生命虹吸", key)
		        end
		        if not MPGetImmolateDot(key) and MPMultiTargetDotSaved.Immolate==1 and GetTime()-MPImmolateTimer>2 then
                    -- 条件3：目标是否在身后
                    if not UnitXP_SP3 or not UnitXP("behind", key, "player") then
			            CastSpellByName("献祭", key)
                    end
		        end

            elseif englishClass == "DRUID" then

		        if not MPGetMoonfireDot(key) and MPMultiTargetDotSaved.Moonfire==1 then
                    -- 条件3：目标是否在身后
                    if not UnitXP_SP3 or not UnitXP("behind", key, "player") then
			            CastSpellByName("月火术", key)
                    end
		        end
		        if not MPGetInsectSwarmDot(key) and MPMultiTargetDotSaved.InsectSwarm==1 then
			        CastSpellByName("虫群", key)
		        end

            else
                DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."本职业：暂无多线Dot|r")
            end


        end
        end


	end

end


