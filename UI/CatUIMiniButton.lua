local ADDON_NAME = "CatMinimapButton"


-- 创建小地图按钮
local miniButton = CreateFrame("Button", ADDON_NAME.."Frame", Minimap)
miniButton:SetFrameStrata("HIGH")
miniButton:SetWidth(32)  -- 按钮大小
miniButton:SetHeight(32)
miniButton:RegisterForClicks("LeftButtonUp", "RightButtonUp")
miniButton:SetFrameLevel(1)

-- 设置初始位置（小地图右侧）
miniButton:SetPoint("CENTER", Minimap, "CENTER", 80, 0)

function MPInitMiniButton()
    if MPPublicSaved and MPPublicSaved.MiniButtonX and MPPublicSaved.MiniButtonY then
        -- 设置存储位置
        miniButton:SetPoint("CENTER", Minimap, "CENTER", MPPublicSaved.MiniButtonX, MPPublicSaved.MiniButtonY)
    else
        -- 设置初始位置（小地图右侧）
        miniButton:SetPoint("CENTER", Minimap, "CENTER", 54, -58)
    end
end

-- ==========================================
-- 1. 圆形背景（修复版）
-- ==========================================
miniButton.background = miniButton:CreateTexture(nil, "BACKGROUND")
miniButton.background:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcons")  -- 使用团队标记图标集
miniButton.background:SetTexCoord(0.5, 1, 0.5, 1)  -- 选择紫色圆形部分
miniButton.background:SetWidth(24)  -- 与按钮同尺寸
miniButton.background:SetHeight(24)
miniButton.background:SetPoint("CENTER", 0, 0)

-- ==========================================
-- 2. 中心图标（调整尺寸）
-- ==========================================
miniButton.icon = miniButton:CreateTexture(nil, "ARTWORK")
miniButton.icon:SetTexture("Interface\\Icons\\inv_pet_cats_siamesecat")
miniButton.icon:SetWidth(24)  -- 比背景小
miniButton.icon:SetHeight(24)
miniButton.icon:SetPoint("CENTER", 0, 0)

-- ==========================================
-- 3. 悬停高亮效果
-- ==========================================
miniButton.highlight = miniButton:CreateTexture(nil, "HIGHLIGHT")
miniButton.highlight:SetTexture("Interface\\Buttons\\ButtonHilight-Square")
miniButton.highlight:SetBlendMode("ADD")
miniButton.highlight:SetWidth(24)  -- 与背景同尺寸
miniButton.highlight:SetHeight(24)
miniButton.highlight:SetPoint("CENTER", 0, 0)

-- ==========================================
-- 4. 使按钮围绕小地图拖动
-- ==========================================
miniButton:SetMovable(true)
miniButton:RegisterForDrag("LeftButton")

miniButton:SetScript("OnDragStart", function()
    this.isDragging = true
end)

miniButton:SetScript("OnDragStop", function()
    this.isDragging = false
end)

miniButton:SetScript("OnUpdate", function()
    if this.isDragging then
        local mx, my = Minimap:GetCenter()
        local px, py = GetCursorPosition()
        mx = mx * UIParent:GetScale()
        my = my * UIParent:GetScale()
        
        -- 计算角度并保持在小地图周围
        local angle = math.atan2(py - my, px - mx)
        local x = math.cos(angle) * 80
        local y = math.sin(angle) * 80
        
        this:ClearAllPoints()
        this:SetPoint("CENTER", Minimap, "CENTER", x, y)

        MPPublicSaved.MiniButtonX = x
        MPPublicSaved.MiniButtonY = y
    end
end)
--[[
-- ==========================================
-- 5. 点击功能
-- ==========================================
miniButton:SetScript("OnClick", function(self, button)

    -- 两个窗口都关闭
    if not CatDebugWindow:IsShown() or not CatUISettingsCatWindow:IsShown() then

        CatDebugWindow:Show()

        -- 根据职业打开相关窗口
        local _, englishClass = UnitClass("player")
        if englishClass == "DRUID" then
            MPInitCatSettings()
            CatUISettingsCatWindow:Show()
        end

    elseif CatDebugWindow:IsShown() and CatUISettingsCatWindow:IsShown() then
        CatDebugWindow:Hide()
        CatUISettingsCatWindow:Hide()
    end

end)
]]

function MPCatSettingsCloseAll()

    -- saved tags
    if not MPPublicSaved then
        MPPublicSaved = {}
    end

    MPInitCatSettings()
    MPInitBearSettings()
    MPInitBoomieSettings()
    MPInitDruidHealSettings()
    MPInitMultiTargetDotSettings()

    CatUISettingsCatWindow:Hide()
    CatUISettingsCatWindow:ClearAllPoints()
    CatUISettingsCatWindow:SetPoint("CENTER", UIParent, "CENTER", 0, 0)

    CatUISettingsBearWindow:Hide()
    CatUISettingsBearWindow:ClearAllPoints()
    CatUISettingsBearWindow:SetPoint("CENTER", UIParent, "CENTER", 0, 0)

    CatUISettingsBoomieWindow:Hide()
    CatUISettingsBoomieWindow:ClearAllPoints()
    CatUISettingsBoomieWindow:SetPoint("CENTER", UIParent, "CENTER", 0, 0)

    CatUISettingsDruidHealWindow:Hide()
    CatUISettingsDruidHealWindow:ClearAllPoints()
    CatUISettingsDruidHealWindow:SetPoint("CENTER", UIParent, "CENTER", 0, 0)


    CatUISettingsMultiTargetDot:Hide()
    CatUISettingsMultiTargetDot:ClearAllPoints()
    CatUISettingsMultiTargetDot:SetPoint("CENTER", UIParent, "CENTER", 0, 0)

    if MPPublicSaved and MPPublicSaved.MeleeWindowDisplay and MPPublicSaved.MeleeWindowDisplay==1 then
        CatUIMelee:Show()
    end

    CatUISettingsCatMenu:Hide()
    CatUISettingsCatMenu:ClearAllPoints()
    CatUISettingsCatMenu:SetPoint("CENTER", UIParent, "CENTER", 0, 0)

    MPInitMenuSettings()

end

-- ==========================================
-- 菜单功能
-- ==========================================
function MPCreateMiniButtonMenu()

    local dropdown = CreateFrame("Frame", "CatMinimapButtonDropdown", miniButton, "UIDropDownMenuTemplate")

    -- 修改下拉菜单外观为Tooltip风格
    local backdrop = {
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true,
        tileSize = 16,
        edgeSize = 16,
        insets = { left = 4, right = 4, top = 4, bottom = 4 }
    }
    
    dropdown:SetBackdrop(backdrop)
    dropdown:SetBackdropColor(0, 0, 0, 0.8)
    dropdown:SetBackdropBorderColor(0.8, 0.6, 0, 1)

    dropdown:SetFrameStrata("TOOLTIP")
    
    
    local function InitializeMenu(level)
        -- 标题
        local info = {}
        info.isTitle = 1
        info.text = "Cat meow！one-button macros"
        info.notCheckable = 1
        UIDropDownMenu_AddButton(info)

        if MPPlayerClass == "DRUID" then
      
            -- 猫德一键宏
            info = {}
            info.text = "|cFFFF7D0ADruid - Cat|r"
            info.notCheckable = 1
            info.func = function() MPCatSettingsCloseAll() CatUISettingsCatWindow:Show() end
            UIDropDownMenu_AddButton(info)

            -- 熊德一键宏
            info = {}
            info.text = "|cFFFF7D0ADruid - Bear|r"
            info.notCheckable = 1
            info.func = function() MPCatSettingsCloseAll() CatUISettingsBearWindow:Show() end
            UIDropDownMenu_AddButton(info)

            -- 鸟德一键宏
            info = {}
            info.text = "|cFFFF7D0ADruid - Boomkin|r"
            info.notCheckable = 1
            info.func = function() MPCatSettingsCloseAll() CatUISettingsBoomieWindow:Show() end
            UIDropDownMenu_AddButton(info)

            -- 奶德一键宏
            info = {}
            info.text = "|cFFFF7D0ADruid - Heal|r"
            info.notCheckable = 1
            info.func = function() MPCatSettingsCloseAll() CatUISettingsDruidHealWindow:Show() end
            UIDropDownMenu_AddButton(info)

        end

        -- 打开多线DOT
        info = {}
        info.text = "|cFFDD4080General - MultiTargetDOT|r"
        info.notCheckable = 1
        info.func = function() MPCatSettingsCloseAll() CatUISettingsMultiTargetDot:Show() end
        UIDropDownMenu_AddButton(info)

        -- 打开近战距离
        info = {}
        info.text = "|cFFDD4080General - MeleeDisplay|r"
        info.notCheckable = 1
        info.func = function()
            if not UnitXP_SP3 then
                DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."UnitXP module not found，cannot enable melee window display！")
            else
                MPCatSettingsCloseAll() 
                CatUIMelee:Show() 
                MPPublicSaved.MeleeWindowDisplay=1 
            end
        end
        UIDropDownMenu_AddButton(info)

        -- 打开监视窗口
        info = {}
        info.text = "|cFFDD4080General - DebugWindow|r"
        info.notCheckable = 1
        info.func = function() CatDebugWindow:Show() MPPublicSaved.DebugWindowDisplay=1 end
        UIDropDownMenu_AddButton(info)

       -- 分隔线
        info = {}
        info.disabled = 1
        UIDropDownMenu_AddButton(info)

        -- 关闭所有窗口
        info = {}
        info.text = "Close all windows"
        info.notCheckable = 1
        info.func = function() 
            MPCatSettingsCloseAll()
            CatDebugWindow:Hide()
            MPPublicSaved.DebugWindowDisplay=0
        end
        UIDropDownMenu_AddButton(info)
    end

    UIDropDownMenu_Initialize(dropdown, InitializeMenu)
    return dropdown
end

-- 点击显示菜单
miniButton:SetScript("OnClick", function(self, button)

    if arg1 == "LeftButton" then
        if CatUISettingsCatMenu:IsVisible() then
            DEFAULT_CHAT_FRAME:AddMessage(MPTipsColor.."menu visible")
            MPCatSettingsCloseAll()
        else
            MPCatSettingsCloseAll()
            CatUISettingsCatMenu:Show()
        end

    elseif arg1 == "RightButton" then
        local dropdown = MPCreateMiniButtonMenu()

        --local x, y = GetCursorPosition()
        --local scale = UIParent:GetEffectiveScale()
        
        -- 显示在鼠标左侧
        ToggleDropDownMenu(
            1, nil, dropdown, 
            "cursor", 
            -20, 0, 
            nil, nil, 
            "TOPRIGHT", "TOPLEFT"
        )
        --ToggleDropDownMenu(1, nil, dropdown, "cursor", 0, 0)

    end

end)


-- ==========================================
-- 6. 鼠标悬停提示
-- ==========================================
miniButton:SetScript("OnEnter", function()
    GameTooltip:SetOwner(this, "ANCHOR_LEFT")
    GameTooltip:SetText("Cat Meow！One-Button Macros", 1, 1, 1)
    GameTooltip:AddLine("Right click to open", 0.8, 0.8, 0.8)
    GameTooltip:Show()
end)

miniButton:SetScript("OnLeave", function()
    GameTooltip:Hide()
end)

-- 确保按钮显示
miniButton:Show()
