-- Define plugin name
local ADDON_NAME = "Settings-DruidBoomie"



--Create the main frame
CatUISettingsBoomieWindow = MPCreateFrame(ADDON_NAME.."Frame", 510, "|cFFFF7D0A Settings - Boomie|r")


local position_y = -50

--Add prompt content area
local TipText = CatUISettingsBoomieWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 20, position_y)
TipText:SetWidth(250)
TipText:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE") -- Use the OUTLINE parameter
TipText:SetTextColor(1, 0.8, 0)
TipText:SetJustifyH("LEFT")
TipText:SetText("Basic")






local position_y = position_y-40

-- Create radio button - Moonkin form
local checkButton_Shapeshift = MPCreateCheckButton(CatUISettingsBoomieWindow, ADDON_NAME.."CheckButton", 20, position_y, "Auto Moonkin Form")
checkButton_Shapeshift:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.Shapeshift = 1
    else
        MPDruidBoomieSaved.Shapeshift = 0
    end
end)


--Create radio button - top decoration
local checkButton_Trinket_Upper = MPCreateCheckButton(CatUISettingsBoomieWindow, ADDON_NAME.."CheckButton", 340, position_y, "Auto trinkets (upper)")
checkButton_Trinket_Upper:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.Trinket_Upper = 1
    else
        MPDruidBoomieSaved.Trinket_Upper = 0
    end
end)




position_y = position_y-30

-- Create radio button - Moonfire
local checkButton_Moonfire = MPCreateCheckButton(CatUISettingsBoomieWindow, ADDON_NAME.."CheckButton", 20, position_y, "Auto Moonfire")
checkButton_Moonfire:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.Moonfire = 1
    else
        MPDruidBoomieSaved.Moonfire = 0
    end
end)

--Create radio button - lower decoration
local checkButton_Trinket_Below = MPCreateCheckButton(CatUISettingsBoomieWindow, ADDON_NAME.."CheckButton", 340, position_y, "Auto trinkets (lower)")
checkButton_Trinket_Below:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.Trinket_Below = 1
    else
        MPDruidBoomieSaved.Trinket_Below = 0
    end
end)




position_y = position_y-30

-- Create radio button - Swarm
local checkButton_InsectSwarm = MPCreateCheckButton(CatUISettingsBoomieWindow, ADDON_NAME.."CheckButton", 20, position_y, "Auto Insect Swarm")
checkButton_InsectSwarm:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.InsectSwarm = 1
    else
        MPDruidBoomieSaved.InsectSwarm = 0
    end
end)


-- Create a radio button - automatically lock the enemy
local checkButton_Target = MPCreateCheckButton(CatUISettingsBoomieWindow, ADDON_NAME.."CheckButton", 340, position_y, "Lock the enemy")
checkButton_Target:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.Target = 1
    else
        MPDruidBoomieSaved.Target = 0
    end
end)


position_y = position_y-30

-- Create radio button - Faerie Fire
local checkButton_FaerieFire = MPCreateCheckButton(CatUISettingsBoomieWindow, ADDON_NAME.."CheckButton", 20, position_y, "Auto Faerie Fire")
checkButton_FaerieFire:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.FaerieFire = 1
    else
        MPDruidBoomieSaved.FaerieFire = 0
    end
end)









-- Advanced

position_y = position_y-10

--Add prompt content area
local TipText1 = CatUISettingsBoomieWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText1:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 20, position_y)
TipText1:SetWidth(250)
TipText1:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE") -- Use the OUTLINE parameter
TipText1:SetTextColor(1, 0.8, 0)
TipText1:SetJustifyH("LEFT")
TipText1:SetText("Advanced")


position_y = position_y-80


--Create radio button - superwow
local checkButton_SuperWoW = MPCreateCheckButton(CatUISettingsBoomieWindow, ADDON_NAME.."CheckButton", 20, position_y, "Adapt to SuperWoW") --  (cannot be closed)
checkButton_SuperWoW:Disable()
checkButton_SuperWoW:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.SuperWoW = 1
    else
        MPDruidBoomieSaved.SuperWoW = 0
    end
end)


-- Create Radio Button - Healing Stone
local checkButton_HealthStone = CreateFrame("CheckButton", ADDON_NAME.."CheckButton_HealthStone", CatUISettingsBoomieWindow, "UICheckButtonTemplate")
checkButton_HealthStone:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 340, position_y)
checkButton_HealthStone:SetScale(0.8)

-- Add text label
local checkText_HealthStone = checkButton_HealthStone:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_HealthStone:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_HealthStone:SetTextColor(1, 1, 1)
checkText_HealthStone:SetPoint("LEFT", checkButton_HealthStone, "LEFT", 34, 1)
checkText_HealthStone:SetText("Healthstone")


local slider_HealthStone = CreateFrame("Slider", ADDON_NAME.."Slider_HealthStone", checkButton_HealthStone, "OptionsSliderTemplate")
slider_HealthStone:SetPoint("RIGHT", checkButton_HealthStone, "RIGHT", 250, -2)
slider_HealthStone:SetWidth(150) -- drag bar length
slider_HealthStone:SetHeight(16) -- Drag bar height

--Set the numerical range (minimum value 0, maximum value 100, step size 1)
slider_HealthStone:SetMinMaxValues(0, 100)
slider_HealthStone:SetValueStep(1)
slider_HealthStone:SetValue(30) -- default value
MPCatUISliderRegionHide(slider_HealthStone)

local color_HealthStone = "|cFFFFD100"

_G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."life: 30%|r")
_G[slider_HealthStone:GetName().."Low"]:Hide()
_G[slider_HealthStone:GetName().."High"]:Hide()
--Callback function when value changes
slider_HealthStone:SetScript("OnValueChanged", function()
    --print("HealthStone current value:", arg1)
    MPDruidBoomieSaved.HealthStone_Value = arg1
    _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."life: ".. MPDruidBoomieSaved.HealthStone_Value .."%|r")
end)

-- Set click event
checkButton_HealthStone:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.HealthStone = 1
        color_HealthStone = "|cFFFFD100"
        _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."life: ".. MPDruidBoomieSaved.HealthStone_Value .."%|r")
    else
        MPDruidBoomieSaved.HealthStone = 0
        color_HealthStone = "|cFF888888"
        _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."life: ".. MPDruidBoomieSaved.HealthStone_Value .."%|r")
    end
end)


position_y = position_y-40

-- Create radio button - BOSS
local checkButton_BOSS = CreateFrame("CheckButton", ADDON_NAME.."CheckButtonUnitXP", CatUISettingsBoomieWindow, "UICheckButtonTemplate")
checkButton_BOSS:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 20, position_y)
checkButton_BOSS:SetScale(0.8)

-- Add text label
local checkText_BOSS = checkButton_BOSS:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_BOSS:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_BOSS:SetTextColor(1, 1, 1)
checkText_BOSS:SetPoint("LEFT", checkButton_BOSS, "LEFT", 34, 1)
checkText_BOSS:SetText("Skip DOT for non-boss")

-- Set click event
checkButton_BOSS:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.BOSS = 1
    else
        MPDruidBoomieSaved.BOSS = 0
    end
end)





-- Create radio button - Herbal Tea
local checkButton_HerbalTea = CreateFrame("CheckButton", ADDON_NAME.."CheckButton_HerbalTea", CatUISettingsBoomieWindow, "UICheckButtonTemplate")
checkButton_HerbalTea:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 340, position_y)
checkButton_HerbalTea:SetScale(0.8)

-- Add text label
local checkText_HerbalTea = checkButton_HerbalTea:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_HerbalTea:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_HerbalTea:SetTextColor(1, 1, 1)
checkText_HerbalTea:SetPoint("LEFT", checkButton_HerbalTea, "LEFT", 34, 1)
checkText_HerbalTea:SetText("Herbal Tea")


local slider_HerbalTea = CreateFrame("Slider", ADDON_NAME.."Slider_HerbalTea", checkButton_HerbalTea, "OptionsSliderTemplate")
slider_HerbalTea:SetPoint("RIGHT", checkButton_HerbalTea, "RIGHT", 250, -2)
slider_HerbalTea:SetWidth(150) -- drag bar length
slider_HerbalTea:SetHeight(16) -- Drag bar height

--Set the numerical range (minimum value 0, maximum value 100, step size 1)
slider_HerbalTea:SetMinMaxValues(0, 100)
slider_HerbalTea:SetValueStep(1)
slider_HerbalTea:SetValue(20) -- default value
MPCatUISliderRegionHide(slider_HerbalTea)

local color_HerbalTea = "|cFFFFD100"

_G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."life: 20%|r")
_G[slider_HerbalTea:GetName().."Low"]:Hide()
_G[slider_HerbalTea:GetName().."High"]:Hide()
--Callback function when value changes
slider_HerbalTea:SetScript("OnValueChanged", function()
    --print("HerbalTea current value:", arg1)
    MPDruidBoomieSaved.HerbalTea_Value = arg1
    _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."life: ".. MPDruidBoomieSaved.HerbalTea_Value .."%|r")
end)

-- Set click event
checkButton_HerbalTea:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.HerbalTea = 1
        color_HerbalTea = "|cFFFFD100"
        _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."life: ".. MPDruidBoomieSaved.HerbalTea_Value .."%|r")
    else
        MPDruidBoomieSaved.HerbalTea = 0
        color_HerbalTea = "|cFF888888"
        _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."life: ".. MPDruidBoomieSaved.HerbalTea_Value .."%|r")
    end
end)


position_y = position_y - 40

--Create a radio button - do not fight Elf Fire unless the boss is a boss
local checkButton_FaerieFireBOSS = CreateFrame("CheckButton", ADDON_NAME.."CheckButtonFaerieFireBOSS", CatUISettingsBoomieWindow, "UICheckButtonTemplate")
checkButton_FaerieFireBOSS:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 20, position_y)
checkButton_FaerieFireBOSS:SetScale(0.8)

-- Add text label
local checkText_FaerieFireBOSS = checkButton_FaerieFireBOSS:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_FaerieFireBOSS:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_FaerieFireBOSS:SetTextColor(1, 1, 1)
checkText_FaerieFireBOSS:SetPoint("LEFT", checkButton_FaerieFireBOSS, "LEFT", 34, 1)
checkText_FaerieFireBOSS:SetText("Skip Faerie Fire for non-boss")

-- Set click event
checkButton_FaerieFireBOSS:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.FaerieFireBOSS = 1
    else
        MPDruidBoomieSaved.FaerieFireBOSS = 0
    end
end)


--Create radio button - herbal tea blue amount
local checkButton_HerbalTeaMana = CreateFrame("CheckButton", ADDON_NAME.."CheckButton_HerbalTeaMana", CatUISettingsBoomieWindow, "UICheckButtonTemplate")
checkButton_HerbalTeaMana:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 340, position_y)
checkButton_HerbalTeaMana:SetScale(0.8)

-- Add text label
local checkText_HerbalTeaMana = checkButton_HerbalTeaMana:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_HerbalTeaMana:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_HerbalTeaMana:SetTextColor(1, 1, 1)
checkText_HerbalTeaMana:SetPoint("LEFT", checkButton_HerbalTeaMana, "LEFT", 34, 1)
checkText_HerbalTeaMana:SetText("Herbal Tea")


local slider_HerbalTeaMana = CreateFrame("Slider", ADDON_NAME.."Slider_HerbalTeaMana", checkButton_HerbalTeaMana, "OptionsSliderTemplate")
slider_HerbalTeaMana:SetPoint("RIGHT", checkButton_HerbalTeaMana, "RIGHT", 250, -2)
slider_HerbalTeaMana:SetWidth(150) -- drag strip length
slider_HerbalTeaMana:SetHeight(16) -- Drag bar height

--Set the numerical range (minimum value 0, maximum value 100, step size 1)
slider_HerbalTeaMana:SetMinMaxValues(0, 100)
slider_HerbalTeaMana:SetValueStep(1)
slider_HerbalTeaMana:SetValue(20) -- default value
MPCatUISliderRegionHide(slider_HerbalTeaMana)

local color_HerbalTeaMana = "|cFFFFD100"

_G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."Blue amount: 20%|r")
_G[slider_HerbalTeaMana:GetName().."Low"]:Hide()
_G[slider_HerbalTeaMana:GetName().."High"]:Hide()
--Callback function when value changes
slider_HerbalTeaMana:SetScript("OnValueChanged", function()
    --print("HerbalTea current value:", arg1)
    MPDruidBoomieSaved.HerbalTeaMana_Value = arg1
    _G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."mana: ".. MPDruidBoomieSaved.HerbalTeaMana_Value .."%|r")
end)

-- Set click event
checkButton_HerbalTeaMana:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.HerbalTeaMana = 1
        color_HerbalTeaMana = "|cFFFFD100"
        _G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."mana: ".. MPDruidBoomieSaved.HerbalTeaMana_Value .."%|r")
    else
        MPDruidBoomieSaved.HerbalTeaMana = 0
        color_HerbalTeaMana = "|cFF888888"
        _G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."mana: ".. MPDruidBoomieSaved.HerbalTeaMana_Value .."%|r")
    end
end)


position_y = position_y - 40


--Create radio button - Wait for solar eclipse
local checkButton_EclipseSun = CreateFrame("CheckButton", ADDON_NAME.."CheckButtonEclipseSun", CatUISettingsBoomieWindow, "UICheckButtonTemplate")
checkButton_EclipseSun:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 20, position_y)
checkButton_EclipseSun:SetScale(0.8)

-- Add text label
local checkText_EclipseSun = checkButton_EclipseSun:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_EclipseSun:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_EclipseSun:SetTextColor(1, 1, 1)
checkText_EclipseSun:SetPoint("LEFT", checkButton_EclipseSun, "LEFT", 34, 1)
checkText_EclipseSun:SetText("Wait for the eclipse")

-- Set click event
checkButton_EclipseSun:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.EclipseSun = 1
    else
        MPDruidBoomieSaved.EclipseSun = 0
    end
end)


-- Soul energy speed
local checkButton_Soulspeed = MPCreateCheckButton(CatUISettingsBoomieWindow, ADDON_NAME.."CheckButtonSoulspeed", 340, position_y, "Juju Flurry (on BOSS)")
checkButton_Soulspeed:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.Soulspeed = 1
    else
        MPDruidBoomieSaved.Soulspeed = 0
    end
end)



position_y = position_y - 40


-- Create a radio button - FirstStarfire
local checkButton_FirstStarfire = CreateFrame("CheckButton", ADDON_NAME.."CheckButtonFirstStarfire", CatUISettingsBoomieWindow, "UICheckButtonTemplate")
checkButton_FirstStarfire:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 20, position_y)
checkButton_FirstStarfire:SetScale(0.8)

-- Add text label
local checkText_FirstStarfire = checkButton_FirstStarfire:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_FirstStarfire:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_FirstStarfire:SetTextColor(1, 1, 1)
checkText_FirstStarfire:SetPoint("LEFT", checkButton_FirstStarfire, "LEFT", 34, 1)
checkText_FirstStarfire:SetText("Pre-cast Starfire before combat")

-- Set click event
checkButton_FirstStarfire:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.FirstStarfire = 1
    else
        MPDruidBoomieSaved.FirstStarfire = 0
    end
end)





position_y = position_y - 10


--Moonfire<->Insect Swarm
local slider_MoonfireInsectSwarm = CreateFrame("Slider", ADDON_NAME.."SliderMoonfireInsectSwarm", CatUISettingsBoomieWindow, "OptionsSliderTemplate")
slider_MoonfireInsectSwarm:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 20, position_y+40)
slider_MoonfireInsectSwarm:SetWidth(220) -- drag bar length
slider_MoonfireInsectSwarm:SetHeight(16) -- Drag bar height

slider_MoonfireInsectSwarm:SetMinMaxValues(1, 2)
slider_MoonfireInsectSwarm:SetValueStep(1)
slider_MoonfireInsectSwarm:SetValue(1) -- default value
MPCatUISliderRegionHide(slider_MoonfireInsectSwarm)

_G[slider_MoonfireInsectSwarm:GetName().."Text"]:SetText("Priority: Moonfire -> Insect Swarm")
_G[slider_MoonfireInsectSwarm:GetName().."Low"]:Hide()
_G[slider_MoonfireInsectSwarm:GetName().."High"]:Hide()

--Callback function when value changes
slider_MoonfireInsectSwarm:SetScript("OnValueChanged", function()
    --print("Ferocious current value:", arg1)
    if arg1==1 then
        _G[slider_MoonfireInsectSwarm:GetName().."Text"]:SetText("Priority: Moonfire -> Insect Swarm")
        MPDruidBoomieSaved.MoonfireInsectSwarm = 1
    elseif arg1==2 then
        _G[slider_MoonfireInsectSwarm:GetName().."Text"]:SetText("Priority: Insect Swarm -> Moonfire")
        MPDruidBoomieSaved.MoonfireInsectSwarm = 2
    end
end)



position_y = position_y - 50


-- Moonfire, Insect Swarm Level
local slider_MILevel = CreateFrame("Slider", ADDON_NAME.."SliderMILevel", CatUISettingsBoomieWindow, "OptionsSliderTemplate")
slider_MILevel:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 20, position_y+40)
slider_MILevel:SetWidth(220) -- drag strip length
slider_MILevel:SetHeight(16) -- Drag bar height

slider_MILevel:SetMinMaxValues(0, 3)
slider_MILevel:SetValueStep(1)
slider_MILevel:SetValue(0) -- default value
MPCatUISliderRegionHide(slider_MILevel)

_G[slider_MILevel:GetName().."Text"]:SetText("Moonfire/Insect Swarm: Automatic")
_G[slider_MILevel:GetName().."Low"]:Hide()
_G[slider_MILevel:GetName().."High"]:Hide()

--Callback function when value changes
slider_MILevel:SetScript("OnValueChanged", function()
    --print("Ferocious current value:", arg1)

    MPDruidBoomieSaved.MILevel = arg1

    if arg1==0 then
        _G[slider_MILevel:GetName().."Text"]:SetText("Moonfire/Insect Swarm: Automatic")
    elseif arg1==1 then
        _G[slider_MILevel:GetName().."Text"]:SetText("Moonfire/Insect Swarm: Low")
    elseif arg1==2 then
        _G[slider_MILevel:GetName().."Text"]:SetText("Moonfire/Insect Swarm: Medium")
    elseif arg1==3 then
        _G[slider_MILevel:GetName().."Text"]:SetText("Moonfire/Insect Swarm: High")
    end
end)








position_y = position_y+60

-- Create radio button - Idol Dance
local checkButton_Idol_Dance = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsBoomieWindow, "UICheckButtonTemplate")
checkButton_Idol_Dance:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 340, position_y)
checkButton_Idol_Dance:SetScale(0.8)

-- Add text label
local checkText_Idol_Dance = checkButton_Idol_Dance:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_Idol_Dance:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_Idol_Dance:SetTextColor(1, 1, 1)
checkText_Idol_Dance:SetPoint("LEFT", checkButton_Idol_Dance, "LEFT", 34, 1)
checkText_Idol_Dance:SetText("Idol Dance (outdated)")



-- Get texture elements (compatible with all versions)
local function GetDownMenuTex(dropdownIn, part)
    return _G[dropdownIn:GetName()..part.."Texture"] or _G[dropdownIn:GetName()..part]
end


-- Create drop-down menu
local dropdown_Idol_Dance_Low = CreateFrame("Button", ADDON_NAME.."Dropdown_Idol_Dance_Low", checkButton_Idol_Dance, "UIDropDownMenuTemplate")
dropdown_Idol_Dance_Low:SetPoint("TOPLEFT", checkButton_Idol_Dance, "TOPLEFT", -12, -30)

local middle_Idol_Dance_Low = GetDownMenuTex(dropdown_Idol_Dance_Low, "Middle")
middle_Idol_Dance_Low:SetWidth(110) -- main width
middle_Idol_Dance_Low:SetHeight(60) -- main width

-- Define options (tables with fixed indexes)
local modes_Idol_Dance_Low = {
    [1] = {text = "|cFF9D38C8 Idol of Ebb and Flow|r", item="Idol of Ebb and Flow", value = 1},
    [2] = {text = "|cFF0070DD Idol of the Moon|r", item="Idol of the Moon", value = 2},
}

-- Menu initialization (fixes empty index problem)
local function Dropdown_Init_Idol_Dance_Low()
    for idx, data in pairs(modes_Idol_Dance_Low) do
        local info = {}
        info.text = data.text
        info.value = data.value
        info.func = (function(index)
            return function()
                -- Index saved using closure
                UIDropDownMenu_SetSelectedID(dropdown_Idol_Dance_Low, index)
                MPDruidBoomieSaved.Idol_Dance_Normal = modes_Idol_Dance_Low[index].item
                --message("Select:"..modes_Idol_Dance_Low[index].text)
            end
        end)(idx) -- Immediately pass in the current index
        UIDropDownMenu_AddButton(info)
    end
end

--Initialization menu
UIDropDownMenu_Initialize(dropdown_Idol_Dance_Low, Dropdown_Init_Idol_Dance_Low)
UIDropDownMenu_SetSelectedID(dropdown_Idol_Dance_Low, 1) -- The first item is selected by default



-- Create drop-down menu
local dropdown_Idol_Dance_High = CreateFrame("Button", ADDON_NAME.."CatModeDropdown_Idol_Dance_High", checkButton_Idol_Dance, "UIDropDownMenuTemplate")
dropdown_Idol_Dance_High:SetPoint("TOPLEFT", checkButton_Idol_Dance, "TOPLEFT", 130, -30)

local middle_Idol_Dance_High = GetDownMenuTex(dropdown_Idol_Dance_High, "Middle")
middle_Idol_Dance_High:SetWidth(110) -- main width
middle_Idol_Dance_High:SetHeight(60) -- main width



-- Define options (tables with fixed indexes)
local modes_Idol_Dance_High = {
    [1] = {text = "|cFF9D38C8 Idol of Ebb and Flow|r", item="Idol of Ebb and Flow", value = 1},
-- [2] = {text = "|cFF9D38C8 Tear the Idol|r", value = 2},
}

-- Menu initialization (fixes empty index problem)
local function Dropdown_Init_Idol_Dance_High()
    for idx, data in pairs(modes_Idol_Dance_High) do
        local info = {}
        info.text = data.text
        info.value = data.value
        info.func = (function(index)
            return function()
                -- Index saved using closure
                UIDropDownMenu_SetSelectedID(dropdown_Idol_Dance_High, index)
                MPDruidBoomieSaved.Idol_Dance_Starfire = modes_Idol_Dance_High[index].item
            end
        end)(idx) -- Immediately pass in the current index
        UIDropDownMenu_AddButton(info)
    end
end

--Initialization menu
UIDropDownMenu_Initialize(dropdown_Idol_Dance_High, Dropdown_Init_Idol_Dance_High)
UIDropDownMenu_SetSelectedID(dropdown_Idol_Dance_High, 1) -- The first item is selected by default

-- Set click event
checkButton_Idol_Dance:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBoomieSaved.Idol_Dance = 1
    else
        MPDruidBoomieSaved.Idol_Dance = 0
    end
end)








position_y = position_y-60



--Create button
local myButton = CreateFrame("Button", ADDON_NAME.."ButtonReset", CatUISettingsBoomieWindow, "UIPanelButtonTemplate")
myButton:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 120, -44)
myButton:SetWidth(100)
myButton:SetHeight(22)
myButton:SetFont("Fonts\\FRIZQT__.TTF", 12)
myButton:SetText("Restore default")

--Adjust button texture
myButton:SetNormalTexture("Interface\\Buttons\\UI-Panel-Button-Up")
myButton:SetHighlightTexture("Interface\\Buttons\\UI-Panel-Button-Highlight")
myButton:SetPushedTexture("Interface\\Buttons\\UI-Panel-Button-Down")
myButton:SetDisabledTexture("Interface\\Buttons\\UI-Panel-Button-Disabled")
--Button click event
myButton:SetScript("OnClick", function()
    MPResetBoomieSettings()
    MPInitBoomieSettings()
end)


local MLDButton = CreateFrame("Button", ADDON_NAME.."ButtonReset", CatUISettingsBoomieWindow, "UIPanelButtonTemplate")
MLDButton:SetPoint("TOPLEFT", CatUISettingsBoomieWindow, "TOPLEFT", 340, position_y+50)
MLDButton:SetWidth(100)
MLDButton:SetHeight(22)
MLDButton:SetFont("Fonts\\FRIZQT__.TTF", 12)
MLDButton:SetText("Multi-target DOT settings")

--Adjust button texture
MLDButton:SetNormalTexture("Interface\\Buttons\\UI-Panel-Button-Up")
MLDButton:SetHighlightTexture("Interface\\Buttons\\UI-Panel-Button-Highlight")
MLDButton:SetPushedTexture("Interface\\Buttons\\UI-Panel-Button-Down")
MLDButton:SetDisabledTexture("Interface\\Buttons\\UI-Panel-Button-Disabled")
--Button click event
MLDButton:SetScript("OnClick", function()
    MPCatSettingsCloseAll()
    CatUISettingsMultiTargetDot:Show()
end)



--Add prompt content area
local TipText = CatUISettingsBoomieWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("BOTTOM", CatUISettingsBoomieWindow, "BOTTOM", 0, 9)
TipText:SetWidth(450)
TipText:SetTextColor(0.6, 0.6, 0.6)
TipText:SetJustifyH("CENTER")
TipText:SetText("Macro command - [ |cFFFF7D0A/boomiedps|r ] [ Multi-target Dot |cFFFF7D0A/MDot|r (requires SuperWoW) ]")



-- Configuration file version number
local BoomieSettingsUIVersion = 6

function MPResetBoomieSettings()

    MPDruidBoomieSaved.Version = BoomieSettingsUIVersion

    --Basic configuration

    MPDruidBoomieSaved.Shapeshift = 1
    MPDruidBoomieSaved.Moonfire = 1
    MPDruidBoomieSaved.InsectSwarm = 1
    MPDruidBoomieSaved.FaerieFire = 0
    MPDruidBoomieSaved.Trinket_Upper = 1
    MPDruidBoomieSaved.Trinket_Below = 1
    MPDruidBoomieSaved.Target = 0

    -- Advanced configuration

    -- Healing stones, sugar tea
    MPDruidBoomieSaved.HealthStone = 1
    MPDruidBoomieSaved.HealthStone_Value = 30
    MPDruidBoomieSaved.HerbalTea = 1
    MPDruidBoomieSaved.HerbalTea_Value = 20
    MPDruidBoomieSaved.HerbalTeaMana = 0
    MPDruidBoomieSaved.HerbalTeaMana_Value = 20

    --SuperWoW,UnitXP
    MPDruidBoomieSaved.SuperWoW = 1
    MPDruidBoomieSaved.UnitXP = 1

    MPDruidBoomieSaved.BOSS = 0
    MPDruidBoomieSaved.FaerieFireBOSS = 0
    MPDruidBoomieSaved.EclipseSun = 0
    MPDruidBoomieSaved.FirstStarfire = 0

    MPDruidBoomieSaved.MILevel = 0
    MPDruidBoomieSaved.MoonfireInsectSwarm = 1

    MPDruidBoomieSaved.Soulspeed = 0

    -- God statue related
    MPDruidBoomieSaved.Idol_Dance = 0
    MPDruidBoomieSaved.Idol_Dance_Normal = "Idol of the Moon"
    MPDruidBoomieSaved.Idol_Dance_Starfire = "Idol of Ebb and Flow"

end

local function ToBoolean(value)
    if value==1 then
        return true
    end

    return false
end

function MPInitBoomieSettings()
    if not MPDruidBoomieSaved then
        MPDruidBoomieSaved = {}
        MPResetBoomieSettings()
    end

    if MPDruidBoomieSaved.Version ~= BoomieSettingsUIVersion then
        MPResetBoomieSettings()
    end

    checkButton_Shapeshift:SetChecked(ToBoolean(MPDruidBoomieSaved.Shapeshift))
    checkButton_Moonfire:SetChecked( ToBoolean(MPDruidBoomieSaved.Moonfire) )
    checkButton_InsectSwarm:SetChecked( ToBoolean(MPDruidBoomieSaved.InsectSwarm) )
    checkButton_FaerieFire:SetChecked(ToBoolean(MPDruidBoomieSaved.FaerieFire))
    checkButton_Target:SetChecked(ToBoolean(MPDruidBoomieSaved.Target))

    checkButton_Trinket_Upper:SetChecked(ToBoolean(MPDruidBoomieSaved.Trinket_Upper))
    checkButton_Trinket_Below:SetChecked(ToBoolean(MPDruidBoomieSaved.Trinket_Below))
    checkButton_SuperWoW:SetChecked(ToBoolean(MPDruidBoomieSaved.SuperWoW))
    checkButton_BOSS:SetChecked(ToBoolean(MPDruidBoomieSaved.BOSS))
    checkButton_FaerieFireBOSS:SetChecked(ToBoolean(MPDruidBoomieSaved.FaerieFireBOSS))
    checkButton_EclipseSun:SetChecked(ToBoolean(MPDruidBoomieSaved.EclipseSun))
    checkButton_FirstStarfire:SetChecked(ToBoolean(MPDruidBoomieSaved.FirstStarfire))
    checkButton_Soulspeed:SetChecked(ToBoolean(MPDruidBoomieSaved.Soulspeed))

    checkButton_HealthStone:SetChecked(ToBoolean(MPDruidBoomieSaved.HealthStone))
    slider_HealthStone:SetValue(MPDruidBoomieSaved.HealthStone_Value)
    if MPDruidBoomieSaved.HealthStone==1 then
        color_HealthStone = "|cFFFFD100"
    else
        color_HealthStone = "|cFF888888"
    end
    _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."life: ".. MPDruidBoomieSaved.HealthStone_Value .."%|r")

    checkButton_HerbalTea:SetChecked(MPDruidBoomieSaved.HerbalTea)
    slider_HerbalTea:SetValue(MPDruidBoomieSaved.HerbalTea_Value)
    if MPDruidBoomieSaved.HerbalTea==1 then
        color_HerbalTea = "|cFFFFD100"
    else
        color_HerbalTea = "|cFF888888"
    end
    _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."life: ".. MPDruidBoomieSaved.HerbalTea_Value .."%|r")

    checkButton_HerbalTeaMana:SetChecked(MPDruidBoomieSaved.HerbalTeaMana)
    slider_HerbalTeaMana:SetValue(MPDruidBoomieSaved.HerbalTeaMana_Value)
    if MPDruidBoomieSaved.HerbalTeaMana==1 then
        color_HerbalTeaMana = "|cFFFFD100"
    else
        color_HerbalTeaMana = "|cFF888888"
    end
    _G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."mana: ".. MPDruidBoomieSaved.HerbalTeaMana_Value .."%|r")


    slider_MoonfireInsectSwarm:SetValue(MPDruidBoomieSaved.MoonfireInsectSwarm)
    slider_MILevel:SetValue(MPDruidBoomieSaved.MILevel)

    -- idol dance
    checkButton_Idol_Dance:SetChecked(ToBoolean(MPDruidBoomieSaved.Idol_Dance))

    for idx_Idol_Dance_Low, data_Idol_Dance_Low in pairs(modes_Idol_Dance_Low) do
        if string.find(data_Idol_Dance_Low.text,MPDruidBoomieSaved.Idol_Dance_Normal) then
            UIDropDownMenu_SetSelectedID(dropdown_Idol_Dance_Low, data_Idol_Dance_Low.value)
            _G[dropdown_Idol_Dance_Low:GetName().."Text"]:SetText(data_Idol_Dance_Low.text)
        end
    end

    for idx_Idol_Dance_High, data_Idol_Dance_High in pairs(modes_Idol_Dance_High) do
        if string.find(data_Idol_Dance_High.text,MPDruidBoomieSaved.Idol_Dance_Starfire) then
            UIDropDownMenu_SetSelectedID(dropdown_Idol_Dance_High, modes_Idol_Dance_High[idx_Idol_Dance_High].value)
            _G[dropdown_Idol_Dance_High:GetName().."Text"]:SetText(data_Idol_Dance_High.text)
        end
    end

end