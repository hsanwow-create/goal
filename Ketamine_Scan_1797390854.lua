local v_u_1 = game:GetService("TweenService")
local v_u_2 = game:GetService("MarketplaceService")
local v_u_3 = game:GetService("Players")
local v_u_4 = game:GetService("ReplicatedStorage")
local v_u_5 = game:GetService("Workspace")
local v_u_6 = require(script.Parent.Parent:WaitForChild("Shared"):WaitForChild("Constants"))
local v_u_7 = v_u_6.RESULT_REASON
local v_u_8 = v_u_6.TELEMETRY_STEP
local v_u_9 = v_u_6.TEXT
local v_u_10 = v_u_6.SECONDS_PER_MINUTE
local v_u_11 = v_u_6.SECONDS_PER_HOUR
local v_u_12 = v_u_6.UI
local v_u_13 = v_u_6.findPart
local v_u_14 = { 30, 90, 270 }
local v_u_15 = {
    [Enum.AdAvailabilityResult.DeviceIneligible] = true,
    [Enum.AdAvailabilityResult.ExperienceIneligible] = true,
    [Enum.AdAvailabilityResult.PlayerIneligible] = true,
    [Enum.AdAvailabilityResult.PublisherIneligible] = true
}
local v_u_16 = UDim.new(1, 0)
local v_u_17 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v_u_18 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v_u_19 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v_u_20 = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
local v_u_21 = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local v_u_22 = {}
local function v_u_31(p23) -- name: fetchProductInfo
    -- upvalues: (copy) v_u_22, (copy) v_u_2
    local v24 = v_u_22[p23]
    if v24 then
        return v24
    end
    local v25 = v_u_2.GetProductInfoAsync
    local v26 = v_u_2
    local v27 = Enum.InfoType.Product
    local v28, v29 = pcall(v25, v26, p23, v27)
    if not (v28 and v29) then
        return nil
    end
    local v30 = {
        ["name"] = v29.Name or "",
        ["description"] = v29.Description or "",
        ["icon"] = (not v29.IconImageAssetId or v29.IconImageAssetId <= 0) and "" or ("rbxassetid://%*"):format(v29.IconImageAssetId)
    }
    v_u_22[p23] = v30
    return v30
end
local function v_u_41(p32) -- name: formatTimer
    -- upvalues: (copy) v_u_11, (copy) v_u_10
    local v33 = p32 - os.clock()
    local v34 = math.ceil(v33)
    local v35 = math.max(0, v34)
    local v36 = v35 / v_u_11
    local v37 = math.floor(v36)
    local v38 = v35 % v_u_11 / v_u_10
    local v39 = math.floor(v38)
    local v40 = v35 % v_u_10
    if v37 > 0 then
        return string.format("%02d:%02d:%02d", v37, v39, v40)
    else
        return string.format("%02d:%02d", v39, v40)
    end
end
local function v_u_49(p42, p43) -- name: loadOptionalModule
    local v44 = script.Parent:FindFirstChild(p42)
    if not (v44 and v44:IsA("ModuleScript")) then
        return nil
    end
    local v45 = require
    local v46, v47 = pcall(v45, v44)
    if v46 and type(v47) == "table" then
        local v48 = v47[p43]
        if type(v48) == "function" then
            return v47
        end
    end
    return nil
end
local function v_u_56() -- name: getTopbarPlusIcon
    -- upvalues: (copy) v_u_4
    local v50 = v_u_4:FindFirstChild("TopbarPlusReference")
    local v51 = v50 and v50:IsA("ObjectValue")
    if v51 then
        v51 = v50.Value
    end
    if not (v51 and v51:IsA("ModuleScript")) then
        return nil
    end
    local v52 = require
    local v53, v54 = pcall(v52, v51)
    if v53 and type(v54) == "table" then
        local v55 = v54.new
        if type(v55) == "function" then
            return v54
        end
    end
    return nil
end
return {
    ["start"] = function(p_u_57, p_u_58, p_u_59) -- name: start
        -- upvalues: (copy) v_u_13, (copy) v_u_12, (copy) v_u_6, (copy) v_u_49, (copy) v_u_5, (copy) v_u_31, (copy) v_u_9, (copy) v_u_15, (copy) v_u_8, (copy) v_u_41, (copy) v_u_7, (copy) v_u_21, (copy) v_u_20, (copy) v_u_1, (copy) v_u_17, (copy) v_u_18, (copy) v_u_56, (copy) v_u_16, (copy) v_u_19, (copy) v_u_14, (copy) v_u_3
        local v_u_60 = v_u_13(p_u_57, v_u_12.REWARDS_CONTAINER, "GuiObject")
        local v61 = v_u_13(v_u_60, v_u_12.CONTENT_STACK, "GuiObject")
        local v_u_62 = v_u_13(v_u_13(v61, v_u_12.ACTIONS, "GuiObject"), v_u_12.PRIMARY_BUTTON, "GuiObject")
        local v63 = v_u_13(v61, v_u_12.TITLE_BODY, "GuiObject")
        local v_u_64 = v_u_13(v63, v_u_12.HEADING, "GuiObject")
        local v_u_65 = v_u_13(v63, v_u_12.DESCRIPTION, "GuiObject")
        local v_u_66 = v_u_13(v_u_13(v61, v_u_12.MEDIA, "GuiObject"), v_u_12.PRODUCT_IMAGE, "GuiObject")
        local v67 = v_u_13(v_u_60, v_u_12.CLOSE_BUTTON, "GuiObject")
        local v_u_68 = v_u_13(p_u_57, v_u_12.HUD_BUTTON_GUI, "ScreenGui")
        local v_u_69 = v_u_13(v_u_68, v_u_12.HUD_WRAPPER, "GuiObject")
        local v_u_70 = v_u_13(v_u_69, v_u_12.HUD_BUTTON, "GuiObject")
        local v_u_71 = v_u_13(v_u_70, v_u_12.HUD_ICON, "GuiObject")
        local v_u_72 = v_u_13(v_u_70, v_u_12.HUD_DEFAULT_ICON, "GuiObject")
        local v73 = v_u_6.ATTRIBUTE.PLACEMENT_ID
        local v_u_74 = tonumber(p_u_57:GetAttribute(v73))
        if v_u_74 == 0 then
            v_u_74 = nil
        end
        local v_u_75 = {}
        local v_u_76 = false
        local v77 = {}
        local v78
        if v67 then
            v78 = v67:FindFirstChildOfClass("TextLabel")
        else
            v78 = v67
        end
        __set_list(v77, 1, {v_u_71, v_u_72, v78})
        for _, v79 in v77 do
            if v79 ~= nil and not v79:IsA("TextLabel") and not (v79:IsA("TextButton") or v79:IsA("TextBox")) then
                continue
            end
            v79.AutoLocalize = false
        end
        local v_u_80 = v_u_49("ButtonStates", "apply") or {
            ["apply"] = function() -- name: apply end
        }
        local v_u_81 = v_u_49("Localization", "get")
        local v_u_82 = v_u_49("HUDStack", "place")
        local v_u_83
        if v_u_82 then
            v_u_83 = v_u_82.place
        else
            v_u_83 = v_u_82
        end
        local v_u_84 = {
            ["connected"] = false,
            ["eligible"] = false,
            ["pending"] = false,
            ["claimable"] = false,
            ["cooldownEndsAt"] = 0,
            ["cooldownThread"] = nil
        }
        v_u_80.apply(v_u_62, "Unavailable")
        if p_u_57:IsA("ScreenGui") then
            p_u_57.Enabled = true
        end
        if v_u_60 then
            v_u_60.Visible = false
        end
        local v_u_85
        if v_u_60 then
            v_u_85 = v_u_60:FindFirstChildOfClass("UIScale")
        end
        if v_u_60 and not v_u_85 then
            v_u_85 = Instance.new("UIScale")
            v_u_85.Parent = v_u_60
        end
        local v_u_86 = not v_u_85 and 1 or v_u_85.Scale
        local v_u_87
        if v_u_60 == nil or v_u_60.Size.X.Scale ~= 0 then
            v_u_87 = false
        else
            v_u_87 = v_u_60.Size.Y.Scale == 0
        end
        local v_u_88 = v_u_86
        local v_u_89
        if v_u_62 then
            v_u_89 = v_u_62:FindFirstChildOfClass("TextLabel")
        else
            v_u_89 = v_u_62
        end
        if v_u_89 then
            v_u_89.AutoLocalize = false
        elseif v_u_62 == nil or v_u_62:IsA("TextLabel") or (v_u_62:IsA("TextButton") or v_u_62:IsA("TextBox")) then
            v_u_62.AutoLocalize = false
        end
        local function v_u_95() -- name: updateContainerScale
            -- upvalues: (ref) v_u_5, (ref) v_u_85, (copy) v_u_87, (copy) v_u_60, (copy) v_u_86, (ref) v_u_88
            local v90 = v_u_5.CurrentCamera
            if v90 and (v_u_85 and v_u_87) then
                local v91 = v90.ViewportSize
                local v92 = Vector2.new(v_u_60.Size.X.Offset, v_u_60.Size.Y.Offset) * v_u_86
                local v93
                if v91.X >= v92.X + 40 then
                    v93 = v91.Y >= v92.Y + 40
                else
                    v93 = false
                end
                local v94 = v_u_86 * (v93 and 1 or 0.65)
                if v94 ~= v_u_88 then
                    v_u_88 = v94
                    v_u_85.Scale = v94
                end
            end
        end
        v_u_95()
        local v_u_96 = nil
        local function v100() -- name: hookCamera
            -- upvalues: (ref) v_u_96, (ref) v_u_5, (copy) v_u_95, (copy) v_u_75
            if v_u_96 then
                v_u_96:Disconnect()
            end
            local v97 = v_u_5.CurrentCamera
            local v98
            if v97 then
                v98 = v97:GetPropertyChangedSignal("ViewportSize"):Connect(v_u_95)
                local v99 = v_u_75
                table.insert(v99, v98)
            else
                v98 = nil
            end
            v_u_96 = v98
            v_u_95()
        end
        if v_u_96 then
            v_u_96:Disconnect()
        end
        local v101 = v_u_5.CurrentCamera
        if v101 then
            local v102 = v101:GetPropertyChangedSignal("ViewportSize"):Connect(v_u_95)
            table.insert(v_u_75, v102)
            v_u_96 = v102
        else
            v_u_96 = nil
        end
        v_u_95()
        local v103 = v_u_5:GetPropertyChangedSignal("CurrentCamera"):Connect(v100)
        table.insert(v_u_75, v103)
        if v_u_68 then
            v_u_68.Enabled = false
        end
        local v_u_104 = nil
        local v_u_105 = ""
        local v_u_106 = 0
        local function v_u_111(p107) -- name: styleTopbarIcon
            -- upvalues: (copy) v_u_72, (copy) v_u_71, (ref) v_u_105
            local v108 = v_u_72
            local v109
            if v108 == nil or v108:IsA("TextLabel") or (v108:IsA("TextButton") or v108:IsA("TextBox")) then
                v109 = v_u_72
            else
                local v110 = v_u_71
                if v110 == nil or v110:IsA("TextLabel") or (v110:IsA("TextButton") or v110:IsA("TextBox")) then
                    v109 = v_u_71
                else
                    v109 = nil
                end
            end
            if v_u_105 == "" then
                if v109 then
                    p107:setImage("")
                    p107:setLabel(v109.Text)
                    p107:modifyTheme({ "IconLabel", "FontFace", v109.FontFace })
                    p107:modifyTheme({ "IconLabel", "AutoLocalize", false })
                end
            else
                p107:setImage(v_u_105)
                p107:setLabel("")
            end
        end
        if v_u_104 then
            v_u_111(v_u_104)
        end
        local v112
        if v_u_71 == nil then
            v112 = false
        else
            v112 = v_u_71:IsA("ImageLabel") or v_u_71:IsA("ImageButton")
        end
        if v112 then
            local v113
            if v_u_72 == nil then
                v113 = false
            else
                v113 = v_u_72:IsA("GuiObject")
            end
            local v114 = v_u_105 ~= ""
            v_u_71.Image = v_u_105
            v_u_71.Visible = v114 or not v113
            if v113 then
                v_u_72.Visible = not v114
            end
        end
        task.spawn(function()
            -- upvalues: (copy) p_u_58, (ref) v_u_106, (ref) v_u_31, (ref) v_u_105, (ref) v_u_104, (copy) v_u_111, (copy) v_u_71, (copy) v_u_72, (copy) v_u_64, (ref) v_u_9, (copy) v_u_81, (ref) v_u_6, (copy) v_u_65, (copy) v_u_66
            local v_u_115 = p_u_58.GetPlacementInfo()
            if v_u_115 then
                v_u_115 = v_u_115.assignedProductId or v_u_115.devProductId
            end
            if v_u_115 and v_u_115 ~= 0 then
                v_u_106 = v_u_115
                task.spawn(function()
                    -- upvalues: (ref) v_u_31, (copy) v_u_115, (ref) v_u_106, (ref) v_u_105, (ref) v_u_104, (ref) v_u_111, (ref) v_u_71, (ref) v_u_72, (ref) v_u_64, (ref) v_u_9, (ref) v_u_81, (ref) v_u_6, (ref) v_u_65, (ref) v_u_66
                    local v116 = v_u_31(v_u_115)
                    if v_u_115 == v_u_106 then
                        v_u_105 = not v116 and "" or v116.icon
                        if v_u_104 then
                            v_u_111(v_u_104)
                        end
                        local v117 = v_u_71
                        local v118
                        if v117 == nil then
                            v118 = false
                        else
                            v118 = v117:IsA("ImageLabel") or v117:IsA("ImageButton")
                        end
                        if v118 then
                            local v119
                            if v_u_72 == nil then
                                v119 = false
                            else
                                v119 = v_u_72:IsA("GuiObject")
                            end
                            local v120 = v_u_105 ~= ""
                            v_u_71.Image = v_u_105
                            v_u_71.Visible = v120 or not v119
                            if v119 then
                                v_u_72.Visible = not v120
                            end
                        end
                        if v116 then
                            local v121 = v_u_64
                            if v121 == nil or v121:IsA("TextLabel") or (v121:IsA("TextButton") or v121:IsA("TextBox")) then
                                local v122 = v_u_64
                                local v123
                                if v116.name == "" then
                                    local v124 = v_u_9.REWARD_FALLBACK_NAME
                                    if v_u_81 then
                                        v123 = v_u_81.get(v124, nil)
                                    else
                                        v123 = v_u_6.fillText(v124.source, nil)
                                    end
                                else
                                    v123 = v116.name
                                end
                                v122.Text = v123
                            end
                            local v125 = v_u_65
                            if v125 == nil or v125:IsA("TextLabel") or (v125:IsA("TextButton") or v125:IsA("TextBox")) then
                                v_u_65.Text = v116.description
                            end
                            local v126 = v_u_66
                            local v127
                            if v126 == nil then
                                v127 = false
                            else
                                v127 = v126:IsA("ImageLabel") or v126:IsA("ImageButton")
                            end
                            if v127 and v116.icon ~= "" then
                                v_u_66.Image = v116.icon
                            end
                        end
                    else
                        return
                    end
                end)
            end
        end)
        local v_u_128 = 0
        local v_u_129 = 0
        local v_u_130 = false
        local v_u_131 = false
        local v_u_132 = nil
        local function v_u_134() -- name: tryLogOpportunity
            -- upvalues: (copy) v_u_60, (copy) v_u_84, (copy) p_u_58, (ref) v_u_129, (ref) v_u_128, (copy) v_u_62, (ref) v_u_74, (copy) p_u_59
            if v_u_60 and v_u_60.Visible then
                if v_u_84.claimable and (p_u_58.IsAvailable() and v_u_129 ~= v_u_128) then
                    v_u_129 = v_u_128
                    p_u_58.RegisterOpportunity(v_u_62, v_u_74)
                    local v133 = ("telemetry: RegisterOpportunity (ad #%d)"):format(v_u_128)
                    if p_u_59 then
                        print((("[SingleAdRewardHUD/HUD] %*"):format(v133)))
                    end
                end
            else
                return
            end
        end
        local function v_u_135() -- name: tryBecomeAvailable
            -- upvalues: (copy) v_u_84, (copy) p_u_58, (copy) v_u_80, (copy) v_u_62, (copy) v_u_134
            if v_u_84.connected and (v_u_84.eligible and (not v_u_84.pending and v_u_84.cooldownEndsAt <= os.clock())) then
                if p_u_58.IsAvailable() then
                    if not v_u_84.claimable then
                        v_u_84.claimable = true
                        v_u_80.apply(v_u_62, "WatchAd")
                    end
                    v_u_134()
                else
                    v_u_84.claimable = false
                    v_u_80.apply(v_u_62, "Unavailable")
                end
            else
                return
            end
        end
        local function v_u_139() -- name: fetchAd
            -- upvalues: (ref) v_u_76, (copy) p_u_58, (copy) p_u_59, (ref) v_u_15, (ref) v_u_131, (ref) v_u_8, (ref) v_u_130, (ref) v_u_128, (ref) v_u_132, (copy) v_u_135
            if v_u_76 then
                return nil
            end
            local v136 = p_u_58.Fetch()
            local v137 = ("ad check: %*"):format(not v136 and "error" or v136.Name)
            if p_u_59 then
                print((("[SingleAdRewardHUD/HUD] %*"):format(v137)))
            end
            if v136 and not (v_u_15[v136] or v_u_131) then
                v_u_131 = true
                p_u_58.LogTelemetry(v_u_8.BOOT)
                if p_u_59 then
                    print("[SingleAdRewardHUD/HUD] telemetry: Boot")
                end
            end
            local v138 = p_u_58.IsAvailable()
            if v138 and not v_u_130 then
                v_u_128 = v_u_128 + 1
            end
            v_u_130 = v138
            if v138 then
                v_u_132()
            end
            v_u_135()
            return v136
        end
        local function v_u_145(p140) -- name: enterCooldown
            -- upvalues: (copy) v_u_84, (copy) p_u_57, (ref) v_u_6, (ref) v_u_5, (copy) v_u_80, (copy) v_u_62, (ref) v_u_9, (ref) v_u_41, (copy) v_u_81, (copy) v_u_89, (copy) v_u_135
            v_u_84.claimable = false
            v_u_84.cooldownEndsAt = os.clock() + p140
            p_u_57:SetAttribute(v_u_6.ATTRIBUTE.COOLDOWN_ENDS_AT, v_u_5:GetServerTimeNow() + p140)
            v_u_80.apply(v_u_62, "Cooldown")
            if v_u_84.cooldownThread then
                task.cancel(v_u_84.cooldownThread)
            end
            v_u_84.cooldownThread = task.spawn(function()
                -- upvalues: (ref) v_u_84, (ref) v_u_9, (ref) v_u_41, (ref) v_u_81, (ref) v_u_6, (ref) v_u_89, (ref) v_u_62, (ref) p_u_57, (ref) v_u_135
                while v_u_84.cooldownEndsAt > os.clock() do
                    local v141 = v_u_9.NEXT_REWARD_TIMER
                    local v142 = {
                        ["time"] = v_u_41(v_u_84.cooldownEndsAt)
                    }
                    local v143
                    if v_u_81 then
                        v143 = v_u_81.get(v141, v142)
                    else
                        v143 = v_u_6.fillText(v141.source, v142)
                    end
                    if v_u_89 then
                        v_u_89.Text = v143
                    else
                        local v144 = v_u_62
                        if v144 == nil or v144:IsA("TextLabel") or (v144:IsA("TextButton") or v144:IsA("TextBox")) then
                            v_u_62.Text = v143
                        end
                    end
                    task.wait(1)
                end
                v_u_84.cooldownThread = nil
                p_u_57:SetAttribute(v_u_6.ATTRIBUTE.COOLDOWN_ENDS_AT, nil)
                v_u_84.eligible = true
                v_u_135()
            end)
        end
        local function v146() -- name: onClaimActivated
            -- upvalues: (copy) v_u_62, (copy) v_u_84, (copy) p_u_58, (copy) v_u_80, (ref) v_u_130
            if v_u_62.Active then
                if v_u_84.connected then
                    if v_u_84.pending then
                        return
                    elseif v_u_84.claimable then
                        if p_u_58.IsAvailable() then
                            v_u_84.pending = true
                            v_u_80.apply(v_u_62, "Claimed")
                            p_u_58.Audio.playClickSound()
                            if p_u_58.ShowAd() then
                                v_u_130 = false
                            else
                                v_u_84.pending = false
                                v_u_84.claimable = false
                                v_u_80.apply(v_u_62, "Unavailable")
                            end
                        else
                            v_u_84.claimable = false
                            v_u_80.apply(v_u_62, "Unavailable")
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        end
        if v_u_62 and v_u_62:IsA("GuiButton") then
            v_u_62.Activated:Connect(v146)
        end
        p_u_58.OnAdCompleted(function(p147)
            -- upvalues: (copy) p_u_59, (copy) p_u_58, (copy) v_u_84, (ref) v_u_5, (copy) v_u_145, (copy) v_u_80, (copy) v_u_62, (copy) v_u_139
            if p_u_59 then
                print("[SingleAdRewardHUD/HUD] server result: ad completed")
            end
            p_u_58.Audio.playAdCompleteSound()
            v_u_84.pending = false
            v_u_84.claimable = false
            if p147.claimsMax and (p147.claimsMax > 0 and (p147.claimsUsed and (p147.claimsUsed >= p147.claimsMax and p147.windowResetsAt))) then
                local v148 = p147.windowResetsAt - v_u_5:GetServerTimeNow()
                v_u_145((math.max(0, v148)))
            elseif p147.cooldownEndsAt then
                local v149 = p147.cooldownEndsAt - v_u_5:GetServerTimeNow()
                v_u_145((math.max(0, v149)))
            else
                v_u_80.apply(v_u_62, "Claimed")
            end
            task.delay(2, v_u_139)
        end)
        p_u_58.OnAdFailed(function(p150)
            -- upvalues: (copy) p_u_59, (ref) v_u_7, (ref) v_u_106, (ref) v_u_31, (ref) v_u_105, (ref) v_u_104, (copy) v_u_111, (copy) v_u_71, (copy) v_u_72, (copy) v_u_64, (ref) v_u_9, (copy) v_u_81, (ref) v_u_6, (copy) v_u_65, (copy) v_u_66, (copy) v_u_139, (copy) p_u_58, (ref) v_u_5, (copy) v_u_145, (copy) v_u_84, (copy) v_u_80, (copy) v_u_62
            local v151 = ("server result: %*"):format(p150.reason or p150.result)
            if p_u_59 then
                print((("[SingleAdRewardHUD/HUD] %*"):format(v151)))
            end
            if p150.reason == v_u_7.REWARD_ASSIGNED then
                if p150.assignedProductId then
                    local v_u_152 = p150.assignedProductId
                    v_u_106 = v_u_152
                    task.spawn(function()
                        -- upvalues: (ref) v_u_31, (copy) v_u_152, (ref) v_u_106, (ref) v_u_105, (ref) v_u_104, (ref) v_u_111, (ref) v_u_71, (ref) v_u_72, (ref) v_u_64, (ref) v_u_9, (ref) v_u_81, (ref) v_u_6, (ref) v_u_65, (ref) v_u_66
                        local v153 = v_u_31(v_u_152)
                        if v_u_152 == v_u_106 then
                            v_u_105 = not v153 and "" or v153.icon
                            if v_u_104 then
                                v_u_111(v_u_104)
                            end
                            local v154 = v_u_71
                            local v155
                            if v154 == nil then
                                v155 = false
                            else
                                v155 = v154:IsA("ImageLabel") or v154:IsA("ImageButton")
                            end
                            if v155 then
                                local v156
                                if v_u_72 == nil then
                                    v156 = false
                                else
                                    v156 = v_u_72:IsA("GuiObject")
                                end
                                local v157 = v_u_105 ~= ""
                                v_u_71.Image = v_u_105
                                v_u_71.Visible = v157 or not v156
                                if v156 then
                                    v_u_72.Visible = not v157
                                end
                            end
                            if v153 then
                                local v158 = v_u_64
                                if v158 == nil or v158:IsA("TextLabel") or (v158:IsA("TextButton") or v158:IsA("TextBox")) then
                                    local v159 = v_u_64
                                    local v160
                                    if v153.name == "" then
                                        local v161 = v_u_9.REWARD_FALLBACK_NAME
                                        if v_u_81 then
                                            v160 = v_u_81.get(v161, nil)
                                        else
                                            v160 = v_u_6.fillText(v161.source, nil)
                                        end
                                    else
                                        v160 = v153.name
                                    end
                                    v159.Text = v160
                                end
                                local v162 = v_u_65
                                if v162 == nil or v162:IsA("TextLabel") or (v162:IsA("TextButton") or v162:IsA("TextBox")) then
                                    v_u_65.Text = v153.description
                                end
                                local v163 = v_u_66
                                local v164
                                if v163 == nil then
                                    v164 = false
                                else
                                    v164 = v163:IsA("ImageLabel") or v163:IsA("ImageButton")
                                end
                                if v164 and v153.icon ~= "" then
                                    v_u_66.Image = v153.icon
                                end
                            end
                        else
                            return
                        end
                    end)
                end
                return
            else
                task.delay(2, v_u_139)
                if p150.reason == v_u_7.CLAIM_LIMIT_REACHED then
                    task.spawn(function()
                        -- upvalues: (ref) p_u_58, (ref) v_u_5, (ref) v_u_145, (ref) v_u_84
                        local v165 = p_u_58.GetPlacementInfo()
                        if v165 and v165.windowResetsAt then
                            local v166 = v165.windowResetsAt - v_u_5:GetServerTimeNow()
                            v_u_145((math.max(0, v166)))
                        end
                        v_u_84.pending = false
                    end)
                    return
                elseif p150.reason == v_u_7.COOLDOWN then
                    if p150.secondsLeft and p150.secondsLeft > 0 then
                        v_u_145(p150.secondsLeft)
                    end
                    v_u_84.pending = false
                else
                    v_u_84.pending = false
                    v_u_84.claimable = false
                    v_u_80.apply(v_u_62, "Unavailable")
                end
            end
        end)
        local v_u_167
        if v_u_70 then
            v_u_167 = v_u_70:FindFirstChild(v_u_12.NOTIFICATION.name)
        else
            v_u_167 = v_u_70
        end
        if not (v_u_167 and v_u_167:IsA("GuiObject")) then
            v_u_167 = nil
        end
        local v_u_168 = true
        if v_u_167 then
            v_u_167.Visible = true
        end
        local v_u_169 = v_u_13(v_u_69, v_u_12.HIGHLIGHTER, "GuiObject")
        if v_u_70 and v_u_169 then
            v_u_70.MouseEnter:Connect(function()
                -- upvalues: (copy) v_u_169
                v_u_169.Visible = true
            end)
            v_u_70.MouseLeave:Connect(function()
                -- upvalues: (copy) v_u_169
                v_u_169.Visible = false
            end)
        end
        local function v_u_173(p170) -- name: setHudSelected
            -- upvalues: (copy) v_u_71, (copy) v_u_72, (ref) v_u_21, (ref) v_u_20
            for _, v171 in { v_u_71, v_u_72 } do
                if not (v171 and (v171:IsA("TextLabel") or v171:IsA("TextButton"))) then
                    continue
                end
                local v172
                if p170 then
                    v172 = v_u_21
                else
                    v172 = v_u_20
                end
                v171.FontFace = v172
            end
        end
        local function v_u_174() -- name: openPanel
            -- upvalues: (copy) v_u_60, (ref) v_u_85, (copy) v_u_95, (ref) v_u_88, (ref) v_u_1, (ref) v_u_17, (copy) p_u_58, (copy) v_u_139, (copy) v_u_134
            if v_u_60 and v_u_85 then
                v_u_95()
                v_u_85.Scale = v_u_88 * 0.85
                v_u_60.Visible = true
                v_u_1:Create(v_u_85, v_u_17, {
                    ["Scale"] = v_u_88
                }):Play()
                if not p_u_58.IsAvailable() then
                    task.spawn(v_u_139)
                end
                v_u_134()
            end
        end
        local function v_u_176() -- name: closePanel
            -- upvalues: (copy) v_u_60, (ref) v_u_85, (ref) v_u_104, (copy) v_u_173, (ref) v_u_1, (ref) v_u_18, (ref) v_u_88
            if v_u_60 and (v_u_85 and v_u_60.Visible) then
                if v_u_104 and v_u_104.isSelected then
                    v_u_104:deselect()
                else
                    v_u_173(false)
                    local v175 = v_u_1:Create(v_u_85, v_u_18, {
                        ["Scale"] = v_u_88 * 0.85
                    })
                    v175:Play()
                    v175.Completed:Connect(function()
                        -- upvalues: (ref) v_u_60
                        v_u_60.Visible = false
                    end)
                end
            else
                return
            end
        end
        if v67 and v67:IsA("GuiButton") then
            v67.Activated:Connect(v_u_176)
        end
        local function v177() -- name: onHudPressed
            -- upvalues: (copy) v_u_60, (copy) v_u_176, (copy) v_u_173, (ref) v_u_168, (copy) v_u_167, (copy) v_u_174
            if v_u_60 and v_u_60.Visible then
                v_u_176()
                v_u_173(false)
            else
                if v_u_168 then
                    v_u_168 = false
                    if v_u_167 then
                        v_u_167.Visible = false
                    end
                end
                v_u_173(true)
                v_u_174()
            end
        end
        if v_u_70 and v_u_70:IsA("GuiButton") then
            v_u_70.Activated:Connect(v177)
        end
        local v178 = Instance.new("BindableEvent")
        v178.Name = "Toggle"
        v178.Parent = p_u_57
        local v179 = v178.Event:Connect(v177)
        table.insert(v_u_75, v179)
        local function v_u_185() -- name: tryCreateTopbarIcon
            -- upvalues: (copy) p_u_57, (ref) v_u_6, (copy) v_u_82, (copy) v_u_69, (ref) v_u_56, (ref) v_u_16, (copy) v_u_111, (ref) v_u_168, (copy) v_u_167, (copy) v_u_174, (copy) v_u_176, (ref) v_u_104
            if p_u_57:GetAttribute(v_u_6.ATTRIBUTE.USE_TOPBAR_PLUS) == true then
                if v_u_82 and (v_u_69 and v_u_82.isDefault(v_u_69)) then
                    local v180 = v_u_56()
                    if v180 then
                        local v_u_181 = v180.new()
                        local function v182()
                            -- upvalues: (copy) v_u_181, (ref) p_u_57, (ref) v_u_16, (ref) v_u_111, (ref) v_u_168, (ref) v_u_167, (ref) v_u_174, (ref) v_u_176
                            v_u_181:setName(p_u_57.Name)
                            v_u_181:setImageScale(0.8)
                            v_u_181:modifyTheme({ "IconImageCorner", "CornerRadius", v_u_16 })
                            v_u_111(v_u_181)
                            v_u_181:bindEvent("selected", function()
                                -- upvalues: (ref) v_u_168, (ref) v_u_167, (ref) v_u_174
                                if v_u_168 then
                                    v_u_168 = false
                                    if v_u_167 then
                                        v_u_167.Visible = false
                                    end
                                end
                                v_u_174()
                            end)
                            v_u_181:bindEvent("deselected", v_u_176)
                            if v_u_168 then
                                v_u_181:notify(v_u_181.selected)
                            end
                        end
                        local v183, v184 = pcall(v182)
                        if v183 then
                            v_u_104 = v_u_181
                            v_u_82.release(v_u_69)
                            return true
                        else
                            warn("[SingleAdRewardHUD] TopbarPlus icon setup failed, using HUD button:", v184)
                            v_u_181:destroy()
                            return false
                        end
                    else
                        return false
                    end
                else
                    return false
                end
            else
                return false
            end
        end
        local v_u_186 = false
        v_u_132 = function()
            -- upvalues: (ref) v_u_186, (copy) v_u_185, (copy) p_u_59, (copy) p_u_58, (ref) v_u_8, (copy) v_u_68, (copy) v_u_70, (ref) v_u_13, (ref) v_u_12, (ref) v_u_1, (ref) v_u_19, (copy) v_u_83, (copy) v_u_69
            if v_u_186 then
                return
            else
                v_u_186 = true
                if v_u_185() then
                    if p_u_59 then
                        print("[SingleAdRewardHUD/HUD] access point: TopbarPlus icon")
                    end
                    p_u_58.LogTelemetry(v_u_8.BUTTON_OPPORTUNITY)
                    if p_u_59 then
                        print("[SingleAdRewardHUD/HUD] telemetry: ButtonOpportunity (topbar)")
                    end
                elseif v_u_68 and v_u_70 then
                    if p_u_59 then
                        print("[SingleAdRewardHUD/HUD] access point: HUD button")
                    end
                    local v187 = v_u_13(v_u_70, v_u_12.HUD_BUTTON_SCALE, "UIScale")
                    if not v187 then
                        v187 = Instance.new("UIScale")
                        v187.Name = v_u_12.HUD_BUTTON_SCALE.name
                        v187.Parent = v_u_70
                    end
                    v187.Scale = 0
                    v_u_68.Enabled = true
                    v_u_1:Create(v187, v_u_19, {
                        ["Scale"] = 1
                    }):Play()
                    if v_u_83 and v_u_69 then
                        task.spawn(v_u_83, v_u_69)
                    end
                    p_u_58.LogTelemetry(v_u_8.BUTTON_OPPORTUNITY)
                    if p_u_59 then
                        print("[SingleAdRewardHUD/HUD] telemetry: ButtonOpportunity (hud)")
                    end
                end
            end
        end
        task.delay(5, function()
            -- upvalues: (ref) v_u_76, (copy) p_u_58, (copy) p_u_59, (copy) v_u_139, (ref) v_u_14, (ref) v_u_15
            if v_u_76 then
                return
            else
                local v188 = p_u_58.GetPlacementInfo()
                if v188 and v188.enabled == false then
                    if p_u_59 then
                        print("[SingleAdRewardHUD/HUD] HUD off for this player (HUD_Rewards = false)")
                    end
                else
                    local v189 = v_u_139()
                    for _, v190 in v_u_14 do
                        if v_u_76 or (v189 == Enum.AdAvailabilityResult.IsAvailable or v189 and v_u_15[v189]) then
                            return
                        end
                        task.wait(v190)
                        v189 = v_u_139()
                    end
                end
            end
        end)
        local function v_u_206() -- name: checkEligibility
            -- upvalues: (copy) v_u_84, (copy) p_u_58, (ref) v_u_76, (copy) v_u_80, (copy) v_u_62, (ref) v_u_106, (ref) v_u_31, (ref) v_u_105, (ref) v_u_104, (copy) v_u_111, (copy) v_u_71, (copy) v_u_72, (copy) v_u_64, (ref) v_u_9, (copy) v_u_81, (ref) v_u_6, (copy) v_u_65, (copy) v_u_66, (ref) v_u_5, (copy) v_u_145, (copy) v_u_135
            if v_u_84.connected and v_u_84.claimable then
                return
            elseif v_u_84.pending then
                return
            elseif v_u_84.cooldownEndsAt <= os.clock() then
                task.spawn(function()
                    -- upvalues: (ref) p_u_58, (ref) v_u_76, (ref) v_u_80, (ref) v_u_62, (ref) v_u_106, (ref) v_u_31, (ref) v_u_105, (ref) v_u_104, (ref) v_u_111, (ref) v_u_71, (ref) v_u_72, (ref) v_u_64, (ref) v_u_9, (ref) v_u_81, (ref) v_u_6, (ref) v_u_65, (ref) v_u_66, (ref) v_u_84, (ref) v_u_5, (ref) v_u_145, (ref) v_u_135
                    local v191 = p_u_58.GetPlacementInfo()
                    if v_u_76 then
                        return
                    elseif v191 then
                        local v_u_192 = v191.assignedProductId or v191.devProductId
                        if v_u_192 and v_u_192 ~= 0 then
                            v_u_106 = v_u_192
                            task.spawn(function()
                                -- upvalues: (ref) v_u_31, (copy) v_u_192, (ref) v_u_106, (ref) v_u_105, (ref) v_u_104, (ref) v_u_111, (ref) v_u_71, (ref) v_u_72, (ref) v_u_64, (ref) v_u_9, (ref) v_u_81, (ref) v_u_6, (ref) v_u_65, (ref) v_u_66
                                local v193 = v_u_31(v_u_192)
                                if v_u_192 == v_u_106 then
                                    v_u_105 = not v193 and "" or v193.icon
                                    if v_u_104 then
                                        v_u_111(v_u_104)
                                    end
                                    local v194 = v_u_71
                                    local v195
                                    if v194 == nil then
                                        v195 = false
                                    else
                                        v195 = v194:IsA("ImageLabel") or v194:IsA("ImageButton")
                                    end
                                    if v195 then
                                        local v196
                                        if v_u_72 == nil then
                                            v196 = false
                                        else
                                            v196 = v_u_72:IsA("GuiObject")
                                        end
                                        local v197 = v_u_105 ~= ""
                                        v_u_71.Image = v_u_105
                                        v_u_71.Visible = v197 or not v196
                                        if v196 then
                                            v_u_72.Visible = not v197
                                        end
                                    end
                                    if v193 then
                                        local v198 = v_u_64
                                        if v198 == nil or v198:IsA("TextLabel") or (v198:IsA("TextButton") or v198:IsA("TextBox")) then
                                            local v199 = v_u_64
                                            local v200
                                            if v193.name == "" then
                                                local v201 = v_u_9.REWARD_FALLBACK_NAME
                                                if v_u_81 then
                                                    v200 = v_u_81.get(v201, nil)
                                                else
                                                    v200 = v_u_6.fillText(v201.source, nil)
                                                end
                                            else
                                                v200 = v193.name
                                            end
                                            v199.Text = v200
                                        end
                                        local v202 = v_u_65
                                        if v202 == nil or v202:IsA("TextLabel") or (v202:IsA("TextButton") or v202:IsA("TextBox")) then
                                            v_u_65.Text = v193.description
                                        end
                                        local v203 = v_u_66
                                        local v204
                                        if v203 == nil then
                                            v204 = false
                                        else
                                            v204 = v203:IsA("ImageLabel") or v203:IsA("ImageButton")
                                        end
                                        if v204 and v193.icon ~= "" then
                                            v_u_66.Image = v193.icon
                                        end
                                    end
                                else
                                    return
                                end
                            end)
                        end
                        v_u_84.connected = true
                        if v191.claimsMax and (v191.claimsMax > 0 and (v191.claimsUsed and (v191.claimsUsed >= v191.claimsMax and v191.windowResetsAt))) then
                            local v205 = v191.windowResetsAt - v_u_5:GetServerTimeNow()
                            v_u_145((math.max(0, v205)))
                            return
                        elseif v191.secondsLeft and v191.secondsLeft > 0 then
                            v_u_145(v191.secondsLeft)
                            return
                        elseif v191.eligible then
                            v_u_84.eligible = true
                            v_u_135()
                        else
                            v_u_84.eligible = false
                            v_u_80.apply(v_u_62, "Unavailable")
                        end
                    else
                        v_u_80.apply(v_u_62, "Unavailable")
                        return
                    end
                end)
            end
        end
        if v_u_60 then
            v_u_60:GetPropertyChangedSignal("Visible"):Connect(function()
                -- upvalues: (copy) v_u_60, (copy) v_u_206
                if v_u_60.Visible then
                    v_u_206()
                end
            end)
        end
        local function v_u_209() -- name: cleanup
            -- upvalues: (ref) v_u_76, (copy) v_u_75, (copy) v_u_84, (ref) v_u_104, (copy) p_u_58, (copy) p_u_59
            if not v_u_76 then
                v_u_76 = true
                for _, v207 in v_u_75 do
                    v207:Disconnect()
                end
                local v208 = v_u_75
                table.clear(v208)
                if v_u_84.cooldownThread then
                    task.cancel(v_u_84.cooldownThread)
                    v_u_84.cooldownThread = nil
                end
                if v_u_104 then
                    v_u_104:destroy()
                    v_u_104 = nil
                end
                p_u_58.Shutdown()
                if p_u_59 then
                    print("[SingleAdRewardHUD/HUD] cleaned up: placement left PlayerGui")
                end
            end
        end
        local v210 = p_u_57.AncestryChanged:Connect(function()
            -- upvalues: (copy) p_u_57, (ref) v_u_3, (copy) v_u_209
            if not p_u_57:IsDescendantOf(v_u_3.LocalPlayer.PlayerGui) then
                v_u_209()
            end
        end)
        table.insert(v_u_75, v210)
    end
}
