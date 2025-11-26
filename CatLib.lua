_G = getfenv()

-- Accessibility switch: 1 on, 0 off
CAT_SHOW_CHANGES = 0 -- Whether to display the prompt information of energy consumption/mana consumption changes when switching equipment/talent. It is recommended to turn it off when using the idol dance to avoid information overload caused by the idol change.

-- Global parameters

-- race
MPPlayerRace = nil

-- occupation
_, MPPlayerClass = UnitClass("player")

-- Whether to carry explosive accessories
MP_Trinket_Upper = 0 -- above the trinket
MP_Trinket_Below = 0 -- below the trinket

-- Whether the target can bleed, this value has been dynamically adjusted through the target switching event
MPTargetBleed = true

--Enter combat/combat time
MPInCombat = false
MPInCombatTime = 0

-- Start automatic attack
MPAutoAttack = false
MPAutoAttackLock = false
MPAutoAttackLockTimer = 0

--Character healing amount
MPHealingPower = 0
--Character haste
MPHasteRating = 0

-- Prompt message
MPTipsColor = "|cFF9264cdCat Tip:|r |cFFc3a7e2"

-- version
MPCatAddonVer = "2025-11-09"

-- debugging
MPCatDebug=0

MPSendCatMsgTimer = 0

if not MPPublicSaved then
    MPPublicSaved = {}
end


function MPMsg(str)

	if MPCatDebug==0 then
		return
	end

	DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."["..string.format("%.2f",GetTime()).."] |r "..str)
end

--Start automatic attack
function MPStartAttack()

	--[[

	for A=1,172 do
		if IsAttackAction(A) then
			if not IsCurrentAction(A) then
				UseAction(A)
				return
			end
		end
	end
	]]


	--AttackTarget()
	--if ( not PlayerFrame.inCombat ) and UnitExists("target") then CastSpellByName("attack") end


	if not MPAutoAttack and not MPAutoAttackLock then
		--MPAutoAttack = true
		MPAutoAttackLock = true
		MPAutoAttackLockTimer = GetTime()
		AttackTarget()
	end

	--[[
	if _G["PlayerFrame"] ~= nil then
		if not PlayerFrame.inCombat then CastSpellByName("Attack") end
	else
	end
	]]

end


--If the target is dead or does not exist, automatically switch the target
function MPAutoSwitchTarget(value, type)
	value = value or 0
	type = type or 1 -- 1=Melee 2=Ranged
	local isClear = 0

	if value==0 then
		return
	end


	-- Whether the target exists
	if not UnitExists("target") then
		isClear = 1
	else

		-- Whether the target is beyond melee range
		if type==1 and UnitExists("target") and not MPGetTargetDistance() then
			if MPScanNearbyEnemiesCount() > 0 then
				isClear = 1
			end
		end

		-- UnitXP exists, adding a mechanism
		if type==1 and UnitXP_SP3 and UnitExists("target") then
			--The target is behind you
			if UnitXP("behind", "target", "player") then
				isClear = 1
			end
		end

		--The target is in a special state
		if not MPCheckAllowAttack("target") then
			isClear = 1
		end

		-- Whether the target can be attacked
		if not UnitCanAttack("player", "target") then
			ClearTarget()
			isClear = 1
		end

		-- Whether the target is dead
		if UnitIsDeadOrGhost("target") then
			ClearTarget()
			isClear = 1
		end

	end



    -- If the current target does not exist/is dead/cannot be attacked
    if isClear==1 then
		TargetNearestEnemy()
    end

	--MPStartAttack() -- Start automatic attack
end



--Stop automatic attacks
function MPStopAttack()

	if MPIsAutoAttack() then
		CastSpellByName("Attack")
	end

end




-- (#obsolete#) Get object buff
-- buffname name (accurate judgment, case-sensitive), unit object type
-- return Get true and return true

local CatPlusTooltip = CreateFrame("GameTooltip", "CatPlusTooltip", UIParent, "GameTooltipTemplate")


function MPBuffed(buffname, unit)
	CatPlusTooltip:SetOwner(UIParent, "ANCHOR_NONE");
	if (not buffname) then
		return;
	end;
	if (not unit) then
		unit="player";
	end;
	if string.lower(unit) == "mainhand" then
		CatPlusTooltip:ClearLines();
		CatPlusTooltip:SetInventoryItem("player",GetInventorySlotInfo("MainHandSlot"));
		for i = 1,CatPlusTooltip:NumLines() do
			if getglobal("CatPlusTooltipTextLeft"..i):GetText() == buffname then
				return true
			end;
		end
		return false
	end
	if string.lower(unit) == "offhand" then
		CatPlusTooltip:ClearLines();
		CatPlusTooltip:SetInventoryItem("player",GetInventorySlotInfo("SecondaryHandSlot"));
		for i=1,CatPlusTooltip:NumLines() do
			if getglobal("CatPlusTooltipTextLeft"..i):GetText() == buffname then
				return true
			end;
		end
		return false
	end
  local i = 1;
  while UnitBuff(unit, i) do
		CatPlusTooltip:ClearLines();
		CatPlusTooltip:SetUnitBuff(unit,i);
    if CatPlusTooltipTextLeft1:GetText() == buffname then
      return true,i
    end;
    i = i + 1;
  end;
  local i = 1;
  while UnitDebuff(unit, i) do
		CatPlusTooltip:ClearLines();
		CatPlusTooltip:SetUnitDebuff(unit,i);
    if CatPlusTooltipTextLeft1:GetText() == buffname then
      return true, i
    end;
    i = i + 1;
  end;
end



function MPPlayerBuffNameByIndex(index)
    CatPlusTooltip:SetOwner(UIParent, "ANCHOR_NONE");
    CatPlusTooltip:SetPlayerBuff(index);
    local buffName = CatPlusTooltipTextLeft1:GetText();
    CatPlusTooltip:Hide();

	if buffName then
		return true, buffName
	end

	return false, "BUFF not found"
end

-- internal call
function MPGetBuffNameByIndex(unit, index)
	if UnitBuff(unit, index) then
		CatPlusTooltip:SetOwner(UIParent, "ANCHOR_NONE");
		CatPlusTooltip:SetUnitBuff(unit, index);
		local buffName = CatPlusTooltipTextLeft1:GetText();
		CatPlusTooltip:Hide();

		if buffName then
			return true, buffName
		end
	end

	return false, "BUFF not found"
end

-- internal call
function MPGetDebuffNameByIndex(unit, index)
	if UnitDebuff(unit, index) then
		CatPlusTooltip:SetOwner(UIParent, "ANCHOR_NONE");
		CatPlusTooltip:SetUnitDebuff(unit, index);
		local buffName = CatPlusTooltipTextLeft1:GetText();
		CatPlusTooltip:Hide();

		if buffName then
			return true, buffName
		end
	end

	return false, "BUFF not found"
end





-- Find Aura (BUFF or DEBUFF) and return (found, index)
-- @param targetName: The name of the Aura to look for (e.g. "Power Word: Shield", "Poison")
-- @param unit: target unit (default is "player")
-- Support SuperWoW
function MPBuff(buffName, unit)
	unit = unit or "player"; -- checks the player himself by default
	local maxIndex = 32;

	if unit == "player" then
		--Scan buff bits
		local count = 0
		for i = 0, maxIndex do
			-- Attempt to access buff via index
			local found, name = MPPlayerBuffNameByIndex(i)
			if not found then
				break
			end

			--message(name)
			count = count+1

			-- Find the buff and give it the correct name
			if name==buffName then
				return true,i
			end
		end

	else
		--Scan debuff bits
		for i = 1, maxIndex do
			-- Attempt to access buff via index
			local found, name = MPGetDebuffNameByIndex(unit,i)
			if not found then
				break
			end

			-- Find the buff and give it the correct name
			if name==buffName then
				return true,i
			end
		end

		--Scan buff bits
		for i = 1, maxIndex do
			-- Attempt to access buff via index
			local found, name = MPGetBuffNameByIndex(unit,i)
			if not found then
				break
			end

			-- Find the buff and give it the correct name
			if name==buffName then
				return true,i
			end
		end

	end

    return false, -1 -- not found
end

-- Cancel the buff on yourself
-- @param buffName: The name of the buff to be canceled (such as "Mark of the Wild", "Restoration")
function MPCancelBuffByName(buffName, unit)
	unit = unit or "player"; -- checks the player himself by default
	local f, i = MPBuff(buffName, unit)
	if f then
		CancelPlayerBuff(i)
	end
end

-- Get the number of buff layers
function MPGetBuffLevel(buffName, unit)
	unit = unit or "player"; -- checks the player himself by default

	local f, i = MPBuff(buffName, unit)
	if not f then
		return 0
	end

	local bufft,bufflevel = UnitBuff(unit,i)

	if bufft then
		return bufflevel
	end

end

-- Get the number of debuff layers
function MPGetDebuffLevel(buffName, unit)
	unit = unit or "player"; -- checks the player himself by default

	local f, i = MPBuff(buffName, unit)
	if not f then
		return 0
	end

	bufft,bufflevel = UnitDebuff(unit,i)

	if bufft then
		return bufflevel
	end

end

function MPBuffFromTex(buffIcon, unit)
	unit = unit or "player"; -- checks the player himself by default

	for i = 1, 32 do
		bufft,bufflevel = UnitBuff(unit,i)
		if bufft and bufft==buffIcon then
			return true
		end
	end

	for i = 1, 64 do
		bufft,bufflevel = UnitDebuff(unit,i)
		if bufft and bufft==buffIcon then
			return true
		end
	end

	return false
end

-- Get the number of buff layers through the icon
function MPGetBuffApplications(buffIcon, unit)
	unit = unit or "player"; -- checks the player himself by default


	for i = 1, 64 do
		bufft,bufflevel = UnitBuff(unit,i)
		if bufft and bufft==buffIcon then
			--message(unit.." index: "..i.." texture: "..bufft)
			return bufflevel
		end
	end
	for i = 1, 64 do
		debufft,debufflevel = UnitDebuff(unit,i)
		if debufft and debufft==buffIcon then
			--message(unit.." index: "..i.." texture: "..bufft)
			return debufflevel
		end
	end

	return 0
end

-- Get the number of debuff layers through the icon
function MPGetDebuffApplications(buffIcon, unit)
	unit = unit or "player"; -- checks the player himself by default

	for i = 1, 64 do
		bufft,bufflevel = UnitDebuff(unit,i)
		if bufft and bufft==buffIcon then
			--message(unit.." index: "..i.." texture: "..bufft)
			return bufflevel
		end
	end

	return 0
end


function MPDebugShowBuffTex(unit)
	unit = unit or "player"; -- checks the player himself by default

	for i=1,64 do
		s=UnitBuff(unit, i);
		if(s) then
			message("B "..i..": "..s);
		end
	end

	for i=1,64 do
		s=UnitDebuff(unit, i);
		if(s)then
			message("D "..i..": "..s);
		end
	end
end


--Keep your buffs
function MPHoldBuff(buffName)
	if buffName and not MPBuff(buffName) then
		CastSpellByName(buffName)
	end
end




-- Check whether the skill CD is over
-- nameSkill name
-- return Get true and return true
function MPSpellReady(name)
	local spell_id = MPGetSpellID(name)
	if GetSpellCooldown(spell_id, "spell") == 0 then
		return true
	end
	return false
end



--Whether the CD of acquired skills has ended. Increasing it can determine how long it will take before it ends.
-- name skill name, offset offset value, empty means the default is 0.5 seconds
-- return Get true and return true
function MPSpellReadyOffset(name,offset)
	if not offset then offset=0.5 end
	if MPGetSpellCooldown(name) <offset then
		return true
	end
	return false
end

function MPGetSpellCooldown(spell)
	local i = MPGetSpellID(spell)
	local start, dur = GetSpellCooldown(i, "spell")
	local time = dur-(GetTime()-start);
	if time < 0 then time=0 end
	return time
end

function MPGetSpellID(name, rank)
	local i = 0
	local spellName = " "
	while spellName ~= nil do
		i = i + 1
		spellName, spellRank = GetSpellName(i, "spell")

		if rank then
			if spellName==name and spellRank== rank then
				break
			end
		else
			if spellName==name then
				break
			end
		end
	end
	return i
end

function MPCastSpellWithoutTarget(spellName, unit, tip)

	tip = tip or 0;

	if not unit then
		DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Wrong cast object!")
		return false
	end

	if tip>0 then
		DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Cast: "..spellName.."-> ["..UnitName(unit).."]")
	end

	--[[
	if MPGetCast() then
		return
	end
	]]

	--[[
	-- When you have SuperWoW, get it through API
	if SUPERWOW_STRING then
		CastSpellByName(spellName, unit)
		return true
	end
	]]

    --[[
	local selfCast = GetCVar("autoSelfCast")
	SetCVar("autoSelfCast", "0")

	CastSpellByName(spellName)

	if unit == "player" then
	print("---player")
		SpellTargetUnit(unit)
		if SpellIsTargeting() then
			SpellStopTargeting()
		end

		SetCVar("autoSelfCast", selfCast)

	elseif UnitIsVisible(unit) and SpellCanTargetUnit(unit) then
	print(unit)
		SpellTargetUnit(unit)
		if SpellIsTargeting() then
			SpellStopTargeting()
		end

		SetCVar("autoSelfCast", selfCast)
	else
		--DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."The cast object ["..UnitName(unit).."] cannot be healed!")
		if SpellIsTargeting() then
			SpellStopTargeting()
		end

		SetCVar("autoSelfCast", selfCast)
		return false
	end


	]]


    -- 1. Save current target
    local oldTarget = UnitName("target")
	local nowTarget = UnitName(unit)

    -- 2. Temporarily select the target
	if unit == "target" then
	else
	    TargetUnit(unit)
	end
    
    -- 3. Casting spells
	if UnitIsVisible(unit) then

		CastSpellByName(spellName)

		-- 4. Restore original goal
		if unit ~= "target" then
			if oldTarget then
				TargetLastTarget()
			else
				ClearTarget()
			end
		end

	else
		--print("error")
		-- 4. Restore original goal
		if unit ~= "target" then
			if oldTarget then
				TargetLastTarget()
			else
				ClearTarget()
			end
		end

		return false
	end


	return true
end


-- cast a spell
function MPCast(spellName, unit)
	local NP_QueueChannelingSpells
	if nampower then
		NP_QueueChannelingSpells = GetCVar("NP_QueueChannelingSpells")
		if NP_QueueChannelingSpells ~= 0 then
			SetCVar("NP_QueueChannelingSpells", 0)
		end
	end

	CastSpellByName(spellName)

	if nampower then
		SetCVar("NP_QueueChannelingSpells", NP_QueueChannelingSpells)
	end

end

function MPCastWithNampower(spellName, unit)
	if nampower then
		QueueSpellByName(spellName)
	else
		CastSpellByName(spellName)
	end
end



-- Check whether an attack can be carried out
function MPCheckAllowAttack(unit)

    if MPBuff("Transformation", unit) then
        return false
    end
    if MPBuff("Transformation: Pig", unit) then
        return false
    end
    if MPBuff("Transformation: Turtle", unit) then
        return false
    end
    if MPBuff("Transformation: Rat", unit) then
        return false
    end
    if MPBuff("Transformation: Cow", unit) then
        return false
    end

    if MPBuff("Exile", unit) then
        return false
    end

    if MPBuff("sleep", unit) then
        return false
    end
    if MPBuff("Bind the Undead", unit) then
        return false
    end
    if MPBuff("Freeze Trap", unit) then
        return false
    end
    if MPBuff("​​​Sap", unit) then
        return false
    end
    if MPBuff("Blinding", unit) then
        return false
    end

    return true

end



-- Get the current posture, available for warriors and druids
-- ID order 1-6
-- return gets the return true
function MPGetShape(id)
	local _,_,a=GetShapeshiftFormInfo(id)
	if a then return true end

	return false
end


-- Get whether the current humanoid form, Druid is available
-- return gets the return true
function MPIsHumanForm()
	local i
	for i = 1, 8 do
		if MPGetShape(i) then
			return false
		end
	end

	return true
end

-- Cancel druid form
function MPResetShapes()
	for i=1, GetNumShapeshiftForms() do
		local _,_,a = GetShapeshiftFormInfo(i)
		if a then
			CastShapeshiftForm(i)
		end
	end
end

--Druid's blue acquisition after transformation
--return mana amount, if not obtained, return 0, available under transformation
function MPDruidMana()

	local e,m = UnitMana("player")
	if not m then
		return 0
	end
	return m

end

-- Use items in your backpack
-- itemName item name
-- return exists is true
function MPUseItemByName(itemName)
	local bag, slot
    for bag = 0, 4 do
        for slot = 1, GetContainerNumSlots(bag) do
            local itemLink = GetContainerItemLink(bag, slot)
            if itemLink then
                local _, _, name = string.find(itemLink, "%[(.-)%]")
                if name == itemName then
					local startTime, duration, enable = GetContainerItemCooldown(bag, slot)
					if enable then
						if duration-(GetTime()-startTime) <= 1 then
							UseContainerItem(bag, slot)
							return true
						end
					end
                    return false
                end
            end
        end
    end

    return false
end

-- Check the item CD in the backpack
-- return exists is true
function MPGetItemByNameCD(itemName)
	local bag, slot
    for bag = 0, 4 do
        for slot = 1, GetContainerNumSlots(bag) do
            local itemLink = GetContainerItemLink(bag, slot)
            if itemLink then
                local _, _, name = string.find(itemLink, "%[(.-)%]")
                if name == itemName then
					local startTime, duration, enable = GetContainerItemCooldown(bag, slot)
					if duration-(GetTime()-startTime) <= 1 then
						return true
					end
                    return false
                end
            end
        end
    end

    return false
end


-- Wear the equipment in your backpack on your body
function MPEquipItemByName(itemName, inventory)
	local bag, slot
    for bag = 0, 4 do
        for slot = 1, GetContainerNumSlots(bag) do
            local itemLink = GetContainerItemLink(bag, slot)
            if itemLink then
                local _, _, name = string.find(itemLink, "%[(.-)%]")
                if name == itemName then
                    PickupContainerItem(bag, slot)
					EquipCursorItem(inventory)
                    return true
                end
            end
        end
    end

    return false
end




local function IsBankOpen()
    return (BankFrame and BankFrame:IsVisible()) or false
end

local function IsAuctionHouseOpen()
    return (AuctionFrame and AuctionFrame:IsVisible()) or false
end

local function IsMailboxOpen()
    return (MailFrame and MailFrame:IsVisible()) or false
end

local function IsMerchantOpen()
    return (MerchantFrame and MerchantFrame:IsVisible()) or false
end

-- Whether to open an interactive window (bank, mailbox, auction house, merchant)
function MPCheckUIStatus()

	if IsBankOpen() then
		return true
	end

	if IsAuctionHouseOpen() then
		return true
	end

	if IsMailboxOpen() then
		return true
	end

	if IsMerchantOpen() then
		return true
	end

	return false
end


-- Alternative macro for spellcasting, targeting Nampower's spellcasting queue
--Usage method is the same as CastSpellByName
function MPCastSpell(spellName)
	if nampower then
		QueueSpellByName(spellName)
	else
		CastSpellByName(spellName)
	end
end

--Special function for cat transformation
-- Temporary use
function MPCastCat()

	if TURTLE_WOW_VERSION and string.find(TURTLE_WOW_VERSION, "1.18") then
		CastSpellByName("Reform")
		return
	end

	if CatModVersion==12 then
		CastSpellByName("Faerie Fire (Feral) (Level 1)")
	elseif CatModVersion==10 then
		CastSpellByName("Tracking humanoid")
	else
		CastSpellByName("Cheetah Form (Transformation)")
	end
end

-- Calculate AP
function MPGetAP()
	local a,b = UnitAttackPower("player")
	return a+b
end



function MPFloor(num)
	return math.floor(num)
end


function MPTestAura()
	for i = 1, 9 do
		local icon,_,a=GetShapeshiftFormInfo(i)
		if icon then
			print(icon)
		end
	end

end






-- Refresh attributes
function MPRefreshInfo()

	-- Refresh druid attributes
	if type(MPDruidRefreshInfo) == "function" then MPDruidRefreshInfo() end

	-- save race
	local a
	a,MPPlayerRace = UnitRace("player")

	-- Statistical jewelry field
	MP_Trinket_Upper = MPCheckTrinket(13)
	MP_Trinket_Below = MPCheckTrinket(14)

	-- Calculate treatment amount
	MPHealingPower = MPCalculateTotalHealingPower()
	-- Haste
	--MPHasteRating = MPCalculateTotalHasteRating()

end

-- slot = 13 up, 14 down
function MPCheckTrinket(slot)

	if MPCheckInventoryItemName(slot,"Slayer's Crest") then return 1 end
	if MPCheckInventoryItemName(slot,"Kiss of the Spider") then return 1 end

	if MPCheckInventoryItemName(slot,"Zandalarian Hero Medallion") then return 1 end

	if MPCheckInventoryItemName(slot,"Badge of the Swarmguard") then return 1 end
	if MPCheckInventoryItemName(slot,"Fetish of the Sand Reaver") then return 1 end

	if MPCheckInventoryItemName(slot,"Jom Gabbar") then return 1 end

	if MPCheckInventoryItemName(slot,"Earthstrike") then return 1 end
	if MPCheckInventoryItemName(slot,"Diamond Flask") then return 1 end

	if MPCheckInventoryItemName(slot,"Talisman of Ephemeral Power") then return 1 end
	if MPCheckInventoryItemName(slot,"Mind Quickening Gem") then return 1 end
	if MPCheckInventoryItemName(slot,"Zandalarian Hero Charm") then return 1 end

	if MPCheckInventoryItemName(slot,"Eye of Diminution") then return 1 end
	if MPCheckInventoryItemName(slot,"The Restrained Essence of Sapphiron") then return 1 end

	if MPCheckInventoryItemName(slot,"Talisman of Ascendance") then return 1 end
	if MPCheckInventoryItemName(slot,"Draconic Infused Emblem") then return 1 end

	--if MPCheckInventoryItemName(slot,"Scythe of Elune") then return 1 end

	if MPCheckInventoryItemName(slot,"Shard of the Fallen Star") then return 1 end
	return 0
end





-- Priest trait status
function MPPriestRefreshInfo()
	-- If it is not a priest, the execution will be invalid.
	local _, class = UnitClass("player")
	if class ~= "PRIEST" then
		return 0
	end

end




-- Whether to equip two-handed weapons
function MPIsTwoHand()
    local mainHand = GetInventoryItemLink("player", 16) -- Main hand weapon slot (16)
    local offHand = GetInventoryItemLink("player", 17) -- off-hand weapon slot(17)
    
    -- If there is an off-hand weapon, it is dual-wielding
    if offHand then
        return false
    end
       
    --Default (no weapon or one-handed weapon + no off-hand)
    return true
end -- Ranged weapon types
function IsRangedThrownWeapon()
    local itemLink = GetInventoryItemLink("player", 18) -- 18=Remote weapon slot
    if not itemLink then return false end

	local itemID = string.match(itemLink, "item:(%d+):")
    if not itemID then return false end

	local _,_,_,_,_,itemSubType = GetItemInfo(itemID)
	if itemSubType=="Throwing Weapon" then
		return true
	end

	return false
end



-- Check the equipment name of the equipment grid on your body
function MPCheckInventoryItemName(slot, name)
	local Link = GetInventoryItemLink("player",slot)
	if Link and strfind(Link,name) then return true end
	return false
end

-- Get talent parameters
function MPIsTalentLearned(tabIndex, talentIndex)
	local _, _, _, _, rank = GetTalentInfo(tabIndex, talentIndex)
	return rank
end


--- Check whether the unit bleeds
--- unit object, default is target
--- return boolean can returns true if it can bleed, otherwise returns false
MPmonsterList = {

	-- K40
    ["Fragments of Hell's Fury"] = true,
    ["Nightmare Crawler"] = true,
    ["Medivh's Echoes"] = true,
    ["Devil's Heart"] = true,
    ["War Envoy Supervises the Army"] = true,
    ["Soldiers"] = true,
    ["Resonance Crystal"] = true,
    ["Wandering Magician"] = true,
    ["Wandering Astrologer"] = true,
    ["The Wandering Magician"] = true,
    ["Wandering Craftsman"] = true,
    ["Ghost Trainer"] = true,
    ["Desolate Invaders"] = true,

	-- Lower Karazhan
    ["Phantom Guard"] = true,
    ["Ghost Chef"] = true,
    ["Haunted Blacksmith"] = true,
    ["Phantom Servant"] = true,
    ["Moros"] = true,

	--NAXX
    ["Plague Marine"] = true,
    ["Bone Structure"] = true,
    ["Evil Axe"] = true,
    ["Evil Staff"] = true,
    ["Evil Sword"] = true,
    ["Soul of Naxxramas"] = true,
    ["Shadow of Naxxramas"] = true,
    ["Hate Chanter"] = true,
    ["Dead Knight"] = true,
    ["Necro Knight Guards"] = true,
    ["Skeleton Horse"] = true,

	--TAQ

	-- MC
    ["Molten Giant"] = true,
    ["Shadowfurnace Guard"] = true,
    ["Shadowfurnace Flameweaver"] = true,
    ["Shadowforge Priest"] = true,
    ["Mage Lord Thaurissan"] = true,

	--STSM
    ["Baroness Anastari"] = true,
    ["Atiesh"] = true,

	-- Others
    ["Black Guard Scout"] = true,
    ["Howling Banshee"] = true,
    ["Screaming Banshee"] = true,
    ["Eyeless Observer"] = true,
    ["Dark Mage"] = true,
    ["Ghost Trainer"] = true,
    ["Suffering Highborne"] = true,
    ["Death Singer"] = true,
    ["Dreadweaver"] = true,
    ["The Wailing Dead"] = true,
    ["Dead Ghost Vision"] = true,
    ["FearSkeleton"] = true,
    ["Skeleton Executioner"] = true,
    ["Skeleton Skinner"] = true,
    ["Skeleton Guardian"] = true,
    ["Skeleton Wizard"] = true,
    ["Skeleton Officer"] = true,
    ["Skeleton Acolyte"] = true,
    ["Wandering Skeleton"] = true,
    ["Skeleton Blacksmith"] = true,
    ["Ghostly Follower"] = true,
    ["Adres Demon Spirit"] = true,
    ["Scavenger Warrior"] = true,
    ["Restless Shadow"] = true,
    ["Immortal Watcher"] = true,
    ["Wailing Ghost"] = true,
    ["Cursed Soul"] = true,
    ["Immortal Dwellers"] = true,
    ["Immortal Watcher"] = true,
    ["ghost worker"] = true,
}

-- Whitelist list of elemental creatures and machines
MPmonsterWhiteList = {

	-- K40
    ["Runaway Knight"] = true,

	--MC
    ["gal"] = true,
    ["Guremagg the Incinerator"] = true,

	-- World
    ["Brush Root Shaper"] = true,
    ["Shrub Dew Collector"] = true,
    ["Tubby Bushbeast"] = true,
}

function MPCanBleed(unit)
	unit = unit or "target"
	local name = UnitName(unit)

	if not name then
		return false
	end

	--Elemental creatures and machines are directly recognized as non-bleedable
	local creature = UnitCreatureType(unit) or "other"
	local position = string.find("Elemental creature, machine", creature)
	if position then
		-- Whitelist in Elemental Creatures and Machines
		if MPmonsterWhiteList[name] == true then
			return true
		end
		return false
	end

	-- Determine the monster list
	if MPmonsterList[name] == true then
		return false
	end

	return true
end

--- Check whether the unit is BOSS level
--- return boolean can returns true, otherwise returns false
function MPIsBossTarget()
    if not UnitExists("target") then return false end
    
    -- Check elite mark (skeleton level)
    if UnitClassification("target") == "worldboss" or
       UnitClassification("target") == "rareelite" then
        return true
    end
    
    -- Check blood volume (normal BOSS usually has much higher blood volume than players)
    local healthMax = UnitHealthMax("target")
    if healthMax > 200000 then
        return true
    end
    
    -- Check known BOSS names
    local bossList = {
        ["Kel'Thuzad"] = true,
        ["Ragnaros"] = true,
    }
    if bossList[UnitName("target")] then
        return true
    end
    
    return false
end



-- Vampire blacklist
MPDrainBlcokList = {
	--TAQ
    ["Emperor Vicroll"] = true,
    ["Vecniras the Great"] = true,

	-- test
    --["Apprentice Training Dummy"] = true,
}

-- Detect whether the unit can suck blood
--- return boolean can returns true, otherwise returns false
function MPIsDrain(unit)
	unit = unit or "target"
	local name = UnitName(unit)

	if not name then
		return false
	end

	-- Mechanical, directly deemed incapable of sucking blood
	local creature = UnitCreatureType(unit) or "other"
	local position = string.find("Mechanical", creature)
	if position then
		return false
	end

	-- Determine the monster list
	if MPDrainBlcokList[name] == true then
		return false
	end

	return true
end



function MPMatchGUID(str, length)
    -- Generate a pattern of 0x + N digits of hexadecimal
    local pattern = "0x" .. string.rep("%x", length or 16) -- default 16 bits
    local start, finish = string.find(str,pattern)
    return start and string.sub(str, start, finish) or nil
end


function MPExtractNumber(text)

    -- Downgrade solution: use string.find + string.sub
    local leftPos = string.find(text, "（") or string.find(text, "%(")
    local rightPos = string.find(text, ")") or string.find(text, "%)")
    if leftPos and rightPos then
        return string.sub(text, leftPos + 1, rightPos - 1)
    end

end


function MPToNumber(str)

	if not str then
		return 0
	end

    local number = 0
    local i = 1
    while true do
        local char = string.sub(str, i, i)
        if char == "" then break end -- string length exceeded
        
        local byte = string.byte(char)
        if byte >= 48 and byte <= 57 then -- '0'-'9'
            number = number * 10 + (byte - 48)
        end
        i = i + 1
    end
    return number
end


function MPMatch(str, pattern, index)
	if type(str) ~= "string" and type(str) ~= "number" then
		return nil--error(format("bad argument #1 to 'match' (string expected, got %s)", str and type(str) or "no value"), 2)
	elseif type(pattern) ~= "string" and type(pattern) ~= "number" then
		return nil--error(format("bad argument #2 to 'match' (string expected, got %s)", pattern and type(pattern) or "no value"), 2)
	elseif index and type(index) ~= "number" and (type(index) ~= "string" or index == "") then
		return nil--error(format("bad argument #3 to 'match' (number expected, got %s)", index and type(index) or "no value"), 2)
	end

	local i1, i2, match, match2 = string.find(str, pattern, index)

	if not match and i2 and i2 >= i1 then
		return sub(str, i1, i2)
	elseif match2 then
		local matches = {string.find(str, pattern, index)}
		Tremove(matches, 2)
		Tremove(matches, 1)
		return unpack(matches)
	end

	return match
end

function MPCleanString(str)
    return string.gsub(str, "[%z\1-\31]", "") -- Remove control characters
end





function MPResetAllSettings()

	MPResetBearSettings()
	MPResetCatSettings()
	MPResetBoomieSettings()
	MPResetDruidHealSettings()

	DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."Cat addon reset all configurations completed! |r")

end


-- Get tip information

-- Create a temporary Tooltip frame
local tooltip = CreateFrame("GameTooltip", "MyScanningTooltip", nil, "GameTooltipTemplate")
tooltip:SetOwner(UIParent, "ANCHOR_NONE")

function MPGetSpellDetails()
    tooltip:ClearLines()
    tooltip:SetSpell("Bloodthirsty (Level 4)")
	--tooltip:SetSpellByID(96)

	for i = 1, 4 do
		local leftText = _G["MyScanningTooltipTextLeft"..i]:GetText()
		local rightText = _G["MyScanningTooltipTextRight"..i]:GetText()
		print(leftText)
		print(rightText)
	end
end


--[[
-- Get target details (simulate mouse hover effect)
function GetTargetDetails()
    tooltip:ClearLines()
    tooltip:SetUnit("target") -- Detect the current target
    
    -- Extract Tooltip text lines
    local lines = {}
    for i = 1, 2 do --tooltip:NumLines() do
        local leftText = _G["CatScanningTooltipTextLeft"..i]:GetText()
        local rightText = _G["CatScanningTooltipTextRight"..i]:GetText()
        if leftText then
            table.insert(lines, leftText)
        end
        if rightText then
            table.insert(lines, " | " .. rightText)
        end
    end
    
    return table.concat(lines, "\n")
end

]]

local HealingPowerScannerTooltip = CreateFrame("GameTooltip", "HealingPowerScannerTooltip", nil, "GameTooltipTemplate")
HealingPowerScannerTooltip:SetOwner(UIParent, "ANCHOR_NONE")

function MPCalculateTotalHealingPower()
    local totalHealing = 0
    
    -- Equipment slot list (classic old world version)
    local slotNames = {
        "HeadSlot", "NeckSlot", "ShoulderSlot", "BackSlot", "ChestSlot",
        "WristSlot", "HandsSlot", "WaistSlot", "LegsSlot", "FeetSlot",
        "Finger0Slot", "Finger1Slot", "Trinket0Slot", "Trinket1Slot",
        "MainHandSlot", "SecondaryHandSlot", "RangedSlot"
    }
        
    -- Traverse all equipment slots
    for _, slotName in ipairs(slotNames) do
        local slotID = GetInventorySlotInfo(slotName)
        if slotID then

            HealingPowerScannerTooltip:ClearLines()
            HealingPowerScannerTooltip:SetInventoryItem("player", slotID) -- critical fix
            -- Scan Tooltip text
            for i = 2, HealingPowerScannerTooltip:NumLines() do
                local line = _G["HealingPowerScannerTooltipTextLeft"..i]
                if line then
                    local text = line:GetText() or ""
                    local healingValue = MPMatch(text, "Healing effect, up to (%d+) points")
                    if healingValue then
                        totalHealing = totalHealing + MPToNumber(healingValue)
                    end

					healingValue = MPMatch(text, "The healing effect is increased the most (%d+)")
                    if healingValue then
                        totalHealing = totalHealing + MPToNumber(healingValue)
                    end
                end
            end

        end
    end
    
    --print("Total spell healing: " .. totalHealing)
    return totalHealing
end

local positionTooltip = CreateFrame("GameTooltip", "MPpositionTooltip", nil, "GameTooltipTemplate")

-- Get main hand enchantment count
function MPGetMainHandCount()

	positionTooltip:SetOwner(UIParent, "ANCHOR_NONE")
    positionTooltip:ClearLines()
    positionTooltip:SetInventoryItem("player", 16)
    -- Scan Tooltip text
    for i = 2, positionTooltip:NumLines() do
        local line = _G["MPpositionTooltipTextLeft"..i]
        if line then
            local text = line:GetText() or ""
            local Value = MPMatch(text, "(%d+) times")
            if Value then
				pn = MPMatch(text, "^(.-)(")
				--print(pn)
                return true, MPToNumber(Value), pn
            end

        end
    end


	return false, -1, nil
end
-- Get off-hand enchantment count
function MPGetOffHandCount()

	positionTooltip:SetOwner(UIParent, "ANCHOR_NONE")
    positionTooltip:ClearLines()
    positionTooltip:SetInventoryItem("player", 17)
    -- Scan Tooltip text
    for i = 2, positionTooltip:NumLines() do
        local line = _G["MPpositionTooltipTextLeft"..i]
        if line then
            local text = line:GetText() or ""
            local Value = MPMatch(text, "(%d+) times")
            if Value then
				pn = MPMatch(text, "^(.-)(")
				--print(pn)
                return true, MPToNumber(Value), pn
            end

        end
    end

	return false, -1, nil
end




-- calculate haste
function MPCalculateTotalHasteRating()
    local totalHasteRating = 0
    
    -- Equipment slot list (classic old world version)
    local slotNames = {
        "HeadSlot", "NeckSlot", "ShoulderSlot", "BackSlot", "ChestSlot",
        "WristSlot", "HandsSlot", "WaistSlot", "LegsSlot", "FeetSlot",
        "Finger0Slot", "Finger1Slot", "Trinket0Slot", "Trinket1Slot",
        "MainHandSlot", "SecondaryHandSlot", "RangedSlot"
    }
        
    -- Traverse all equipment slots
    for _, slotName in ipairs(slotNames) do
        local slotID = GetInventorySlotInfo(slotName)
        if slotID then

            HealingPowerScannerTooltip:ClearLines()
            HealingPowerScannerTooltip:SetInventoryItem("player", slotID) -- critical fix
            -- Scan Tooltip text
            for i = 2, HealingPowerScannerTooltip:NumLines() do
                local line = _G["HealingPowerScannerTooltipTextLeft"..i]
                if line then
                    local text = line:GetText() or ""
                    local Value = MPMatch(text, "Casting speed increased (%d+)")
                    if Value then
                        totalHasteRating = totalHasteRating + MPToNumber(Value)
                    end

					--[[
					Value = MPMatch(text, "The treatment effect is increased the most (%d+)")
                    if Value then
                        totalHasteRating = totalHasteRating + MPToNumber(Value)
                    end
					]]
                end
            end

        end
    end
    
    --print("Haste: " .. totalHasteRating)
    return totalHasteRating
end


function MPCalculateDistance(x1, y1, x2, y2)
    local dx = x2 - x1
    local dy = y2 - y1
    return math.sqrt(dx * dx + dy * dy)
end

function MPCalculateTotemDistance(x1, y1, x2, y2)
	local b = 1000 --3660
	x1 = x1 * b
	x2 = x2 * b
	y1 = y1 * b
	y2 = y2 * b
    local dx = x2 - x1
    local dy = y2 - y1
    return math.sqrt(dx * dx + dy * dy)
end



-- Get the icon texture path by skill name or ID
function MPGetSpellIcon(spellIdentifier)
    local spellName, _, spellIcon = GetSpellInfo(spellIdentifier)
    if spellIcon then
        print(string.format("Skill icon path: %s", spellIcon))
        return spellIcon
    else
        print("Skill not found:", spellIdentifier)
        return nil
    end
end

function MPIsAddOnLoaded(addonName)
    return _G[addonName] ~= nil or IsAddOnLoaded(addonName)
end



-- Get skill text description
-- spellName skill name
-- spellRank skill level, such as: "Level 8"
-- return string
local SpellTooltip = CreateFrame("GameTooltip", "MPSpellTooltip", UIParent, "GameTooltipTemplate")
function MPGetSpellTooltip(spellName, spellRank)

	SpellTooltip:SetOwner(UIParent, "ANCHOR_NONE") -- Hide anchor point
	SpellTooltip:ClearLines()

	local spellID = MPGetSpellID(spellName, spellRank)
    SpellTooltip:SetSpell(spellID, "spell")

    -- Extract Tooltip text
    local TooltipText = ""
    for i = 1, 10 do -- 1.12 Tooltip usually no more than 10 lines
        local line = getglobal("MPSpellTooltipTextLeft" .. i)
        if line and line:GetText() then
            TooltipText = TooltipText .. line:GetText() .. "\n"
        end
    end

    -- Clean Tooltip
    SpellTooltip:Hide()
    return TooltipText
end