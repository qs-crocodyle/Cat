-- 定义插件名称
local ADDON_NAME = "Settings-DruidBear"


CatUISettingsBearWindow = MPCreateFrame(ADDON_NAME.."Frame", 460, "|cFFFF7D0A设置 - 熊德|r")



local position_y = -50

-- 添加提示内容区域
local TipText = CatUISettingsBearWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("TOPLEFT", CatUISettingsBearWindow, "TOPLEFT", 20, position_y)
TipText:SetWidth(250)
TipText:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE") -- 使用OUTLINE参数
TipText:SetTextColor(1, 0.8, 0)
TipText:SetJustifyH("LEFT")
TipText:SetText("基本配置")






local position_y = position_y-40

-- 创建单选框 - 熊形态
local checkButton_Bear = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton", 20, position_y, "保持 巨熊形态")
checkButton_Bear:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Bear = 1
    else
        MPDruidBearSaved.Bear = 0
    end
end)

-- 创建单选框 - 上方饰品
local checkButton_Trinket_Upper = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton", 340, position_y, "自动开启饰品(上)")
checkButton_Trinket_Upper:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Trinket_Upper = 1
    else
        MPDruidBearSaved.Trinket_Upper = 0
    end
end)


position_y = position_y-30


-- 创建单选框 - 狂怒
local checkButton_Fury = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton", 20, position_y, "开启 狂怒")
checkButton_Fury:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Fury = 1
    else
        MPDruidBearSaved.Fury = 0
    end
end)


-- 创建单选框 - 下方饰品
local checkButton_Trinket_Below = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton", 340, position_y, "自动开启饰品(下)")
checkButton_Trinket_Below:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Trinket_Below = 1
    else
        MPDruidBearSaved.Trinket_Below = 0
    end
end)


position_y = position_y-30

-- 创建单选框 - 挥击
local checkButton_Swipe = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton", 20, position_y, "开启 挥击")
checkButton_Swipe:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Swipe = 1
    else
        MPDruidBearSaved.Swipe = 0
    end
end)


-- 创建单选框 - 自动锁敌
local checkButton_Target = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton", 340, position_y, "自动锁敌 (攻击最近的敌人)")
checkButton_Target:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Target = 1
    else
        MPDruidBearSaved.Target = 0
    end
end)


position_y = position_y-30


-- 创建单选框 - 挫志咆哮
local checkButton_Demoralizing = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton", 20, position_y, "保持 挫志咆哮")
checkButton_Demoralizing:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Demoralizing = 1
    else
        MPDruidBearSaved.Demoralizing = 0
    end
end)

position_y = position_y-30

-- 创建单选框 - 精灵之火
local checkButton_FaerieFire = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton", 20, position_y, "保持 精灵之火 (主动保持)")
checkButton_FaerieFire:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.FaerieFire = 1
    else
        MPDruidBearSaved.FaerieFire = 0
    end
end)







-- 高级



position_y = position_y

-- 添加提示内容区域
local TipText1 = CatUISettingsBearWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText1:SetPoint("TOPLEFT", CatUISettingsBearWindow, "TOPLEFT", 20, position_y)
TipText1:SetWidth(250)
TipText1:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE") -- 使用OUTLINE参数
TipText1:SetTextColor(1, 0.8, 0)
TipText1:SetJustifyH("LEFT")
TipText1:SetText("高级配置")


position_y = position_y-80


-- 创建单选框 - superwow
local checkButton_SuperWoW = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButtonSuperWow", 20, position_y, "适配SuperWoW模组 (不可关闭)")
checkButton_SuperWoW:Disable()
checkButton_SuperWoW:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.SuperWoW = 1
    else
        MPDruidBearSaved.SuperWoW = 0
    end
end)


-- 创建单选框 - 治疗石
local checkButton_HealthStone = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButtonSuperWow", 340, position_y, "自动 治疗石")

local slider_HealthStone = CreateFrame("Slider", ADDON_NAME.."Slider_HealthStone", checkButton_HealthStone, "OptionsSliderTemplate")
slider_HealthStone:SetPoint("RIGHT", checkButton_HealthStone, "RIGHT", 250, -2)
slider_HealthStone:SetWidth(150) -- 拖动条长度
slider_HealthStone:SetHeight(16) -- 拖动条高度

-- 设置数值范围（最小值0，最大值100，步长1）
slider_HealthStone:SetMinMaxValues(0, 100)
slider_HealthStone:SetValueStep(1)
slider_HealthStone:SetValue(30) -- 默认值
MPCatUISliderRegionHide(slider_HealthStone)

local color_HealthStone = "|cFFFFD100"

_G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."血线: 30%|r")
-- 值变化时的回调函数
slider_HealthStone:SetScript("OnValueChanged", function()
    --print("HealthStone当前值:", arg1)
    MPDruidBearSaved.HealthStone_Value = arg1
    _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."血线: ".. MPDruidBearSaved.HealthStone_Value .."%|r")
end)

-- 设置点击事件
checkButton_HealthStone:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.HealthStone = 1
        color_HealthStone = "|cFFFFD100"
        _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."血线: ".. MPDruidBearSaved.HealthStone_Value .."%|r")
    else
        MPDruidBearSaved.HealthStone = 0
        color_HealthStone = "|cFF888888"
        _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."血线: ".. MPDruidBearSaved.HealthStone_Value .."%|r")
    end
end)


position_y = position_y-40


-- 创建单选框 - UnitXP
local checkButton_UnitXP = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButtonUnitXP", 20, position_y, "适配UnitXP模组 (不可关闭)")
checkButton_UnitXP:Disable()
checkButton_UnitXP:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.UnitXP = 1
    else
        MPDruidBearSaved.UnitXP = 0
    end
end)


-- 创建单选框 - 草药茶
local checkButton_HerbalTea = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton_HerbalTea", 340, position_y, "自动 草药茶")

local slider_HerbalTea = CreateFrame("Slider", ADDON_NAME.."Slider_HerbalTea", checkButton_HerbalTea, "OptionsSliderTemplate")
slider_HerbalTea:SetPoint("RIGHT", checkButton_HerbalTea, "RIGHT", 250, -2)
slider_HerbalTea:SetWidth(150) -- 拖动条长度
slider_HerbalTea:SetHeight(16) -- 拖动条高度

-- 设置数值范围（最小值0，最大值100，步长1）
slider_HerbalTea:SetMinMaxValues(0, 100)
slider_HerbalTea:SetValueStep(1)
slider_HerbalTea:SetValue(20) -- 默认值
MPCatUISliderRegionHide(slider_HerbalTea)

local color_HerbalTea = "|cFFFFD100"

_G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: 20%|r")
-- 值变化时的回调函数
slider_HerbalTea:SetScript("OnValueChanged", function()
    --print("HerbalTea当前值:", arg1)
    MPDruidBearSaved.HerbalTea_Value = arg1
    _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: ".. MPDruidBearSaved.HerbalTea_Value .."%|r")
end)

-- 设置点击事件
checkButton_HerbalTea:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.HerbalTea = 1
        color_HerbalTea = "|cFFFFD100"
        _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: ".. MPDruidBearSaved.HerbalTea_Value .."%|r")
    else
        MPDruidBearSaved.HerbalTea = 0
        color_HerbalTea = "|cFF888888"
        _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: ".. MPDruidBearSaved.HerbalTea_Value .."%|r")
    end
end)



position_y = position_y-40


-- 创建单选框 - 群体优先挥击
local checkButton_SwipeFirst = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButtonSwipeFirst", 20, position_y, "群体策略 优先挥击 (SuperWow)")
checkButton_SwipeFirst:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.SwipeFirst = 1
    else
        MPDruidBearSaved.SwipeFirst = 0
    end
end)


-- 创建单选框 - 狂暴回复
local checkButton_Frenzied = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton_Frenzied", 340, position_y, "自动 狂暴回复")

local slider_Frenzied = CreateFrame("Slider", ADDON_NAME.."Slider_Frenzied", checkButton_Frenzied, "OptionsSliderTemplate")
slider_Frenzied:SetPoint("RIGHT", checkButton_Frenzied, "RIGHT", 250, -2)
slider_Frenzied:SetWidth(150) -- 拖动条长度
slider_Frenzied:SetHeight(16) -- 拖动条高度

-- 设置数值范围（最小值0，最大值100，步长1）
slider_Frenzied:SetMinMaxValues(0, 100)
slider_Frenzied:SetValueStep(1)
slider_Frenzied:SetValue(20) -- 默认值
MPCatUISliderRegionHide(slider_Frenzied)

local color_Frenzied = "|cFFFFD100"

_G[slider_Frenzied:GetName().."Text"]:SetText(color_Frenzied.."血线: 20%|r")
-- 值变化时的回调函数
slider_Frenzied:SetScript("OnValueChanged", function()
    --print("Frenzied当前值:", arg1)
    MPDruidBearSaved.Frenzied_Value = arg1
    _G[slider_Frenzied:GetName().."Text"]:SetText(color_Frenzied.."血线: ".. arg1 .."%|r")
end)

-- 设置点击事件
checkButton_Frenzied:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Frenzied = 1
        color_Frenzied = "|cFFFFD100"
        _G[slider_Frenzied:GetName().."Text"]:SetText(color_Frenzied.."血线: ".. MPDruidBearSaved.Frenzied_Value .."%|r")
    else
        MPDruidBearSaved.Frenzied = 0
        color_Frenzied = "|cFF888888"
        _G[slider_Frenzied:GetName().."Text"]:SetText(color_Frenzied.."血线: ".. MPDruidBearSaved.Frenzied_Value .."%|r")
    end
end)



position_y = position_y-40


-- 创建单选框 - 优先槌击
local checkButton_MangleFirst = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButtonMangleFirst", 20, position_y, "单体策略 槌击优先")
checkButton_MangleFirst:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.MangleFirst = 1
    else
        MPDruidBearSaved.MangleFirst = 0
    end
end)



-- 创建单选框 - 狂暴
local checkButton_Berserk = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton_Berserk", 340, position_y, "自动 狂暴")

local slider_Berserk = CreateFrame("Slider", ADDON_NAME.."Slider_Berserk", checkButton_Berserk, "OptionsSliderTemplate")
slider_Berserk:SetPoint("RIGHT", checkButton_Berserk, "RIGHT", 250, -2)
slider_Berserk:SetWidth(150) -- 拖动条长度
slider_Berserk:SetHeight(16) -- 拖动条高度

-- 设置数值范围（最小值0，最大值100，步长1）
slider_Berserk:SetMinMaxValues(0, 100)
slider_Berserk:SetValueStep(1)
slider_Berserk:SetValue(20) -- 默认值
MPCatUISliderRegionHide(slider_Berserk)

local color_Berserk = "|cFFFFD100"

_G[slider_Berserk:GetName().."Text"]:SetText(color_Berserk.."血线: 20%|r")
-- 值变化时的回调函数
slider_Berserk:SetScript("OnValueChanged", function()
    --print("Berserk当前值:", arg1)
    MPDruidBearSaved.Berserk_Value = arg1
    _G[slider_Berserk:GetName().."Text"]:SetText(color_Berserk.."血线: ".. arg1 .."%|r")
end)

-- 设置点击事件
checkButton_Berserk:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Berserk = 1
        color_Berserk = "|cFFFFD100"
        _G[slider_Berserk:GetName().."Text"]:SetText(color_Berserk.."血线: ".. MPDruidBearSaved.Berserk_Value .."%|r")
    else
        MPDruidBearSaved.Berserk = 0
        color_Berserk = "|cFF888888"
        _G[slider_Berserk:GetName().."Text"]:SetText(color_Berserk.."血线: ".. MPDruidBearSaved.Berserk_Value .."%|r")
    end
end)





position_y = position_y-40


-- boss再开爆发
local checkButton_Burst = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButtonBurst", 20, position_y, "爆发保留BOSS阶段 饰品 狂怒")
checkButton_Burst:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Burst = 1
    else
        MPDruidBearSaved.Burst = 0
    end
end)



-- 创建单选框 - 树皮术
local checkButton_Barkskin = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButton_Barkskin", 340, position_y, "自动 树皮术")

local slider_Barkskin = CreateFrame("Slider", ADDON_NAME.."Slider_Barkskin", checkButton_Barkskin, "OptionsSliderTemplate")
slider_Barkskin:SetPoint("RIGHT", checkButton_Barkskin, "RIGHT", 250, -2)
slider_Barkskin:SetWidth(150) -- 拖动条长度
slider_Barkskin:SetHeight(16) -- 拖动条高度

-- 设置数值范围（最小值0，最大值100，步长1）
slider_Barkskin:SetMinMaxValues(0, 100)
slider_Barkskin:SetValueStep(1)
slider_Barkskin:SetValue(20) -- 默认值
MPCatUISliderRegionHide(slider_Barkskin)

local color_Barkskin = "|cFFFFD100"

_G[slider_Barkskin:GetName().."Text"]:SetText(color_Barkskin.."血线: 20%|r")
-- 值变化时的回调函数
slider_Barkskin:SetScript("OnValueChanged", function()
    --print("Berserk当前值:", arg1)
    MPDruidBearSaved.Barkskin_Value = arg1
    _G[slider_Barkskin:GetName().."Text"]:SetText(color_Barkskin.."血线: ".. arg1 .."%|r")
end)

-- 设置点击事件
checkButton_Barkskin:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Barkskin = 1
        color_Barkskin = "|cFFFFD100"
        _G[slider_Barkskin:GetName().."Text"]:SetText(color_Barkskin.."血线: ".. MPDruidBearSaved.Barkskin_Value .."%|r")
    else
        MPDruidBearSaved.Barkskin = 0
        color_Barkskin = "|cFF888888"
        _G[slider_Barkskin:GetName().."Text"]:SetText(color_Barkskin.."血线: ".. MPDruidBearSaved.Barkskin_Value .."%|r")
    end
end)



position_y = position_y-40


-- 创建单选框 - 取消拯救
local checkButton_UnSalvation = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButtonUnSalvation", 20, position_y, "自动取消 拯救祝福")
checkButton_UnSalvation:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.UnSalvation = 1
    else
        MPDruidBearSaved.UnSalvation = 0
    end
end)

-- 魂能之速
local checkButton_Soulspeed = MPCreateCheckButton(CatUISettingsBearWindow, ADDON_NAME.."CheckButtonSoulspeed", 340, position_y, "自动 魂能之速 (BOSS时)")
checkButton_Soulspeed:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidBearSaved.Soulspeed = 1
    else
        MPDruidBearSaved.Soulspeed = 0
    end
end)





local myButton = MPCreateButton(CatUISettingsBearWindow, ADDON_NAME.."ButtonReset", "恢复默认值", 120, -44, 100, 22)
myButton:SetScript("OnClick", function()
    MPResetBearSettings()
    MPInitBearSettings()
end)


-- 添加提示内容区域
local TipText = CatUISettingsBearWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("BOTTOM", CatUISettingsBearWindow, "BOTTOM", 0, 9)
TipText:SetWidth(450)
TipText:SetTextColor(0.6, 0.6, 0.6)
TipText:SetJustifyH("CENTER")
TipText:SetText("宏命令 -  [ |cFFFF7D0A/beardps|r ]  [ 纯单体(无AOE技能) |cFFFF7D0A/bearone|r ]")



-- 配置文件版本号
local BearSettingsUIVersion = 9

function MPResetBearSettings()

    MPDruidBearSaved.Version = BearSettingsUIVersion

    -- 基本配置

    MPDruidBearSaved.Bear = 1
    MPDruidBearSaved.Trinket_Upper = 1
    MPDruidBearSaved.Trinket_Below = 1
    MPDruidBearSaved.Fury = 1
    MPDruidBearSaved.Swipe = 1
    MPDruidBearSaved.FaerieFire = 1
    MPDruidBearSaved.Demoralizing = 1
    MPDruidBearSaved.Target = 0

    -- 高级配置

    -- 治疗石、糖水茶
    MPDruidBearSaved.HealthStone = 1
    MPDruidBearSaved.HealthStone_Value = 30
    MPDruidBearSaved.HerbalTea = 1
    MPDruidBearSaved.HerbalTea_Value = 20
    MPDruidBearSaved.Frenzied = 0
    MPDruidBearSaved.Frenzied_Value = 20
    MPDruidBearSaved.Berserk = 0
    MPDruidBearSaved.Berserk_Value = 20
    MPDruidBearSaved.Barkskin = 0
    MPDruidBearSaved.Barkskin_Value = 30

    -- SuperWoW,UnitXP
    MPDruidBearSaved.SuperWoW = 1
    MPDruidBearSaved.UnitXP = 1

    MPDruidBearSaved.SwipeFirst = 1
    MPDruidBearSaved.MangleFirst = 0
    MPDruidBearSaved.Burst = 0
    MPDruidBearSaved.UnSalvation = 0
    MPDruidBearSaved.Soulspeed = 0

end

local function ToBoolean(value)
    if value==1 then
        return true
    end

    return false
end

local function InitBearSettingsPart1()
    checkButton_Bear:SetChecked(ToBoolean(MPDruidBearSaved.Bear))
    checkButton_Frenzied:SetChecked(ToBoolean(MPDruidBearSaved.Frenzied))
    checkButton_Berserk:SetChecked( ToBoolean(MPDruidBearSaved.Berserk) )
    checkButton_FaerieFire:SetChecked( ToBoolean(MPDruidBearSaved.FaerieFire) )
    checkButton_Trinket_Upper:SetChecked(ToBoolean(MPDruidBearSaved.Trinket_Upper))
    checkButton_Trinket_Below:SetChecked(ToBoolean(MPDruidBearSaved.Trinket_Below))
    checkButton_Target:SetChecked(ToBoolean(MPDruidBearSaved.Target))
    checkButton_Demoralizing:SetChecked(ToBoolean(MPDruidBearSaved.Demoralizing))
    checkButton_Fury:SetChecked(ToBoolean(MPDruidBearSaved.Fury))
    checkButton_Swipe:SetChecked(ToBoolean(MPDruidBearSaved.Swipe))

    checkButton_SuperWoW:SetChecked(ToBoolean(MPDruidBearSaved.SuperWoW))
    checkButton_UnitXP:SetChecked(ToBoolean(MPDruidBearSaved.UnitXP))
    checkButton_SwipeFirst:SetChecked(ToBoolean(MPDruidBearSaved.SwipeFirst))
    checkButton_MangleFirst:SetChecked(ToBoolean(MPDruidBearSaved.MangleFirst))
    checkButton_Burst:SetChecked(ToBoolean(MPDruidBearSaved.Burst))
    checkButton_UnSalvation:SetChecked(ToBoolean(MPDruidBearSaved.UnSalvation))
    checkButton_Soulspeed:SetChecked(ToBoolean(MPDruidBearSaved.Soulspeed))
end

function MPInitBearSettings()
    if not MPDruidBearSaved then
        MPDruidBearSaved = {}
        MPResetBearSettings()
    end

    if MPDruidBearSaved.Version ~= BearSettingsUIVersion then
        MPResetBearSettings()
    end

    InitBearSettingsPart1()

    checkButton_HealthStone:SetChecked(ToBoolean(MPDruidBearSaved.HealthStone))
    slider_HealthStone:SetValue(MPDruidBearSaved.HealthStone_Value)
    if MPDruidBearSaved.HealthStone==1 then
        color_HealthStone = "|cFFFFD100"
    else
        color_HealthStone = "|cFF888888"
    end
    _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."血线: ".. MPDruidBearSaved.HealthStone_Value .."%|r")

    checkButton_HerbalTea:SetChecked(MPDruidBearSaved.HerbalTea)
    slider_HerbalTea:SetValue(MPDruidBearSaved.HerbalTea_Value)
    if MPDruidBearSaved.HerbalTea==1 then
        color_HerbalTea = "|cFFFFD100"
    else
        color_HerbalTea = "|cFF888888"
    end
    _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: ".. MPDruidBearSaved.HerbalTea_Value .."%|r")

    checkButton_Frenzied:SetChecked(MPDruidBearSaved.Frenzied)
    slider_Frenzied:SetValue(MPDruidBearSaved.Frenzied_Value)
    if MPDruidBearSaved.Frenzied==1 then
        color_Frenzied = "|cFFFFD100"
    else
        color_Frenzied = "|cFF888888"
    end
    _G[slider_Frenzied:GetName().."Text"]:SetText(color_Frenzied.."血线: ".. MPDruidBearSaved.Frenzied_Value .."%|r")

    checkButton_Berserk:SetChecked(MPDruidBearSaved.Berserk)
    slider_Berserk:SetValue(MPDruidBearSaved.Berserk_Value)
    if MPDruidBearSaved.Berserk==1 then
        color_Berserk = "|cFFFFD100"
    else
        color_Berserk = "|cFF888888"
    end
    _G[slider_Berserk:GetName().."Text"]:SetText(color_Berserk.."血线: ".. MPDruidBearSaved.Berserk_Value .."%|r")

    checkButton_Barkskin:SetChecked(MPDruidBearSaved.Barkskin)
    slider_Barkskin:SetValue(MPDruidBearSaved.Barkskin_Value)
    if MPDruidBearSaved.Barkskin==1 then
        color_Barkskin = "|cFFFFD100"
    else
        color_Barkskin = "|cFF888888"
    end
    _G[slider_Barkskin:GetName().."Text"]:SetText(color_Barkskin.."血线: ".. MPDruidBearSaved.Barkskin_Value .."%|r")

end

