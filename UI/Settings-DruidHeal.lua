
-- 定义插件名称
local ADDON_NAME = "Settings-DruidHeal"


local function ToBoolean(value)
    if value==1 then
        return true
    end

    return false
end


-- 创建主框架
CatUISettingsDruidHealWindow = MPCreateFrame(ADDON_NAME.."Frame", 540, "|cFFFF7D0A设置 - 奶德|r")


local position_y = -50

-- 添加提示内容区域
local TipText = CatUISettingsDruidHealWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
TipText:SetWidth(250)
TipText:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE") -- 使用OUTLINE参数
TipText:SetTextColor(1, 0.8, 0)
TipText:SetJustifyH("LEFT")
TipText:SetText("基本配置")






local position_y = position_y-40

-- 创建单选框 - 生命之树形态
local checkButton_Shapeshift = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_Shapeshift:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
checkButton_Shapeshift:SetScale(0.8)

-- 添加文字标签
local checkText_Shapeshift = checkButton_Shapeshift:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_Shapeshift:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_Shapeshift:SetTextColor(1, 1, 1)
checkText_Shapeshift:SetPoint("LEFT", checkButton_Shapeshift, "LEFT", 34, 1)
checkText_Shapeshift:SetText("保持 生命之树形态")



-- 创建单选框 - 优先治疗目标
local checkButton_TargetFirst = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_TargetFirst:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 340, position_y)
checkButton_TargetFirst:SetScale(0.8)

-- 添加文字标签
local checkText_TargetFirst = checkButton_TargetFirst:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_TargetFirst:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_TargetFirst:SetTextColor(1, 1, 1)
checkText_TargetFirst:SetPoint("LEFT", checkButton_TargetFirst, "LEFT", 34, 1)
checkText_TargetFirst:SetText("优先治疗 目标")

-- 设置点击事件
checkButton_TargetFirst:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.TargetFirst = 1
    else
        MPDruidHealSaved.TargetFirst = 0
    end
end)




position_y = position_y-30

-- 创建单选框 - 愈合
local checkButton_Regrowth = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_Regrowth:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
checkButton_Regrowth:SetScale(0.8)
--checkButton_Regrowth:Disable()

-- 添加文字标签
local checkText_Regrowth = checkButton_Regrowth:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_Regrowth:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_Regrowth:SetTextColor(1, 1, 1)
checkText_Regrowth:SetPoint("LEFT", checkButton_Regrowth, "LEFT", 34, 1)
checkText_Regrowth:SetText("开启 愈合 (主技能，谨慎关闭)")

-- 设置点击事件
checkButton_Regrowth:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.Regrowth = 1
    else
        MPDruidHealSaved.Regrowth = 0
    end
end)

-- 创建单选框 - 优先治疗目标 的 目标
local checkButton_TargetTarget = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_TargetTarget:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 340, position_y)
checkButton_TargetTarget:SetScale(0.8)

-- 添加文字标签
local checkText_TargetTarget = checkButton_TargetTarget:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_TargetTarget:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_TargetTarget:SetTextColor(1, 1, 1)
checkText_TargetTarget:SetPoint("LEFT", checkButton_TargetTarget, "LEFT", 34, 1)
checkText_TargetTarget:SetText("优先治疗 目标 的 目标")

-- 设置点击事件
checkButton_TargetTarget:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.TargetTarget = 1
    else
        MPDruidHealSaved.TargetTarget = 0
    end
end)




position_y = position_y-30

-- 创建单选框 - 治疗之触
local checkButton_HealingTouch = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_HealingTouch:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
checkButton_HealingTouch:SetScale(0.8)

-- 添加文字标签
local checkText_HealingTouch = checkButton_HealingTouch:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_HealingTouch:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_HealingTouch:SetTextColor(1, 1, 1)
checkText_HealingTouch:SetPoint("LEFT", checkButton_HealingTouch, "LEFT", 34, 1)
checkText_HealingTouch:SetText("开启 治疗之触 (优先级>愈合)")

-- 设置点击事件
checkButton_HealingTouch:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.HealingTouch = 1
        MPDruidHealSaved.Shapeshift = 0
    else
        MPDruidHealSaved.HealingTouch = 0
    end
    checkButton_Shapeshift:SetChecked(ToBoolean(MPDruidHealSaved.Shapeshift))
    checkButton_HealingTouch:SetChecked(ToBoolean(MPDruidHealSaved.HealingTouch))

end)

-- 形态点击事件
checkButton_Shapeshift:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.Shapeshift = 1
        MPDruidHealSaved.HealingTouch = 0
    else
        MPDruidHealSaved.Shapeshift = 0
    end
    checkButton_Shapeshift:SetChecked(ToBoolean(MPDruidHealSaved.Shapeshift))
    checkButton_HealingTouch:SetChecked(ToBoolean(MPDruidHealSaved.HealingTouch))
end)

-- 创建单选框 - 优先治疗自己
local checkButton_SelfFirst = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_SelfFirst:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 340, position_y)
checkButton_SelfFirst:SetScale(0.8)

-- 添加文字标签
local checkText_SelfFirst = checkButton_SelfFirst:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_SelfFirst:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_SelfFirst:SetTextColor(1, 1, 1)
checkText_SelfFirst:SetPoint("LEFT", checkButton_SelfFirst, "LEFT", 34, 1)
checkText_SelfFirst:SetText("优先治疗 自己 (谨慎开启)")

-- 设置点击事件
checkButton_SelfFirst:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.SelfFirst = 1
    else
        MPDruidHealSaved.SelfFirst = 0
    end
end)




position_y = position_y-30


-- 创建单选框 - 迅捷治愈
local checkButton_Swiftmend = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_Swiftmend:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
checkButton_Swiftmend:SetScale(0.8)

-- 添加文字标签
local checkText_Swiftmend = checkButton_Swiftmend:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_Swiftmend:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_Swiftmend:SetTextColor(1, 1, 1)
checkText_Swiftmend:SetPoint("LEFT", checkButton_Swiftmend, "LEFT", 34, 1)
checkText_Swiftmend:SetText("开启 迅捷治愈")

-- 设置点击事件
checkButton_Swiftmend:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.Swiftmend = 1
    else
        MPDruidHealSaved.Swiftmend = 0
    end
end)


-- 创建单选框 - 治疗大团
local checkButton_ScanTeam = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_ScanTeam:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 340, position_y)
checkButton_ScanTeam:SetScale(0.8)

-- 添加文字标签
local checkText_ScanTeam = checkButton_ScanTeam:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_ScanTeam:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_ScanTeam:SetTextColor(1, 1, 1)
checkText_ScanTeam:SetPoint("LEFT", checkButton_ScanTeam, "LEFT", 34, 1)
checkText_ScanTeam:SetText("扫描治疗大团 (血量最低)")

-- 设置点击事件
checkButton_ScanTeam:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.ScanTeam = 1
    else
        MPDruidHealSaved.ScanTeam = 0
    end
end)



position_y = position_y-30

-- 创建单选框 - 移动回春
local checkButton_MoveRejuvenation = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_MoveRejuvenation:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
checkButton_MoveRejuvenation:SetScale(0.8)

-- 添加文字标签
local checkText_MoveRejuvenation = checkButton_MoveRejuvenation:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_MoveRejuvenation:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_MoveRejuvenation:SetTextColor(1, 1, 1)
checkText_MoveRejuvenation:SetPoint("LEFT", checkButton_MoveRejuvenation, "LEFT", 34, 1)
checkText_MoveRejuvenation:SetText("开启 回春术 (移动时)")

-- 设置点击事件
checkButton_MoveRejuvenation:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.MoveRejuvenation = 1
    else
        MPDruidHealSaved.MoveRejuvenation = 0
    end
end)


-- 创建单选框 - Tip
local checkButton_Tip = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_Tip:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 340, position_y)
checkButton_Tip:SetScale(0.8)

-- 添加文字标签
local checkText_Tip = checkButton_Tip:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_Tip:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_Tip:SetTextColor(1, 1, 1)
checkText_Tip:SetPoint("LEFT", checkButton_Tip, "LEFT", 34, 1)
checkText_Tip:SetText("开启 提示信息")

-- 设置点击事件
checkButton_Tip:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.Tip = 1
    else
        MPDruidHealSaved.Tip = 0
    end
end)


position_y = position_y-30

-- 创建单选框 - 重叠愈合
local checkButton_RegrowthAgain = CreateFrame("CheckButton", ADDON_NAME.."CheckButton", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_RegrowthAgain:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
checkButton_RegrowthAgain:SetScale(0.8)

-- 添加文字标签
local checkText_RegrowthAgain = checkButton_RegrowthAgain:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_RegrowthAgain:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_RegrowthAgain:SetTextColor(1, 1, 1)
checkText_RegrowthAgain:SetPoint("LEFT", checkButton_RegrowthAgain, "LEFT", 34, 1)
checkText_RegrowthAgain:SetText("开启 百花齐放 (树形态)")

-- 设置点击事件
checkButton_RegrowthAgain:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.RegrowthAgain = 1
    else
        MPDruidHealSaved.RegrowthAgain = 0
    end
end)


position_y = position_y - 50

--起始治疗
local slider_Begin_Value = CreateFrame("Slider", ADDON_NAME.."SliderBegin_Value", CatUISettingsDruidHealWindow, "OptionsSliderTemplate")
slider_Begin_Value:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y+40)
slider_Begin_Value:SetWidth(220) -- 拖动条长度
slider_Begin_Value:SetHeight(16) -- 拖动条高度

slider_Begin_Value:SetMinMaxValues(80, 99.5)
slider_Begin_Value:SetValueStep(0.5)
slider_Begin_Value:SetValue(99.5) -- 默认值
MPCatUISliderRegionHide(slider_Begin_Value)

_G[slider_Begin_Value:GetName().."Text"]:SetText("起始治疗 血线：99.5%")
_G[slider_Begin_Value:GetName().."Low"]:Hide()
_G[slider_Begin_Value:GetName().."High"]:Hide()

-- 值变化时的回调函数
slider_Begin_Value:SetScript("OnValueChanged", function()
    _G[slider_Begin_Value:GetName().."Text"]:SetText("起始治疗 血线："..arg1.."%")
    MPDruidHealSaved.Begin_Value = arg1
end)




-- 高级



position_y = position_y

-- 添加提示内容区域
local TipText1 = CatUISettingsDruidHealWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText1:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
TipText1:SetWidth(250)
TipText1:SetFont("Fonts\\FRIZQT__.TTF", 12, "OUTLINE") -- 使用OUTLINE参数
TipText1:SetTextColor(1, 0.8, 0)
TipText1:SetJustifyH("LEFT")
TipText1:SetText("高级配置")


position_y = position_y-100


-- 创建单选框 - superwow
local checkButton_SuperWoW = CreateFrame("CheckButton", ADDON_NAME.."CheckButtonSuperWow", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_SuperWoW:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
checkButton_SuperWoW:SetScale(0.8)
checkButton_SuperWoW:Disable()

-- 添加文字标签
local checkText_SuperWoW = checkButton_SuperWoW:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_SuperWoW:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_SuperWoW:SetTextColor(1, 1, 1)
checkText_SuperWoW:SetPoint("LEFT", checkButton_SuperWoW, "LEFT", 34, 1)
checkText_SuperWoW:SetText("适配SuperWoW模组 (不可关闭)")

-- 设置点击事件
checkButton_SuperWoW:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.SuperWoW = 1
    else
        MPDruidHealSaved.SuperWoW = 0
    end
end)


-- 创建单选框 - 治疗石
local checkButton_HealthStone = CreateFrame("CheckButton", ADDON_NAME.."CheckButton_HealthStone", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_HealthStone:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 340, position_y)
checkButton_HealthStone:SetScale(0.8)

-- 添加文字标签
local checkText_HealthStone = checkButton_HealthStone:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_HealthStone:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_HealthStone:SetTextColor(1, 1, 1)
checkText_HealthStone:SetPoint("LEFT", checkButton_HealthStone, "LEFT", 34, 1)
checkText_HealthStone:SetText("自动 治疗石")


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
_G[slider_HealthStone:GetName().."Low"]:Hide()
_G[slider_HealthStone:GetName().."High"]:Hide()
-- 值变化时的回调函数
slider_HealthStone:SetScript("OnValueChanged", function()
    --print("HealthStone当前值:", arg1)
    MPDruidHealSaved.HealthStone_Value = arg1
    _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."血线: ".. MPDruidHealSaved.HealthStone_Value .."%|r")
end)

-- 设置点击事件
checkButton_HealthStone:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.HealthStone = 1
        color_HealthStone = "|cFFFFD100"
        _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."血线: ".. MPDruidHealSaved.HealthStone_Value .."%|r")
    else
        MPDruidHealSaved.HealthStone = 0
        color_HealthStone = "|cFF888888"
        _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."血线: ".. MPDruidHealSaved.HealthStone_Value .."%|r")
    end
end)


position_y = position_y-40


-- 创建单选框 - 暴力治疗
local checkButton_Force = CreateFrame("CheckButton", ADDON_NAME.."CheckButtonUnitXP", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_Force:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
checkButton_Force:SetScale(0.8)

-- 添加文字标签
local checkText_Force = checkButton_Force:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_Force:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_Force:SetTextColor(1, 1, 1)
checkText_Force:SetPoint("LEFT", checkButton_Force, "LEFT", 34, 1)
checkText_Force:SetText("启用 暴力治疗 (强制最高等级)")

-- 设置点击事件
checkButton_Force:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.Force = 1
    else
        MPDruidHealSaved.Force = 0
    end
end)


--[[
-- 愈合 血线
local slider_Regrowth_Value = CreateFrame("Slider", ADDON_NAME.."SliderRegrowth_Value", CatUISettingsDruidHealWindow, "OptionsSliderTemplate")
slider_Regrowth_Value:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y+40)
slider_Regrowth_Value:SetWidth(220) -- 拖动条长度
slider_Regrowth_Value:SetHeight(16) -- 拖动条高度

slider_Regrowth_Value:SetMinMaxValues(10, 99)
slider_Regrowth_Value:SetValueStep(1)
slider_Regrowth_Value:SetValue(90) -- 默认值
MPCatUISliderRegionHide(slider_Regrowth_Value)

_G[slider_Regrowth_Value:GetName().."Text"]:SetText("愈合 血线：99%")
_G[slider_Regrowth_Value:GetName().."Low"]:Hide()
_G[slider_Regrowth_Value:GetName().."High"]:Hide()

-- 值变化时的回调函数
slider_Regrowth_Value:SetScript("OnValueChanged", function()
    --print("Ferocious当前值:", arg1)
    _G[slider_Regrowth_Value:GetName().."Text"]:SetText("愈合 血线："..arg1.."%")
    MPDruidHealSaved.Regrowth_Value = arg1
end)

]]


-- 创建单选框 - 草药茶
local checkButton_HerbalTea = CreateFrame("CheckButton", ADDON_NAME.."CheckButton_HerbalTea", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_HerbalTea:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 340, position_y)
checkButton_HerbalTea:SetScale(0.8)

-- 添加文字标签
local checkText_HerbalTea = checkButton_HerbalTea:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_HerbalTea:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_HerbalTea:SetTextColor(1, 1, 1)
checkText_HerbalTea:SetPoint("LEFT", checkButton_HerbalTea, "LEFT", 34, 1)
checkText_HerbalTea:SetText("自动 草药茶")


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
_G[slider_HerbalTea:GetName().."Low"]:Hide()
_G[slider_HerbalTea:GetName().."High"]:Hide()
-- 值变化时的回调函数
slider_HerbalTea:SetScript("OnValueChanged", function()
    --print("HerbalTea当前值:", arg1)
    MPDruidHealSaved.HerbalTea_Value = arg1
    _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: ".. MPDruidHealSaved.HerbalTea_Value .."%|r")
end)

-- 设置点击事件
checkButton_HerbalTea:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.HerbalTea = 1
        color_HerbalTea = "|cFFFFD100"
        _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: ".. MPDruidHealSaved.HerbalTea_Value .."%|r")
    else
        MPDruidHealSaved.HerbalTea = 0
        color_HerbalTea = "|cFF888888"
        _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: ".. MPDruidHealSaved.HerbalTea_Value .."%|r")
    end
end)


position_y = position_y - 40


-- 创建单选框 - 溢出治疗
local checkButton_Overflow = CreateFrame("CheckButton", ADDON_NAME.."CheckButtonForce", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_Overflow:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y)
checkButton_Overflow:SetScale(0.8)

-- 添加文字标签
local checkText_Overflow = checkButton_Overflow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_Overflow:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_Overflow:SetTextColor(1, 1, 1)
checkText_Overflow:SetPoint("LEFT", checkButton_Overflow, "LEFT", 34, 1)
checkText_Overflow:SetText("启用 溢出治疗时打断施法")

-- 设置点击事件
checkButton_Overflow:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.Overflow = 1
    else
        MPDruidHealSaved.Overflow = 0
    end
end)


-- 创建单选框 - 草药茶 蓝量
local checkButton_HerbalTeaMana = CreateFrame("CheckButton", ADDON_NAME.."CheckButton_HerbalTeaMana", CatUISettingsDruidHealWindow, "UICheckButtonTemplate")
checkButton_HerbalTeaMana:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 340, position_y)
checkButton_HerbalTeaMana:SetScale(0.8)

-- 添加文字标签
local checkText_HerbalTeaMana = checkButton_HerbalTeaMana:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
checkText_HerbalTeaMana:SetFont("Fonts\\FRIZQT__.TTF", 16, "OUTLINE")
checkText_HerbalTeaMana:SetTextColor(1, 1, 1)
checkText_HerbalTeaMana:SetPoint("LEFT", checkButton_HerbalTeaMana, "LEFT", 34, 1)
checkText_HerbalTeaMana:SetText("自动 草药茶")


local slider_HerbalTeaMana = CreateFrame("Slider", ADDON_NAME.."Slider_HerbalTeaMana", checkButton_HerbalTeaMana, "OptionsSliderTemplate")
slider_HerbalTeaMana:SetPoint("RIGHT", checkButton_HerbalTeaMana, "RIGHT", 250, -2)
slider_HerbalTeaMana:SetWidth(150) -- 拖动条长度
slider_HerbalTeaMana:SetHeight(16) -- 拖动条高度

-- 设置数值范围（最小值0，最大值100，步长1）
slider_HerbalTeaMana:SetMinMaxValues(0, 100)
slider_HerbalTeaMana:SetValueStep(1)
slider_HerbalTeaMana:SetValue(20) -- 默认值
MPCatUISliderRegionHide(slider_HerbalTeaMana)

local color_HerbalTeaMana = "|cFFFFD100"

_G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."蓝量: 20%|r")
_G[slider_HerbalTeaMana:GetName().."Low"]:Hide()
_G[slider_HerbalTeaMana:GetName().."High"]:Hide()
-- 值变化时的回调函数
slider_HerbalTeaMana:SetScript("OnValueChanged", function()
    --print("HerbalTea当前值:", arg1)
    MPDruidHealSaved.HerbalTeaMana_Value = arg1
    _G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."蓝量: ".. MPDruidHealSaved.HerbalTeaMana_Value .."%|r")
end)

-- 设置点击事件
checkButton_HerbalTeaMana:SetScript("OnClick", function(self)
    if this:GetChecked() then
        MPDruidHealSaved.HerbalTeaMana = 1
        color_HerbalTeaMana = "|cFFFFD100"
        _G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."蓝量: ".. MPDruidHealSaved.HerbalTeaMana_Value .."%|r")
    else
        MPDruidHealSaved.HerbalTeaMana = 0
        color_HerbalTeaMana = "|cFF888888"
        _G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."蓝量: ".. MPDruidHealSaved.HerbalTeaMana_Value .."%|r")
    end
end)

position_y = position_y+40





--[[
position_y = position_y-40


-- 回春术 血线
local slider_Rejuvenation_Value = CreateFrame("Slider", ADDON_NAME.."SliderRejuvenation_Value", CatUISettingsDruidHealWindow, "OptionsSliderTemplate")
slider_Rejuvenation_Value:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y+40)
slider_Rejuvenation_Value:SetWidth(220) -- 拖动条长度
slider_Rejuvenation_Value:SetHeight(16) -- 拖动条高度

slider_Rejuvenation_Value:SetMinMaxValues(10, 99)
slider_Rejuvenation_Value:SetValueStep(1)
slider_Rejuvenation_Value:SetValue(90) -- 默认值
MPCatUISliderRegionHide(slider_Rejuvenation_Value)

_G[slider_Rejuvenation_Value:GetName().."Text"]:SetText("回春术 血线：90%")
_G[slider_Rejuvenation_Value:GetName().."Low"]:Hide()
_G[slider_Rejuvenation_Value:GetName().."High"]:Hide()

-- 值变化时的回调函数
slider_Rejuvenation_Value:SetScript("OnValueChanged", function()
    --print("Ferocious当前值:", arg1)
    _G[slider_Rejuvenation_Value:GetName().."Text"]:SetText("回春术 血线："..arg1.."%")
    MPDruidHealSaved.Rejuvenation_Value = arg1
end)
]]

position_y = position_y-50

-- 百花齐放 血线
local slider_RegrowthAgain_Value = CreateFrame("Slider", ADDON_NAME.."SliderRegrowthAgain_Value", CatUISettingsDruidHealWindow, "OptionsSliderTemplate")
slider_RegrowthAgain_Value:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y+40)
slider_RegrowthAgain_Value:SetWidth(220) -- 拖动条长度
slider_RegrowthAgain_Value:SetHeight(16) -- 拖动条高度

slider_RegrowthAgain_Value:SetMinMaxValues(10, 99)
slider_RegrowthAgain_Value:SetValueStep(1)
slider_RegrowthAgain_Value:SetValue(50) -- 默认值
MPCatUISliderRegionHide(slider_RegrowthAgain_Value)

_G[slider_RegrowthAgain_Value:GetName().."Text"]:SetText("百花齐放 血线：50%")
_G[slider_RegrowthAgain_Value:GetName().."Low"]:Hide()
_G[slider_RegrowthAgain_Value:GetName().."High"]:Hide()

-- 值变化时的回调函数
slider_RegrowthAgain_Value:SetScript("OnValueChanged", function()
    --print("Ferocious当前值:", arg1)
    _G[slider_RegrowthAgain_Value:GetName().."Text"]:SetText("百花齐放 血线："..arg1.."%")
    MPDruidHealSaved.RegrowthAgain_Value = arg1
end)



position_y = position_y-40

-- 迅捷治愈 血线
local slider_Swiftmend_Value = CreateFrame("Slider", ADDON_NAME.."SliderSwiftmend_Value", CatUISettingsDruidHealWindow, "OptionsSliderTemplate")
slider_Swiftmend_Value:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 20, position_y+40)
slider_Swiftmend_Value:SetWidth(220) -- 拖动条长度
slider_Swiftmend_Value:SetHeight(16) -- 拖动条高度

slider_Swiftmend_Value:SetMinMaxValues(10, 99)
slider_Swiftmend_Value:SetValueStep(1)
slider_Swiftmend_Value:SetValue(20) -- 默认值
MPCatUISliderRegionHide(slider_Swiftmend_Value)

_G[slider_Swiftmend_Value:GetName().."Text"]:SetText("迅捷治愈 血线：20%")
_G[slider_Swiftmend_Value:GetName().."Low"]:Hide()
_G[slider_Swiftmend_Value:GetName().."High"]:Hide()

-- 值变化时的回调函数
slider_Swiftmend_Value:SetScript("OnValueChanged", function()
    --print("Ferocious当前值:", arg1)
    _G[slider_Swiftmend_Value:GetName().."Text"]:SetText("迅捷治愈 血线："..arg1.."%")
    MPDruidHealSaved.Swiftmend_Value = arg1
end)





-- 创建按钮
local myButton = CreateFrame("Button", ADDON_NAME.."ButtonReset", CatUISettingsDruidHealWindow, "UIPanelButtonTemplate")
myButton:SetPoint("TOPLEFT", CatUISettingsDruidHealWindow, "TOPLEFT", 120, -44)
myButton:SetWidth(100)
myButton:SetHeight(22)
myButton:SetFont("Fonts\\FRIZQT__.TTF", 12)
myButton:SetText("恢复默认值")

-- 调整按钮纹理
myButton:SetNormalTexture("Interface\\Buttons\\UI-Panel-Button-Up")
myButton:SetHighlightTexture("Interface\\Buttons\\UI-Panel-Button-Highlight")
myButton:SetPushedTexture("Interface\\Buttons\\UI-Panel-Button-Down")
myButton:SetDisabledTexture("Interface\\Buttons\\UI-Panel-Button-Disabled")
-- 按钮点击事件
myButton:SetScript("OnClick", function()
    MPResetDruidHealSettings()
    MPInitDruidHealSettings()
end)


-- 添加提示内容区域
local TipText = CatUISettingsDruidHealWindow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
TipText:SetPoint("BOTTOM", CatUISettingsDruidHealWindow, "BOTTOM", 0, 9)
TipText:SetWidth(450)
TipText:SetTextColor(0.6, 0.6, 0.6)
TipText:SetJustifyH("CENTER")
TipText:SetText("宏命令 -  [ |cFFFF7D0A/dheal|r ]")



-- 配置文件版本号
local DruidHealSettingsUIVersion = 12

function MPResetDruidHealSettings()

    MPDruidHealSaved.Version = DruidHealSettingsUIVersion

    -- 基本配置

    MPDruidHealSaved.Shapeshift = 1
    MPDruidHealSaved.MoveRejuvenation = 1
    MPDruidHealSaved.Regrowth = 1
    MPDruidHealSaved.HealingTouch = 0
    MPDruidHealSaved.Swiftmend = 1
    MPDruidHealSaved.Tip = 1
    MPDruidHealSaved.TargetFirst = 1
    MPDruidHealSaved.TargetTarget = 1
    MPDruidHealSaved.SelfFirst = 0
    MPDruidHealSaved.ScanTeam = 1
    MPDruidHealSaved.RegrowthAgain = 0
    MPDruidHealSaved.Force = 0
    MPDruidHealSaved.Overflow = 0

    MPDruidHealSaved.Begin_Value = 99.5

    -- 高级配置

    -- 治疗石、糖水茶
    MPDruidHealSaved.HealthStone = 1
    MPDruidHealSaved.HealthStone_Value = 30
    MPDruidHealSaved.HerbalTea = 1
    MPDruidHealSaved.HerbalTea_Value = 20
    MPDruidHealSaved.HerbalTeaMana = 0
    MPDruidHealSaved.HerbalTeaMana_Value = 20

    -- SuperWoW,UnitXP
    MPDruidHealSaved.SuperWoW = 1
    MPDruidHealSaved.UnitXP = 1

    MPDruidHealSaved.Regrowth_Value = 99
    MPDruidHealSaved.Rejuvenation_Value = 99
    MPDruidHealSaved.Swiftmend_Value = 40
    MPDruidHealSaved.RegrowthAgain_Value = 50
end


function MPInitDruidHealSettings()
    if not MPDruidHealSaved then
        MPDruidHealSaved = {}
        MPResetDruidHealSettings()
    end

    if MPDruidHealSaved.Version ~= DruidHealSettingsUIVersion then
        MPResetDruidHealSettings()
    end

    checkButton_Shapeshift:SetChecked(ToBoolean(MPDruidHealSaved.Shapeshift))
    checkButton_MoveRejuvenation:SetChecked( ToBoolean(MPDruidHealSaved.MoveRejuvenation) )
    checkButton_Regrowth:SetChecked( ToBoolean(MPDruidHealSaved.Regrowth) )
    checkButton_HealingTouch:SetChecked( ToBoolean(MPDruidHealSaved.HealingTouch) )
    checkButton_Swiftmend:SetChecked(ToBoolean(MPDruidHealSaved.Swiftmend))
    checkButton_RegrowthAgain:SetChecked(ToBoolean(MPDruidHealSaved.RegrowthAgain))

    checkButton_TargetFirst:SetChecked(ToBoolean(MPDruidHealSaved.TargetFirst))
    checkButton_TargetTarget:SetChecked(ToBoolean(MPDruidHealSaved.TargetTarget))
    checkButton_SelfFirst:SetChecked(ToBoolean(MPDruidHealSaved.SelfFirst))
    checkButton_ScanTeam:SetChecked(ToBoolean(MPDruidHealSaved.ScanTeam))
    checkButton_Tip:SetChecked(ToBoolean(MPDruidHealSaved.Tip))

    checkButton_SuperWoW:SetChecked(ToBoolean(MPDruidHealSaved.SuperWoW))
    checkButton_Force:SetChecked(ToBoolean(MPDruidHealSaved.Force))
    checkButton_Overflow:SetChecked(ToBoolean(MPDruidHealSaved.Overflow))

    checkButton_HealthStone:SetChecked(ToBoolean(MPDruidHealSaved.HealthStone))
    slider_HealthStone:SetValue(MPDruidHealSaved.HealthStone_Value)
    if MPDruidHealSaved.HealthStone==1 then
        color_HealthStone = "|cFFFFD100"
    else
        color_HealthStone = "|cFF888888"
    end
    _G[slider_HealthStone:GetName().."Text"]:SetText(color_HealthStone.."血线: ".. MPDruidHealSaved.HealthStone_Value .."%|r")

    checkButton_HerbalTea:SetChecked(MPDruidHealSaved.HerbalTea)
    slider_HerbalTea:SetValue(MPDruidHealSaved.HerbalTea_Value)
    if MPDruidHealSaved.HerbalTea==1 then
        color_HerbalTea = "|cFFFFD100"
    else
        color_HerbalTea = "|cFF888888"
    end
    _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: ".. MPDruidHealSaved.HerbalTea_Value .."%|r")

    checkButton_HerbalTea:SetChecked(MPDruidHealSaved.HerbalTea)
    slider_HerbalTea:SetValue(MPDruidHealSaved.HerbalTea_Value)
    if MPDruidHealSaved.HerbalTea==1 then
        color_HerbalTea = "|cFFFFD100"
    else
        color_HerbalTea = "|cFF888888"
    end
    _G[slider_HerbalTea:GetName().."Text"]:SetText(color_HerbalTea.."血线: ".. MPDruidHealSaved.HerbalTea_Value .."%|r")

    checkButton_HerbalTeaMana:SetChecked(MPDruidHealSaved.HerbalTeaMana)
    slider_HerbalTeaMana:SetValue(MPDruidHealSaved.HerbalTeaMana_Value)
    if MPDruidHealSaved.HerbalTeaMana==1 then
        color_HerbalTeaMana = "|cFFFFD100"
    else
        color_HerbalTeaMana = "|cFF888888"
    end
    _G[slider_HerbalTeaMana:GetName().."Text"]:SetText(color_HerbalTeaMana.."蓝量: ".. MPDruidHealSaved.HerbalTeaMana_Value .."%|r")

    --slider_Regrowth_Value:SetValue(MPDruidHealSaved.Regrowth_Value)
    --slider_Rejuvenation_Value:SetValue(MPDruidHealSaved.Rejuvenation_Value)
    slider_RegrowthAgain_Value:SetValue(MPDruidHealSaved.RegrowthAgain_Value)
    slider_Swiftmend_Value:SetValue(MPDruidHealSaved.Swiftmend_Value)

    slider_Begin_Value:SetValue(MPDruidHealSaved.Begin_Value)

end

