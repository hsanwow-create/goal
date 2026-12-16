local v_u_1 = game:GetService("GuiService")
local v_u_2 = game:GetService("RunService")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = require(v3:WaitForChild("Shared"):WaitForChild("Config"))
local v_u_5 = require(script.Parent.ShopFx)
local v_u_6 = require(script.Parent.Pad)
local v_u_7 = game:GetService("ContextActionService")
local v_u_8 = game:GetService("Players")
local v_u_9 = {
    ["W"] = 852,
    ["H"] = 393,
    ["SAFE_W"] = 734
}
local v_u_10 = Color3.fromHex
v_u_9.C = {
    ["cream"] = v_u_10("#f4f2e3"),
    ["frame"] = v_u_10("#fdfaeb"),
    ["ink"] = v_u_10("#191913"),
    ["soft"] = v_u_10("#5d5a51"),
    ["key"] = v_u_10("#aaa695"),
    ["well"] = v_u_10("#45433a"),
    ["volt"] = v_u_10("#d6ff2f"),
    ["voltDown"] = v_u_10("#bfe61f"),
    ["voltLip"] = v_u_10("#8fb012"),
    ["heat"] = v_u_4.Heat.Colours,
    ["tiers"] = {
        v_u_10("#9c6a46"),
        v_u_10("#c9ccd3"),
        v_u_10("#f2c440"),
        v_u_10("#8fe3f0")
    }
}
v_u_9.C.coin = v_u_10("#ffc23a")
v_u_9.C.cup = v_u_10("#a98bff")
v_u_9.C.cupDeep = v_u_10("#8b5cf6")
v_u_9.C.lvl = v_u_10("#2dd4bf")
v_u_9.C.lvlDeep = v_u_10("#14b8a6")
v_u_9.C.road = {
    v_u_10("#c9773a"),
    v_u_10("#b9c3cf"),
    v_u_10("#f5c431"),
    v_u_10("#3fd2ef"),
    v_u_10("#e0359a")
}
v_u_9.C.sky = v_u_10("#213a78")
v_u_9.C.skyLow = v_u_10("#142659")
v_u_9.C.turf = v_u_10("#0e5a52")
v_u_9.C.turfLow = v_u_10("#0b4a43")
v_u_9.C.night = v_u_10("#22396f")
v_u_9.C.nightTop = v_u_10("#2d4b94")
v_u_9.C.nightLip = v_u_10("#0a1430")
v_u_9.C.inkLip = v_u_10("#000000")
v_u_9.C.keyLip = v_u_10("#6d6a5c")
v_u_9.C.exit = v_u_10("#e2463a")
v_u_9.C.exitLip = v_u_10("#8f231b")
v_u_9.FONT = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy)
v_u_9.MIN_TEXT = 19
v_u_9.M = {
    ["press"] = 0.92,
    ["pressY"] = 0.75,
    ["pressIn"] = 0.08,
    ["pressOut"] = 0.09,
    ["release"] = 1.01,
    ["slide"] = 0.012,
    ["drop"] = 0.015,
    ["slideTime"] = 0.25,
    ["outTime"] = 0.133,
    ["pop0"] = 0.87,
    ["popPeak"] = 1.018,
    ["popTime"] = 0.32,
    ["closeTo"] = 0.9,
    ["closeSwell"] = 0.01,
    ["closeTime"] = 0.16,
    ["call0"] = 0.7,
    ["callPeak"] = 1.06,
    ["callTime"] = 0.32,
    ["bump"] = 1.08,
    ["bumpTime"] = 0.13
}
local v_u_11 = v_u_9.M
function v_u_9.backOut(p12, p13) -- name: backOut
    local v14 = p12 - 1
    return (p13 + 1) * v14 * v14 * v14 + 1 + p13 * v14 * v14
end
function v_u_9.backIn(p15, p16) -- name: backIn
    return (p16 + 1) * p15 * p15 * p15 - p16 * p15 * p15
end
function v_u_9.sFor(p17) -- name: sFor
    if p17 <= 0 then
        return 0
    end
    local v18 = 0
    local v19 = 14
    for _ = 1, 40 do
        local v20 = (v18 + v19) / 2
        if v20 * 0.14814814814814814 * v20 * v20 / ((v20 + 1) * (v20 + 1)) < p17 then
            v18 = v20
        else
            v19 = v20
        end
    end
    return v18
end
function v_u_9.quadOut(p21) -- name: quadOut
    return 1 - (1 - p21) * (1 - p21)
end
local v_u_22 = {}
local v_u_23 = nil
local function v_u_37() -- name: tick
    -- upvalues: (copy) v_u_22, (ref) v_u_23
    local v24 = os.clock()
    local v25 = {}
    for v26 in v_u_22 do
        table.insert(v25, v26)
    end
    for _, v27 in v25 do
        local v28 = v_u_22[v27]
        if not v28 then
            continue
        end
        local v29 = (v24 - v28.t0) / v28.time
        local v30 = math.clamp(v29, 0, 1)
        local v31 = v28.step
        local v32, v33 = pcall(v31, v30)
        if not v32 then
            warn("[UIKit] a motion\'s step failed and was dropped:", v33)
            v30 = 1
        end
        if v30 < 1 or v_u_22[v27] ~= v28 then
            continue
        end
        v_u_22[v27] = nil
        if not v28.done then
            continue
        end
        local v34 = v28.done
        local v35, v36 = pcall(v34)
        if v35 then
            continue
        end
        warn("[UIKit] a motion\'s done failed:", v36)
    end
    if next(v_u_22) == nil and v_u_23 then
        v_u_23:Disconnect()
        v_u_23 = nil
    end
end
function v_u_9.run(p38, p39, p40, p41) -- name: run
    -- upvalues: (copy) v_u_22, (ref) v_u_23, (copy) v_u_2, (copy) v_u_37
    v_u_22[p38] = {
        ["t0"] = os.clock(),
        ["time"] = math.max(p39, 0.001),
        ["step"] = p40,
        ["done"] = p41
    }
    p40(0)
    if not v_u_23 then
        v_u_23 = v_u_2.RenderStepped:Connect(v_u_37)
    end
end
function v_u_9.stop(p42) -- name: stop
    -- upvalues: (copy) v_u_22
    v_u_22[p42] = nil
end
local v_u_43 = {}
local function v_u_49(p44, p45) -- name: probe
    -- upvalues: (copy) v_u_43
    local v46 = v_u_43[p44]
    if not v46 then
        v46 = {}
        v_u_43[p44] = v46
    end
    local v47 = v46[p45]
    if not v47 or v47.Parent ~= p44 then
        v47 = Instance.new("ScreenGui")
        v47.Name = ("UIKitSize_%*"):format(p45)
        v47.ResetOnSpawn = false
        v47.IgnoreGuiInset = true
        local v48
        if p45 == "safe" then
            v48 = Enum.ScreenInsets.DeviceSafeInsets
        else
            v48 = Enum.ScreenInsets.None
        end
        v47.ScreenInsets = v48
        v47.Enabled = true
        v47.Parent = p44
        v46[p45] = v47
    end
    return v47
end
function v_u_9.screen(p50, p51, p52, p53) -- name: screen
    -- upvalues: (copy) v_u_49, (copy) v_u_9
    local v54 = Instance.new("ScreenGui")
    v54.Name = p50
    v54.ResetOnSpawn = false
    v54.IgnoreGuiInset = true
    local v55
    if p52 == "safe" then
        v55 = Enum.ScreenInsets.DeviceSafeInsets
    else
        v55 = Enum.ScreenInsets.None
    end
    v54.ScreenInsets = v55
    v54.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v54.DisplayOrder = p51
    local v_u_56 = Instance.new("Frame")
    v_u_56.Name = "Root"
    v_u_56.BackgroundTransparency = 1
    local v_u_57 = Instance.new("UIScale")
    v_u_57.Parent = v_u_56
    v_u_56.Parent = v54
    local v_u_58 = v_u_49(p53, p52)
    local function v64() -- name: fit
        -- upvalues: (copy) v_u_58, (ref) v_u_9, (copy) v_u_57, (copy) v_u_56
        local v59 = v_u_58.AbsoluteSize
        local v60 = v59.X / v_u_9.SAFE_W
        local v61 = v59.Y / v_u_9.H
        local v62 = math.min(v60, v61)
        local v63 = math.clamp(v62, 0.6, 1.5)
        v_u_57.Scale = v63
        v_u_56.Size = UDim2.fromOffset(v59.X / v63, v59.Y / v63)
    end
    local v_u_65 = v_u_58:GetPropertyChangedSignal("AbsoluteSize"):Connect(v64)
    v54.Destroying:Connect(function()
        -- upvalues: (copy) v_u_65
        v_u_65:Disconnect()
    end)
    v54.Parent = p53
    local v66 = v_u_58.AbsoluteSize
    local v67 = v66.X / v_u_9.SAFE_W
    local v68 = v66.Y / v_u_9.H
    local v69 = math.min(v67, v68)
    local v70 = math.clamp(v69, 0.6, 1.5)
    v_u_57.Scale = v70
    v_u_56.Size = UDim2.fromOffset(v66.X / v70, v66.Y / v70)
    return v54, v_u_56, function()
        -- upvalues: (copy) v_u_57
        return v_u_57.Scale
    end
end
function v_u_9.topbar(p71, p72) -- name: topbar
    -- upvalues: (copy) v_u_1
    local v73 = v_u_1.TopbarInset
    local v74 = p71.AbsolutePosition.X
    return (v73.Min.X - v74) / p72, (v73.Max.X - v74) / p72, v73.Height / p72
end
function v_u_9.box(p75, p76, p77, p78, p79, p80) -- name: box
    -- upvalues: (copy) v_u_9
    local v81 = Instance.new("Frame")
    v81.Size = p76
    v81.Position = p77
    v81.AnchorPoint = p78 or Vector2.zero
    v81.BorderSizePixel = 0
    v81.BackgroundColor3 = p79 or v_u_9.C.frame
    v81.BackgroundTransparency = p79 and 0 or 1
    if p80 then
        local v82 = Instance.new("UICorner")
        v82.CornerRadius = UDim.new(0.5, 0)
        v82.Parent = v81
    end
    v81.Parent = p75
    return v81
end
function v_u_9.border(p83, p84, p85, p86) -- name: border
    local v_u_87 = Instance.new("UIStroke")
    v_u_87.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v_u_87.BorderStrokePosition = Enum.BorderStrokePosition.Inner
    p86 = p86
    local v88
    if p86 then
        v88 = p86
    elseif p83:FindFirstChildOfClass("UICorner") then
        v88 = Enum.LineJoinMode.Round
    else
        v88 = Enum.LineJoinMode.Miter
    end
    v_u_87.LineJoinMode = v88
    v_u_87.Thickness = p84
    v_u_87.Color = p85
    v_u_87.Parent = p83
    if not p86 and v_u_87.LineJoinMode == Enum.LineJoinMode.Miter then
        local v_u_89 = nil
        v_u_89 = p83.ChildAdded:Connect(function(p90)
            -- upvalues: (copy) v_u_87, (ref) v_u_89
            if p90:IsA("UICorner") then
                v_u_87.LineJoinMode = Enum.LineJoinMode.Round
                v_u_89:Disconnect()
            end
        end)
    end
    return v_u_87
end
function v_u_9.lip(p91, p92, p93) -- name: lip
    local v94 = Instance.new("Frame")
    v94.Name = "Lip"
    v94.BorderSizePixel = 0
    v94.BackgroundColor3 = p93
    v94.Size = p91.Size
    v94.AnchorPoint = p91.AnchorPoint
    v94.Position = p91.Position + UDim2.fromOffset(0, p92)
    v94.ZIndex = p91.ZIndex - 1
    v94.Active = false
    local v95 = p91:FindFirstChildOfClass("UICorner")
    if v95 then
        v95:Clone().Parent = v94
    end
    v94.Parent = p91.Parent
    return v94
end
function v_u_9.shade(p96, p97) -- name: shade
    local v98 = p96.BackgroundColor3
    p96.BackgroundColor3 = Color3.new(1, 1, 1)
    local v99 = Instance.new("UIGradient")
    v99.Rotation = 90
    v99.Color = ColorSequence.new(p97, v98)
    v99.Parent = p96
end
function v_u_9.disc(p100, p101, p102, p103, p104) -- name: disc
    -- upvalues: (copy) v_u_9
    local v105 = v_u_9.box(p100, UDim2.fromOffset(p101 - p103 * 2, p101 - p103 * 2), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5), p102, true)
    v_u_9.border(v105, p103, p104, Enum.LineJoinMode.Round).BorderStrokePosition = Enum.BorderStrokePosition.Outer
    return v105
end
function v_u_9.label(p106, p107, p108, p109, p110) -- name: label
    -- upvalues: (copy) v_u_9
    local v111 = Instance.new("TextLabel")
    v111.BackgroundTransparency = 1
    v111.Size = UDim2.new(1, 0, 0, p108)
    v111.FontFace = v_u_9.FONT
    v111.TextSize = p108
    v111.TextColor3 = p110 or v_u_9.C.frame
    v111.Text = p107
    v111.TextWrapped = false
    if p109 and p109 > 0 then
        local v112 = Instance.new("UIStroke")
        v112.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        v112.LineJoinMode = Enum.LineJoinMode.Round
        v112.Color = v_u_9.C.ink
        v112.Thickness = p109
        v112.Parent = v111
    end
    v111.Parent = p106
    return v111
end
function v_u_9.textWidth(p113) -- name: textWidth
    local v114 = p113
    local v115 = 1
    while p113 and not p113:IsA("LayerCollector") do
        local v116 = p113:FindFirstChildOfClass("UIScale")
        if v116 then
            v115 = v115 * v116.Scale
        end
        p113 = p113.Parent
    end
    return v114.TextBounds.X / math.max(v115, 0.001)
end
function v_u_9.titleColour(p117) -- name: titleColour
    -- upvalues: (copy) v_u_9
    local v118
    if p117 > 0 then
        v118 = v_u_9.C.tiers[p117]
        if not v118 then
            return v_u_9.C.key
        end
    else
        v118 = v_u_9.C.key
    end
    return v118
end
function v_u_9.words(p119) -- name: words
    return string.gsub(string.upper(p119), " ", "  ")
end
function v_u_9.fade(p120, p121) -- name: fade
    if p120:GetAttribute("Soft") then
        for _, v122 in p120:GetChildren() do
            local v123 = v122:GetAttribute("Clear")
            if not v122:IsA("TextLabel") or type(v123) ~= "number" then
                continue
            end
            local v124 = v123 + (1 - v123) * p121
            v122.TextTransparency = v124
            local v125 = v122:FindFirstChildOfClass("UIStroke")
            if not v125 then
                continue
            end
            v125.Transparency = v124
        end
    else
        p120.TextTransparency = p121
        local v126 = p120:FindFirstChildOfClass("UIStroke")
        if v126 then
            v126.Transparency = p121
        end
    end
end
function v_u_9.diamond(p127, p128, p129, p130) -- name: diamond
    -- upvalues: (copy) v_u_9
    local v131 = v_u_9.box(p127, UDim2.fromOffset(p128, p128), UDim2.new(), Vector2.new(0.5, 0.5), p129)
    v131.Rotation = 45
    v_u_9.border(v131, p130, v_u_9.C.ink)
    return v131
end
function v_u_9.stroke(p132, p133, p134, p135, p136, p137, p138, p139) -- name: stroke
    -- upvalues: (copy) v_u_9
    local v140 = p136 - p134
    local v141 = p137 - p135
    local v142 = v140 * v140 + v141 * v141
    local v143 = math.sqrt(v142)
    local v144 = v_u_9.box(p132, UDim2.fromOffset((v143 + p138) * p133, p138 * p133), UDim2.fromOffset((p134 + p136) / 2 * p133, (p135 + p137) / 2 * p133), Vector2.new(0.5, 0.5), p139, true)
    local v145 = math.atan2(v141, v140)
    v144.Rotation = math.deg(v145)
    return v144
end
function v_u_9.backArrow(p146, p147, p148) -- name: backArrow
    -- upvalues: (copy) v_u_9
    local v149 = v_u_9.box(p146, UDim2.fromOffset(p147, p147), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
    local v150 = p147 / 30
    v_u_9.box(v149, UDim2.fromOffset(v150 * 21.5, v150 * 4.5), UDim2.fromOffset(v150 * 22, v150 * 16.5), Vector2.new(0.5, 0.5), p148, true).Rotation = -90
    v_u_9.box(v149, UDim2.fromOffset(v150 * 21.5, v150 * 4.5), UDim2.fromOffset(v150 * 13.5, v150 * 8), Vector2.new(0.5, 0.5), p148, true).Rotation = 180
    v_u_9.box(v149, UDim2.fromOffset(v150 * 12.98528137423857, v150 * 4.5), UDim2.fromOffset(v150 * 8, v150 * 5), Vector2.new(0.5, 0.5), p148, true).Rotation = -45
    v_u_9.box(v149, UDim2.fromOffset(v150 * 12.98528137423857, v150 * 4.5), UDim2.fromOffset(v150 * 8, v150 * 11), Vector2.new(0.5, 0.5), p148, true).Rotation = 45
    return v149
end
function v_u_9.medal(p151, p152, p153) -- name: medal
    -- upvalues: (copy) v_u_5, (copy) v_u_9
    local v154 = v_u_5.medals[p153] or v_u_5.medals[1]
    if v154.image == "" then
        local v155 = v_u_9.box(p151, UDim2.fromOffset(p152, p152), UDim2.new(), Vector2.new(0.5, 0.5))
        for v156, v157 in { -18, 18 } do
            local v158 = v_u_9.box
            local v159 = UDim2.fromOffset(p152 * 0.24, p152 * 0.72)
            local v160 = UDim2.new(0.5, (v156 == 1 and -1 or 1) * p152 * 0.17, 0, -p152 * 0.42)
            local v161 = Vector2.new(0.5, 0)
            local v162
            if v156 == 1 then
                v162 = v_u_9.C.frame
            else
                v162 = v_u_9.C.volt
            end
            local v163 = v158(v155, v159, v160, v161, v162)
            v163.Rotation = v157
            v163.ZIndex = 1
            v_u_9.border(v163, 2, v_u_9.C.ink)
        end
        local v164 = v_u_9.disc(v155, p152, v_u_9.C.tiers[p153] or v_u_9.C.tiers[1], 3, v_u_9.C.ink)
        v164.Name = "Metal"
        v164.ZIndex = 2
        local v165 = v_u_9.diamond(v164, p152 * 0.32, v_u_9.C.frame, 2)
        v165.Position = UDim2.fromScale(0.5, 0.5)
        v165.ZIndex = 3
        return v155
    end
    local v166 = Instance.new("ImageLabel")
    v166.Name = "Medal"
    v166.BackgroundTransparency = 1
    v166.BorderSizePixel = 0
    v166.Image = v154.image
    v166.ImageRectOffset = Vector2.new(v154.x, v154.y)
    v166.ImageRectSize = Vector2.new(v154.w, v154.h)
    v166.Size = UDim2.fromOffset(p152 * 1.5, p152 * 1.5)
    v166.AnchorPoint = Vector2.new(0.5, 0.6)
    v166.Parent = p151
    return v166
end
function v_u_9.setMedal(p167, p168) -- name: setMedal
    -- upvalues: (copy) v_u_5, (copy) v_u_9
    if p167:IsA("ImageLabel") then
        local v169 = v_u_5.medals[p168] or v_u_5.medals[1]
        p167.ImageRectOffset = Vector2.new(v169.x, v169.y)
    else
        local v170 = p167:FindFirstChild("Metal")
        if v170 then
            v170.BackgroundColor3 = v_u_9.C.tiers[p168] or v_u_9.C.tiers[1]
        end
    end
end
function v_u_9.holdFill(p171, p_u_172, p_u_173, p174) -- name: holdFill
    p171.BackgroundColor3 = Color3.new(1, 1, 1)
    local v_u_175 = Instance.new("UIGradient")
    v_u_175.Rotation = 90
    v_u_175.Parent = p171
    local v_u_176 = p174 or 0
    local v_u_177 = -1
    return function(p178)
        -- upvalues: (ref) v_u_177, (copy) v_u_176, (copy) v_u_175, (copy) p_u_173, (copy) p_u_172
        local v179 = math.clamp(p178, 0, 1)
        local v180 = v179 - v_u_177
        if math.abs(v180) < 0.001 then
            return
        else
            v_u_177 = v179
            local v181 = v179 <= 0 and 1 or 1 - (v_u_176 + (1 - 2 * v_u_176) * v179)
            if v181 <= 0.001 then
                v_u_175.Color = ColorSequence.new(p_u_173)
                return
            elseif v181 >= 0.999 then
                v_u_175.Color = ColorSequence.new(p_u_172)
            else
                local v182 = v_u_175
                local v183 = ColorSequence.new
                local v184 = {}
                local v185 = ColorSequenceKeypoint.new(0, p_u_172)
                local v186 = ColorSequenceKeypoint.new(v181, p_u_172)
                local v187 = ColorSequenceKeypoint.new
                local v188 = v181 + 0.001
                __set_list(v184, 1, {v185, v186, v187(math.min(v188, 0.9995), p_u_173), ColorSequenceKeypoint.new(1, p_u_173)})
                v182.Color = v183(v184)
            end
        end
    end
end
local v_u_189 = setmetatable({}, {
    ["__mode"] = "k"
})
function v_u_9.button(p190, p191, p192, p193, p_u_194, p_u_195, p196) -- name: button
    -- upvalues: (copy) v_u_189, (copy) v_u_9, (copy) v_u_11, (copy) v_u_6
    local v197, v198
    if p196 then
        v197 = Instance.new("Frame")
        v197.BackgroundTransparency = 1
        v_u_189[v197] = true
        v198 = {}
        local v199 = UDim2.fromScale(0.72, 1)
        local v200 = Instance.new("TextButton")
        v200.Size = v199
        v200.BackgroundTransparency = 1
        v200.Text = ""
        v200.AutoButtonColor = false
        v200.Parent = v197
        local v201 = UDim2.fromScale(1, 0.72)
        local v202 = Instance.new("TextButton")
        v202.Size = v201
        v202.BackgroundTransparency = 1
        v202.Text = ""
        v202.AutoButtonColor = false
        v202.Parent = v197
        __set_list(v198, 1, {v200, v202})
        for _, v203 in v198 do
            v203.AnchorPoint = Vector2.new(0.5, 0.5)
            v203.Position = UDim2.fromScale(0.5, 0.5)
        end
        v198[2].Selectable = false
        local v204 = v_u_9.padRing(true)
        v204.Size = UDim2.new(1.3888888888888888, 14, 1, 14)
        v204.Position = UDim2.new(-0.19444444444444442, -7, 0, -7)
        v198[1].SelectionImageObject = v204
    else
        local v205 = UDim2.new()
        v197 = Instance.new("TextButton")
        v197.Size = v205
        v197.BackgroundTransparency = 1
        v197.Text = ""
        v197.AutoButtonColor = false
        v197.Parent = p190
        v198 = { v197 }
    end
    v197.Size = UDim2.fromOffset(p191, p191)
    v197.Position = p192
    v197.AnchorPoint = p193
    v197.Parent = p190
    local v206 = v_u_9.box(v197, UDim2.fromScale(1, 1), UDim2.fromScale(0.5, v_u_11.pressY), Vector2.new(0.5, v_u_11.pressY))
    local v207 = Instance.new("UIScale")
    v207.Parent = v206
    local v_u_208 = {
        ["hit"] = v197,
        ["tap"] = v198[1],
        ["face"] = v206,
        ["scale"] = v207
    }
    local v_u_209 = nil
    local function v213(p_u_210) -- name: began
        -- upvalues: (ref) v_u_209, (ref) v_u_9, (copy) v_u_208, (copy) p_u_195, (copy) p_u_194
        local v211 = p_u_210.UserInputType
        if v211 == Enum.UserInputType.Touch or v211 == Enum.UserInputType.MouseButton1 then
            if p_u_210 ~= v_u_209 then
                v_u_209 = p_u_210
                v_u_9.squash(v_u_208)
                if p_u_195 then
                    p_u_195(true)
                end
                local v_u_212 = nil
                v_u_212 = p_u_210:GetPropertyChangedSignal("UserInputState"):Connect(function()
                    -- upvalues: (copy) p_u_210, (ref) v_u_212, (ref) v_u_209, (ref) v_u_9, (ref) v_u_208, (ref) p_u_195
                    if p_u_210.UserInputState == Enum.UserInputState.End or p_u_210.UserInputState == Enum.UserInputState.Cancel then
                        v_u_212:Disconnect()
                        if v_u_209 == p_u_210 then
                            v_u_209 = nil
                        end
                        v_u_9.unsquash(v_u_208)
                        if p_u_195 then
                            p_u_195(false)
                        end
                    end
                end)
                if p_u_194 then
                    p_u_194(p_u_210)
                end
            end
        else
            return
        end
    end
    for _, v214 in v198 do
        v214.InputBegan:Connect(v213)
    end
    v198[1].Activated:Connect(function(p215)
        -- upvalues: (ref) v_u_6, (ref) v_u_9, (copy) v_u_208, (copy) p_u_195, (copy) p_u_194
        if p215 and v_u_6.isPad(p215.UserInputType) then
            v_u_9.squash(v_u_208)
            if p_u_195 then
                p_u_195(true)
            end
            if p_u_194 then
                p_u_194(p215)
            end
            task.delay(0.12, function()
                -- upvalues: (ref) v_u_9, (ref) v_u_208, (ref) p_u_195
                v_u_9.unsquash(v_u_208)
                if p_u_195 then
                    p_u_195(false)
                end
            end)
        end
    end)
    return v_u_208
end
function v_u_9.squash(p_u_216) -- name: squash
    -- upvalues: (copy) v_u_11, (copy) v_u_9
    local v_u_217 = p_u_216.scale.Scale
    local v_u_218 = p_u_216.press or v_u_11.press
    v_u_9.run(p_u_216.scale, p_u_216.pressIn or v_u_11.pressIn, function(p219)
        -- upvalues: (copy) p_u_216, (copy) v_u_217, (copy) v_u_218
        p_u_216.scale.Scale = v_u_217 + (v_u_218 - v_u_217) * (1 - (1 - p219) * (1 - p219))
    end)
end
function v_u_9.unsquash(p_u_220, p221, p222) -- name: unsquash
    -- upvalues: (copy) v_u_11, (copy) v_u_9
    local v_u_223 = p_u_220.scale.Scale
    local v_u_224 = p221 or (p_u_220.rest or 1)
    local v_u_225 = p222 or p_u_220.peak
    if not v_u_225 then
        if v_u_224 > 1 then
            v_u_225 = v_u_224 + 0.025
        else
            v_u_225 = v_u_11.release
        end
    end
    v_u_9.run(p_u_220.scale, p_u_220.pressOut or v_u_11.pressOut, function(p226)
        -- upvalues: (copy) p_u_220, (copy) v_u_223, (copy) v_u_225, (copy) v_u_224
        local v227 = p_u_220.scale
        local v228
        if p226 < 0.55 then
            local v229 = v_u_223
            local v230 = v_u_225 - v_u_223
            local v231 = p226 / 0.55
            v228 = v229 + v230 * (1 - (1 - v231) * (1 - v231))
        else
            local v232 = v_u_225
            local v233 = v_u_224 - v_u_225
            local v234 = (p226 - 0.55) / 0.45
            v228 = v232 + v233 * (1 - (1 - v234) * (1 - v234))
        end
        v227.Scale = v228
    end)
end
function v_u_9.tweenScale(p_u_235, p_u_236, p237) -- name: tweenScale
    -- upvalues: (copy) v_u_9
    local v_u_238 = p_u_235.scale.Scale
    local v239 = v_u_238 - p_u_236
    if math.abs(v239) < 0.0001 then
        v_u_9.stop(p_u_235.scale)
        p_u_235.scale.Scale = p_u_236
    else
        v_u_9.run(p_u_235.scale, p237 or 0.08, function(p240)
            -- upvalues: (copy) p_u_235, (copy) v_u_238, (copy) p_u_236
            p_u_235.scale.Scale = v_u_238 + (p_u_236 - v_u_238) * (1 - (1 - p240) * (1 - p240))
        end)
    end
end
function v_u_9.padRing(p241) -- name: padRing
    -- upvalues: (copy) v_u_9
    local v242 = Instance.new("Frame")
    v242.Name = "PadRing"
    v242.BackgroundTransparency = 1
    v242.Size = UDim2.new(1, 14, 1, 14)
    v242.Position = UDim2.fromOffset(-7, -7)
    local v243 = Instance.new("UICorner")
    local v244
    if p241 then
        v244 = UDim.new(0.5, 0)
    else
        v244 = UDim.new(0, 16)
    end
    v243.CornerRadius = v244
    v243.Parent = v242
    local v245 = Instance.new("UIStroke")
    v245.Thickness = 5
    v245.Color = v_u_9.C.volt
    v245.LineJoinMode = Enum.LineJoinMode.Round
    v245.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v245.Parent = v242
    local v246 = Instance.new("Frame")
    v246.BackgroundTransparency = 1
    v246.Size = UDim2.new(1, 10, 1, 10)
    v246.Position = UDim2.fromOffset(-5, -5)
    v243:Clone().Parent = v246
    local v247 = Instance.new("UIStroke")
    v247.Thickness = 3
    v247.Color = v_u_9.C.ink
    v247.LineJoinMode = Enum.LineJoinMode.Round
    v247.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v247.Parent = v246
    v246.Parent = v242
    return v242
end
local v_u_248 = {}
local v_u_249 = {}
local v_u_250 = utf8.char(57346)
local v_u_251 = setmetatable({}, {
    ["__mode"] = "k"
})
function v_u_9.deliberate(p252) -- name: deliberate
    -- upvalues: (copy) v_u_251, (copy) v_u_248
    v_u_251[p252] = true
    for _, v253 in v_u_248 do
        if v253.b.hit ~= p252 or v253.key ~= Enum.KeyCode.ButtonA then
            continue
        end
        v253.quiet = true
        v253.badge.Visible = false
    end
end
function v_u_9.isDeliberate(p254) -- name: isDeliberate
    -- upvalues: (copy) v_u_251, (copy) v_u_189, (copy) v_u_250
    if v_u_251[p254] then
        return true
    end
    local v255 = p254.Parent
    if v255 and v_u_251[v255] then
        return true
    end
    if v255 then
        if not v_u_189[v255] then
            v255 = p254
        end
    else
        v255 = p254
    end
    for _, v256 in { v255, table.unpack(v255:GetDescendants()) } do
        if not ((v256:IsA("TextLabel") or v256:IsA("TextButton")) and string.find(v256.Text, v_u_250, 1, true)) then
            continue
        end
        return true
    end
    return false
end
function v_u_9.primaryIn(p257) -- name: primaryIn
    -- upvalues: (copy) v_u_248, (copy) v_u_9
    for _, v258 in v_u_248 do
        if v258.key ~= Enum.KeyCode.ButtonA or (v258.quiet or (not v258.b.tap:IsDescendantOf(p257) or (not v_u_9.onScreen(v258.b.hit) or v_u_9.isDeliberate(v258.b.hit)))) then
            continue
        end
        return v258.b.tap
    end
    return nil
end
function v_u_9.hasShortcut(p259) -- name: hasShortcut
    -- upvalues: (copy) v_u_248, (copy) v_u_9
    for _, v260 in v_u_248 do
        if v260.quiet or p259 ~= v260.b.hit and not p259:IsDescendantOf(v260.b.hit) or v260.key == Enum.KeyCode.ButtonA and v_u_9.isDeliberate(v260.b.hit) then
            continue
        end
        return true
    end
    return false
end
function v_u_9.setShortcutKey(p261, p262) -- name: setShortcutKey
    -- upvalues: (copy) v_u_248, (copy) v_u_6
    for _, v263 in v_u_248 do
        if v263.b ~= p261 or v263.key == p262 then
            continue
        end
        v263.key = p262
        local v264 = v263.badge
        local v265 = v_u_6.glyph(p261.hit, p262, v264.Size.Y.Offset)
        v265.AnchorPoint = v264.AnchorPoint
        v265.Position = v264.Position
        v265.ZIndex = v264.ZIndex
        v265.Visible = v264.Visible
        v263.badge = v265
        v264:Destroy()
    end
end
local v_u_266 = {
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonB,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonY,
    Enum.KeyCode.ButtonL1,
    Enum.KeyCode.ButtonR1
}
function v_u_9.onScreen(p267) -- name: onScreen
    -- upvalues: (copy) v_u_8
    local v268 = p267:FindFirstAncestorWhichIsA("LayerCollector")
    local v269 = v_u_8.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not (v268 and (v269 and (v268:IsDescendantOf(v269) and v268.Enabled))) then
        return false
    end
    local v270 = p267
    while p267 and p267 ~= v268 do
        if p267:IsA("GuiObject") and not p267.Visible then
            return false
        end
        p267 = p267.Parent
    end
    local v271 = v270.AbsolutePosition
    local v272 = v270.AbsoluteSize
    local v273 = workspace.CurrentCamera.ViewportSize
    local v274
    if v272.X > 0 and (v271.X + v272.X > 0 and (v271.Y + v272.Y > 0 and v271.X < v273.X)) then
        v274 = v271.Y < v273.Y
    else
        v274 = false
    end
    return v274
end
local v_u_275 = nil
local function v_u_285(_, p276, p277) -- name: padAction
    -- upvalues: (copy) v_u_249, (ref) v_u_275, (copy) v_u_1, (copy) v_u_248, (copy) v_u_9
    local v278 = p277.KeyCode
    if p276 ~= Enum.UserInputState.Begin then
        if not v_u_249[v278] then
            return Enum.ContextActionResult.Pass
        end
        if p276 == Enum.UserInputState.End or p276 == Enum.UserInputState.Cancel then
            v_u_249[v278] = nil
        end
        return Enum.ContextActionResult.Sink
    end
    if v_u_275 and v_u_275(v278) then
        v_u_249[v278] = true
        return Enum.ContextActionResult.Sink
    end
    if v278 == Enum.KeyCode.ButtonA and v_u_1.SelectedObject ~= nil then
        return Enum.ContextActionResult.Pass
    end
    local v279 = nil
    for _, v280 in v_u_248 do
        if v280.key ~= v278 or (v280.b.hit.Parent == nil or (not v_u_9.onScreen(v280.b.hit) or v278 == Enum.KeyCode.ButtonA and v_u_9.isDeliberate(v280.b.hit))) then
            continue
        end
        if v279 then
            local v281 = v280.b.hit:FindFirstAncestorWhichIsA("ScreenGui")
            local v282 = not v281 and 0 or v281.DisplayOrder
            local v283 = v279.b.hit:FindFirstAncestorWhichIsA("ScreenGui")
            if (not v283 and 0 or v283.DisplayOrder) > v282 then
                continue
            end
        end
        v279 = v280
    end
    if not v279 then
        return Enum.ContextActionResult.Pass
    end
    v_u_249[v278] = true
    local v284 = v279.b
    v_u_9.squash(v284)
    task.delay(0.12, v_u_9.unsquash, v284)
    task.spawn(v279.fire)
    return Enum.ContextActionResult.Sink
end
local v_u_286 = false
local function v_u_292() -- name: bindPad
    -- upvalues: (ref) v_u_286, (copy) v_u_7, (copy) v_u_285, (copy) v_u_266, (copy) v_u_6, (copy) v_u_248
    if not v_u_286 then
        v_u_286 = true
        local v287 = v_u_266
        v_u_7:BindActionAtPriority("UIKitPad", v_u_285, false, Enum.ContextActionPriority.High.Value + 20, table.unpack(v287))
        v_u_6.onChange(function(p288)
            -- upvalues: (ref) v_u_248
            for _, v289 in v_u_248 do
                local v290 = v289.badge
                local v291
                if p288 then
                    v291 = not v289.quiet
                else
                    v291 = p288
                end
                v290.Visible = v291
            end
        end)
    end
end
function v_u_9.backKey(p293, p294) -- name: backKey
    -- upvalues: (copy) v_u_292, (copy) v_u_248
    v_u_292()
    local v_u_295 = Instance.new("Frame")
    local v296 = Instance.new("UIScale")
    v296.Parent = v_u_295
    local v_u_297 = {
        ["hit"] = nil,
        ["tap"] = nil,
        ["face"] = nil,
        ["scale"] = nil,
        ["hit"] = p293,
        ["face"] = v_u_295,
        ["scale"] = v296
    }
    local v298 = v_u_248
    local v299 = {
        ["b"] = nil,
        ["key"] = nil,
        ["fire"] = nil,
        ["badge"] = nil,
        ["quiet"] = true,
        ["b"] = v_u_297,
        ["key"] = Enum.KeyCode.ButtonB,
        ["fire"] = p294,
        ["badge"] = v_u_295
    }
    table.insert(v298, v299)
    p293.Destroying:Connect(function()
        -- upvalues: (ref) v_u_248, (copy) v_u_297, (copy) v_u_295
        for v300, v301 in v_u_248 do
            if v301.b ~= v_u_297 then
                continue
            end
            table.remove(v_u_248, v300)
        end
        v_u_295:Destroy()
    end)
end
function v_u_9.padFirst(p302) -- name: padFirst
    -- upvalues: (ref) v_u_275, (copy) v_u_292
    v_u_275 = p302
    v_u_292()
end
function v_u_9.shortcut(p_u_303, p304, p305, p306, p307) -- name: shortcut
    -- upvalues: (copy) v_u_292, (copy) v_u_6, (copy) v_u_248
    v_u_292()
    local v308 = v_u_6.glyph(p_u_303.hit, p304, p307 or 34)
    v308.AnchorPoint = Vector2.new(0.5, 0.5)
    v308.Position = p306 or UDim2.fromScale(0, 0.5)
    v308.ZIndex = 20
    v308.Visible = v_u_6.active()
    local v309 = v_u_248
    table.insert(v309, {
        ["b"] = p_u_303,
        ["key"] = p304,
        ["fire"] = p305,
        ["badge"] = v308
    })
    p_u_303.hit.Destroying:Connect(function()
        -- upvalues: (ref) v_u_248, (copy) p_u_303
        for v310, v311 in v_u_248 do
            if v311.b ~= p_u_303 then
                continue
            end
            table.remove(v_u_248, v310)
            return
        end
    end)
end
local v_u_312 = {
    ["top"] = Vector2.new(0, -96),
    ["bottom"] = Vector2.new(0, 96),
    ["right"] = Vector2.new(240, 0),
    ["left"] = Vector2.new(-220, 0),
    ["drawer"] = Vector2.new(300, 0)
}
local v_u_313 = {}
function v_u_9.setHome(p314, p315) -- name: setHome
    -- upvalues: (copy) v_u_313, (copy) v_u_22
    v_u_313[p314] = p315
    if not v_u_22[p314] then
        p314.Position = p315
    end
end
function v_u_9.slide(p_u_316, p317, p318, p319) -- name: slide
    -- upvalues: (copy) v_u_313, (copy) v_u_312, (copy) v_u_9, (copy) v_u_11
    local v_u_320 = v_u_313[p_u_316] or p_u_316.Position
    v_u_313[p_u_316] = v_u_320
    local v_u_321 = v_u_312[p317] or Vector2.zero
    if p318 then
        p_u_316.Visible = true
        if p319 then
            local v322 = v_u_321.X
            local v323 = math.abs(v322)
            local v324 = v_u_321.Y
            local v325 = math.abs(v324)
            local v326 = math.max(v323, v325)
            local v327
            if v_u_321.X == 0 then
                v327 = v_u_11.drop * v_u_9.H
            else
                v327 = v_u_11.slide * v_u_9.W
            end
            local v_u_328 = v_u_9.sFor(v327 / v326)
            v_u_9.run(p_u_316, v_u_11.slideTime, function(p329)
                -- upvalues: (ref) v_u_9, (copy) v_u_328, (copy) p_u_316, (copy) v_u_320, (copy) v_u_321
                local v330 = 1 - v_u_9.backOut(p329, v_u_328)
                p_u_316.Position = v_u_320 + UDim2.fromOffset(v_u_321.X * v330, v_u_321.Y * v330)
            end)
        else
            v_u_9.stop(p_u_316)
            p_u_316.Position = v_u_320 + UDim2.fromOffset(v_u_321.X * 0, v_u_321.Y * 0)
        end
    elseif p319 then
        v_u_9.run(p_u_316, v_u_11.outTime, function(p331)
            -- upvalues: (copy) p_u_316, (copy) v_u_320, (copy) v_u_321
            local v332 = p331 * p331 * p331
            p_u_316.Position = v_u_320 + UDim2.fromOffset(v_u_321.X * v332, v_u_321.Y * v332)
        end, function()
            -- upvalues: (copy) p_u_316, (copy) v_u_320, (copy) v_u_321
            p_u_316.Visible = false
            p_u_316.Position = v_u_320 + UDim2.fromOffset(v_u_321.X * 0, v_u_321.Y * 0)
        end)
    else
        v_u_9.stop(p_u_316)
        p_u_316.Visible = false
        p_u_316.Position = v_u_320 + UDim2.fromOffset(v_u_321.X * 0, v_u_321.Y * 0)
    end
end
function v_u_9.pop(p_u_333, p_u_334, p335, p336, p_u_337) -- name: pop
    -- upvalues: (copy) v_u_9
    local v_u_338 = p_u_334 >= 1 and 0 or v_u_9.sFor((p335 - 1) / (1 - p_u_334))
    v_u_9.run(p_u_333, p336, function(p339)
        -- upvalues: (copy) p_u_333, (copy) p_u_334, (ref) v_u_9, (copy) v_u_338, (copy) p_u_337
        p_u_333.Scale = p_u_334 + (1 - p_u_334) * v_u_9.backOut(p339, v_u_338)
        if p_u_337 then
            p_u_337(p339)
        end
    end)
end
function v_u_9.swap(p340) -- name: swap
    -- upvalues: (copy) v_u_9, (copy) v_u_11
    v_u_9.pop(p340, 1 - (1 - v_u_11.press) * 2.5, 1 + (v_u_11.popPeak - 1) * 2, 0.14)
end
function v_u_9.close(p_u_341, p_u_342, p343) -- name: close
    -- upvalues: (copy) v_u_9, (copy) v_u_11
    local v_u_344 = v_u_9.sFor(v_u_11.closeSwell / (1 - v_u_11.closeTo))
    v_u_9.run(p_u_341, v_u_11.closeTime, function(p345)
        -- upvalues: (copy) p_u_341, (ref) v_u_11, (ref) v_u_9, (copy) v_u_344, (copy) p_u_342
        p_u_341.Scale = 1 - (1 - v_u_11.closeTo) * v_u_9.backIn(p345, v_u_344)
        if p_u_342 then
            p_u_342(p345)
        end
    end, p343)
end
function v_u_9.bump(p_u_346, p347, p348) -- name: bump
    -- upvalues: (copy) v_u_11, (copy) v_u_9
    local v_u_349 = p347 or v_u_11.bump
    v_u_9.run(p_u_346, p348 or v_u_11.bumpTime, function(p350)
        -- upvalues: (copy) p_u_346, (copy) v_u_349
        local v351 = p_u_346
        local v352 = v_u_349 - 1
        local v353 = 3.141592653589793 * p350
        v351.Scale = 1 + v352 * math.sin(v353)
    end)
end
local v_u_354 = {}
function v_u_9.freeMouse(p355, p356) -- name: freeMouse
    -- upvalues: (copy) v_u_354
    v_u_354[p355] = p356 and true or nil
end
function v_u_9.freeMouseWhile(p_u_357) -- name: freeMouseWhile
    -- upvalues: (copy) v_u_9
    local function v361() -- name: sync
        -- upvalues: (ref) v_u_9, (copy) p_u_357
        local v358 = v_u_9.freeMouse
        local v359 = p_u_357
        local v360 = p_u_357.Enabled
        if v360 then
            v360 = p_u_357.Parent ~= nil
        end
        v358(v359, v360)
    end
    p_u_357:GetPropertyChangedSignal("Enabled"):Connect(v361)
    p_u_357.AncestryChanged:Connect(v361)
    local v362 = v_u_9.freeMouse
    local v363 = p_u_357.Enabled
    if v363 then
        v363 = p_u_357.Parent ~= nil
    end
    v362(p_u_357, v363)
end
function v_u_9.mouseFree() -- name: mouseFree
    -- upvalues: (copy) v_u_354
    return next(v_u_354) ~= nil
end
function v_u_9.mouseFreeBy() -- name: mouseFreeBy
    -- upvalues: (copy) v_u_354
    local v364 = {}
    for v365 in v_u_354 do
        local v366
        if typeof(v365) == "Instance" then
            v366 = v365:GetFullName()
        else
            v366 = tostring(v365)
        end
        table.insert(v364, v366)
    end
    table.sort(v364)
    return table.concat(v364, ", ")
end
function v_u_9.count(p_u_367, p_u_368, p369, p_u_370) -- name: count
    -- upvalues: (copy) v_u_9
    v_u_9.run(p_u_367, p369, function(p371)
        -- upvalues: (copy) p_u_367, (copy) p_u_370, (copy) p_u_368
        local v372 = p_u_367
        local v373 = p_u_370 or ""
        local v374 = p_u_368 * (p371 >= 1 and 1 or 1 - 2 ^ (-10 * p371))
        local v375 = math.round(v374)
        v372.Text = v373 .. tostring(v375)
    end)
end
local v_u_376 = {
    ["rookie"] = 1,
    ["club"] = 2,
    ["pro"] = 3,
    ["star"] = 4,
    ["legend"] = 5
}
function v_u_9.setIcon(p377, p378) -- name: setIcon
    -- upvalues: (copy) v_u_4, (copy) v_u_9, (copy) v_u_376
    local v379 = v_u_4.Postmatch
    local v380 = v379.Icons[p378]
    local v381 = p377:FindFirstChild("Plain")
    if v381 then
        v381:Destroy()
    end
    if v379.IconAtlas == 0 or not v380 then
        p377.Image = ""
        local v382 = v_u_9.C
        local v383 = v_u_376[p378]
        local v384
        if p378 == "coin" then
            v384 = v382.coin
        elseif p378 == "cup" then
            v384 = v382.cupDeep
        elseif p378 == "badge" then
            v384 = v382.lvlDeep
        elseif p378 == "gift" then
            v384 = v382.volt
        elseif p378 == "hand" then
            v384 = v382.frame
        else
            v384 = v382.road[v383 or 1]
        end
        local v385 = v_u_9.box(p377, UDim2.fromScale(0.84, 0.84), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5), v384, p378 == "coin")
        v385.Name = "Plain"
        if p378 ~= "coin" then
            local v386 = Instance.new("UICorner")
            v386.CornerRadius = UDim.new(0.28, 0)
            v386.Parent = v385
        end
        v_u_9.border(v385, 2, v382.ink)
        if v383 then
            local v387 = v_u_9.label
            local v388 = string.upper(p378)
            local v389 = string.sub(v388, 1, 1)
            local v390 = 14
            local v391 = 0
            local v392
            if v383 == 5 then
                v392 = v382.frame
            else
                v392 = v382.ink
            end
            local v393 = v387(v385, v389, v390, v391, v392)
            v393.Size = UDim2.fromScale(1, 1)
            v393.TextWrapped = true
            v393.TextScaled = true
        end
    else
        local v394 = v379.IconAtlas
        p377.Image = "rbxassetid://" .. tostring(v394)
        p377.ImageRectSize = Vector2.new(v379.AtlasCell, v379.AtlasCell)
        p377.ImageRectOffset = Vector2.new(v380[1] * v379.AtlasCell, v380[2] * v379.AtlasCell)
    end
end
function v_u_9.icon(p395, p396, p397) -- name: icon
    -- upvalues: (copy) v_u_9
    local v398 = Instance.new("ImageLabel")
    v398.Name = "Icon"
    v398.BackgroundTransparency = 1
    v398.BorderSizePixel = 0
    v398.Size = UDim2.fromOffset(p397, p397)
    v398.ScaleType = Enum.ScaleType.Fit
    v398.Parent = p395
    v_u_9.setIcon(v398, p396)
    return v398
end
function v_u_9.tierIcon(p399) -- name: tierIcon
    return ({
        "rookie",
        "club",
        "pro",
        "star",
        "legend"
    })[math.clamp(p399, 1, 5)]
end
function v_u_9.dial(p400, p401, p402, p403, p404, p405) -- name: dial
    -- upvalues: (copy) v_u_9
    local v406 = p405 and 0 or (p404 or 4)
    local v407 = v_u_9.box(p400, UDim2.fromOffset(p401, p401), UDim2.new())
    local v408
    if p405 then
        v408 = Color3.new(1, 1, 1)
    else
        v408 = v_u_9.C.well
    end
    local v409 = v_u_9.box(v407, UDim2.fromOffset(p401, p401), UDim2.new(), nil, v408, true)
    v409.ZIndex = 1
    if p405 then
        v409.BackgroundTransparency = 0.84
        local v410 = v_u_9.border(v409, 2, Color3.new(0, 0, 0), Enum.LineJoinMode.Round)
        v410.BorderStrokePosition = Enum.BorderStrokePosition.Outer
        v410.Transparency = 0.55
    elseif v406 > 0 then
        v_u_9.border(v409, v406, v_u_9.C.ink)
    end
    local v_u_411 = {}
    for _, v412 in { "right", "left" } do
        local v413 = v_u_9.box(v407, UDim2.fromOffset(p401 / 2, p401), UDim2.fromOffset(v412 ~= "right" and 0 or p401 / 2, 0))
        v413.ClipsDescendants = true
        v413.ZIndex = 2
        local v414 = v_u_9.box(v413, UDim2.fromOffset(p401, p401), UDim2.new(), nil, p403, true)
        v414.Position = UDim2.fromOffset(v412 ~= "right" and 0 or -p401 / 2, 0)
        local v415 = Instance.new("UIGradient")
        v415.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.499, 0),
            NumberSequenceKeypoint.new(0.5, 1),
            NumberSequenceKeypoint.new(1, 1)
        })
        v415.Parent = v414
        v_u_411[v412] = v415
    end
    local v416 = p401 - p402 * 2
    local v417
    if p405 then
        v417 = v_u_9.G.glass
    else
        v417 = v_u_9.C.ink
    end
    local v418 = v_u_9.box(v407, UDim2.fromOffset(v416, v416), UDim2.new(), nil, v417, true)
    v418.AnchorPoint = Vector2.new(0.5, 0.5)
    v418.Position = UDim2.fromScale(0.5, 0.5)
    v418.ZIndex = 3
    if p405 then
        v418.BackgroundTransparency = 0.08
        v_u_9.border(v418, 2, Color3.new(1, 1, 1), Enum.LineJoinMode.Round).Transparency = 0.8
    elseif v406 > 1 then
        v_u_9.border(v418, v406 - 1, v_u_9.C.ink)
    end
    local v419 = math.clamp(0, 0, 1)
    v_u_411.right.Rotation = math.min(v419, 0.5) * 360
    local v420 = v_u_411.left
    local v421 = v419 - 0.5
    v420.Rotation = math.max(v421, 0) * 360 + 180
    local v422 = Instance.new("UIScale")
    v422.Parent = v407
    return {
        ["f"] = v407,
        ["inner"] = v418,
        ["scale"] = v422,
        ["setFrac"] = function(p423) -- name: setFrac
            -- upvalues: (copy) v_u_411
            local v424 = math.clamp(p423, 0, 1)
            v_u_411.right.Rotation = math.min(v424, 0.5) * 360
            local v425 = v_u_411.left
            local v426 = v424 - 0.5
            v425.Rotation = math.max(v426, 0) * 360 + 180
        end
    }
end
local function v_u_437(p427, p428, p429, p430, p431, p432, p433, p434) -- name: shape
    -- upvalues: (copy) v_u_9
    local v435 = v_u_9.box(p427, UDim2.fromScale(p428, p429), UDim2.fromScale(p430, p431), Vector2.new(0.5, 0.5), p432)
    if p433 then
        local v436 = Instance.new("UICorner")
        v436.CornerRadius = UDim.new(p433, 0)
        v436.Parent = v435
    end
    v435.Rotation = p434 or 0
    return v435
end
function v_u_9.glyph(p438, p439, p440) -- name: glyph
    -- upvalues: (copy) v_u_9, (copy) v_u_10, (copy) v_u_437
    local v441 = v_u_9.C
    local v442 = v_u_9.box(p438, UDim2.fromOffset(p440, p440), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
    v442.Name = "Glyph"
    if p439 == "heart" then
        local v443 = v_u_10("#ff5a7a")
        v_u_9.box(v442, UDim2.fromScale(0.54, 0.54), UDim2.fromScale(0.5, 0.56), Vector2.new(0.5, 0.5), v443).Rotation = 45
        v_u_437(v442, 0.5, 0.5, 0.3, 0.37, v443, 0.5)
        v_u_437(v442, 0.5, 0.5, 0.7, 0.37, v443, 0.5)
        return v442
    end
    if p439 == "bell" then
        v_u_437(v442, 0.56, 0.56, 0.5, 0.42, v441.lvl, 0.5)
        local v444 = v441.lvl
        v_u_9.box(v442, UDim2.fromScale(0.56, 0.3), UDim2.fromScale(0.5, 0.6), Vector2.new(0.5, 0.5), v444).Rotation = 0
        v_u_437(v442, 0.82, 0.12, 0.5, 0.76, v441.lvl, 0.5)
        v_u_437(v442, 0.18, 0.18, 0.5, 0.88, v441.lvl, 0.5)
        v_u_437(v442, 0.12, 0.12, 0.5, 0.12, v441.lvl, 0.5)
        return v442
    end
    if p439 == "calendar" then
        v_u_437(v442, 0.8, 0.68, 0.5, 0.56, v441.frame, 0.14)
        v_u_437(v442, 0.8, 0.22, 0.5, 0.33, v441.cup, 0.3)
        v_u_437(v442, 0.1, 0.2, 0.33, 0.2, v441.frame, 0.5)
        v_u_437(v442, 0.1, 0.2, 0.67, 0.2, v441.frame, 0.5)
        v_u_437(v442, 0.13, 0.13, 0.3, 0.66, v441.ink, 0.3)
        v_u_437(v442, 0.13, 0.13, 0.5, 0.66, v441.ink, 0.3)
        v_u_437(v442, 0.13, 0.13, 0.7, 0.66, v441.ink, 0.3)
        return v442
    end
    if p439 ~= "update" then
        local v445 = v441.volt
        v_u_9.box(v442, UDim2.fromScale(0.22, 0.22), UDim2.fromScale(0.32, 0.7), Vector2.new(0.5, 0.5), v445).Rotation = 45
        v_u_437(v442, 0.86, 0.6, 0.5, 0.44, v441.volt, 0.3)
        v_u_437(v442, 0.12, 0.12, 0.3, 0.44, v441.ink, 0.5)
        v_u_437(v442, 0.12, 0.12, 0.5, 0.44, v441.ink, 0.5)
        v_u_437(v442, 0.12, 0.12, 0.7, 0.44, v441.ink, 0.5)
        return v442
    end
    v_u_437(v442, 0.84, 0.84, 0.5, 0.5, v441.volt, 0.5)
    v_u_437(v442, 0.5, 0.5, 0.5, 0.5, v441.ink, 0.5)
    local v446 = v441.ink
    v_u_9.box(v442, UDim2.fromScale(0.36, 0.16), UDim2.fromScale(0.8, 0.2), Vector2.new(0.5, 0.5), v446).Rotation = 45
    local v447 = v441.ink
    v_u_9.box(v442, UDim2.fromScale(0.36, 0.16), UDim2.fromScale(0.2, 0.8), Vector2.new(0.5, 0.5), v447).Rotation = 45
    local v448 = v441.volt
    v_u_9.box(v442, UDim2.fromScale(0.26, 0.26), UDim2.fromScale(0.9, 0.38), Vector2.new(0.5, 0.5), v448).Rotation = 45
    local v449 = v441.volt
    v_u_9.box(v442, UDim2.fromScale(0.26, 0.26), UDim2.fromScale(0.1, 0.62), Vector2.new(0.5, 0.5), v449).Rotation = 45
    return v442
end
v_u_9.SPOT = {
    ["dim"] = 0.38,
    ["dimColour"] = nil,
    ["radius"] = 20,
    ["clear"] = 0.07,
    ["rays"] = 2.6,
    ["raysClear"] = 0.87,
    ["turn"] = 12,
    ["glow"] = nil,
    ["glowClear"] = 0.72,
    ["drop"] = 12,
    ["disc"] = 76,
    ["discIn"] = 32,
    ["icon"] = 58,
    ["fadeIn"] = 0.2,
    ["icons"] = nil,
    ["dimColour"] = v_u_10("#04070f"),
    ["glow"] = Color3.fromRGB(175, 200, 255),
    ["icons"] = {
        ["heart"] = "rbxassetid://88923836898575",
        ["bell"] = "rbxassetid://130080442161760",
        ["calendar"] = "rbxassetid://138140930311774",
        ["talk"] = "rbxassetid://78625487663968",
        ["update"] = "rbxassetid://132282131832225",
        ["pass"] = "rbxassetid://88335418416762",
        ["tree"] = "rbxassetid://104861636498119"
    }
}
v_u_9.RAYS = "rbxassetid://104851967074298"
function v_u_9.spotIcon(p450, p451, p452) -- name: spotIcon
    -- upvalues: (copy) v_u_9
    local v453 = v_u_9.SPOT.icons[p451]
    if v453 == nil or v453 == "" then
        local v454 = v_u_9.glyph
        local v455 = p452 * 0.8
        return v454(p450, p451, (math.round(v455)))
    end
    local v456 = Instance.new("ImageLabel")
    v456.Name = "Icon"
    v456.BackgroundTransparency = 1
    v456.Image = v453
    v456.ScaleType = Enum.ScaleType.Fit
    v456.Size = UDim2.fromOffset(p452, p452)
    v456.AnchorPoint = Vector2.new(0.5, 0.5)
    v456.Position = UDim2.fromScale(0.5, 0.5)
    v456.Parent = p450
    return v456
end
local v_u_457 = setmetatable({}, {
    ["__mode"] = "k"
})
local v_u_458 = 0
function v_u_9.topSpot(p459) -- name: topSpot
    -- upvalues: (copy) v_u_457
    local v460 = -1
    local v461 = nil
    for _, v462 in p459 do
        local v463 = v462.Parent
        while v463 do
            local v464 = v_u_457[v463]
            if v464 then
                if v460 >= v464 then
                    break
                end
                v461 = v463
                v460 = v464
                break
            end
            v463 = v463.Parent
        end
    end
    return v461
end
function v_u_9.spotDim(p465, p466) -- name: spotDim
    -- upvalues: (copy) v_u_9
    local v_u_467 = v_u_9.SPOT
    local v_u_468 = Instance.new("TextButton")
    v_u_468.Name = "Dim"
    v_u_468.Size = UDim2.fromScale(1, 1)
    v_u_468.BackgroundColor3 = v_u_467.dimColour
    v_u_468.BackgroundTransparency = 1
    v_u_468.BorderSizePixel = 0
    v_u_468.AutoButtonColor = false
    v_u_468.Text = ""
    v_u_468.Selectable = false
    v_u_468.Parent = p465
    v_u_9.run(v_u_468, v_u_467.fadeIn, function(p469)
        -- upvalues: (copy) v_u_468, (copy) v_u_467
        v_u_468.BackgroundTransparency = 1 - (1 - v_u_467.dim) * p469
    end)
    if p466 then
        v_u_468.Activated:Connect(p466)
    end
    return v_u_468
end
function v_u_9.spotCard(p470, p471, p472, p473, p474, p475) -- name: spotCard
    -- upvalues: (copy) v_u_9, (ref) v_u_458, (copy) v_u_457, (copy) v_u_1, (copy) v_u_2
    local v_u_476 = v_u_9.SPOT
    local v_u_477 = v_u_9.box(p470, UDim2.fromOffset(p471, p472), p473, p474)
    v_u_477.Name = "Card"
    v_u_458 = v_u_458 + 1
    v_u_457[v_u_477] = v_u_458
    v_u_477.ZIndex = 2
    local v478 = Instance.new("UIScale")
    v478.Parent = v_u_477
    local function v479()
        -- upvalues: (ref) v_u_1
        return v_u_1.ReducedMotionEnabled
    end
    local v480, v481 = pcall(v479)
    if not v480 or v481 ~= true then
        local v_u_482 = Instance.new("ImageLabel")
        v_u_482.Name = "Rays"
        v_u_482.BackgroundTransparency = 1
        v_u_482.Image = "rbxassetid://104851967074298"
        v_u_482.ImageColor3 = Color3.new(1, 1, 1)
        v_u_482.ImageTransparency = v_u_476.raysClear
        v_u_482.Size = UDim2.fromOffset(p471 * v_u_476.rays, p471 * v_u_476.rays)
        v_u_482.Position = UDim2.fromScale(0.5, 0.5)
        v_u_482.AnchorPoint = Vector2.new(0.5, 0.5)
        v_u_482.ZIndex = 0
        v_u_482.Parent = v_u_477
        local v_u_483 = os.clock()
        local v_u_484 = nil
        v_u_484 = v_u_2.RenderStepped:Connect(function()
            -- upvalues: (copy) v_u_477, (ref) v_u_484, (copy) v_u_482, (copy) v_u_483, (copy) v_u_476
            if v_u_477.Parent then
                if v_u_477.Visible then
                    v_u_482.Rotation = (os.clock() - v_u_483) * v_u_476.turn
                end
            else
                v_u_484:Disconnect()
            end
        end)
    end
    local v485 = v_u_9.halo(v_u_477, Color3.new(0, 0, 0), 0.45)
    if v485 then
        v485.Position = UDim2.new(0.5, 0, 0.5, v_u_476.drop)
    end
    v_u_9.halo(v_u_477, v_u_476.glow, v_u_476.glowClear)
    local v486 = v_u_9.box(v_u_477, UDim2.fromScale(1, 1), UDim2.new())
    v486.Name = "Face"
    v486.ZIndex = 1
    v486.Active = true
    v_u_9.glassSkin(v486, "glass", v_u_476.radius)
    v486.BackgroundTransparency = v_u_476.clear
    if p475 then
        local v487 = v_u_9.box(v_u_477, UDim2.fromOffset(v_u_476.disc, v_u_476.disc), UDim2.new(0.5, 0, 0, v_u_476.discIn - v_u_476.disc), Vector2.new(0.5, 0))
        v487.Name = "Picture"
        v487.ZIndex = 3
        v_u_9.halo(v487, nil, nil, "round")
        local v488 = v_u_9.box(v487, UDim2.fromScale(1, 1), UDim2.new())
        v488.ZIndex = 1
        v_u_9.glassSkin(v488, "glass")
        v488.BackgroundTransparency = v_u_476.clear
        v_u_9.spotIcon(v488, p475, v_u_476.icon).ZIndex = 2
    end
    v_u_9.dropIn(v_u_477)
    return v_u_477, v486, v478
end
function v_u_9.spotSettle(p489) -- name: spotSettle
    -- upvalues: (copy) v_u_9
    for _, v490 in p489:GetChildren() do
        if v490.Name == "Dim" and v490:IsA("GuiObject") then
            v_u_9.stop(v490)
            v490.BackgroundTransparency = v_u_9.SPOT.dim
        else
            if v490.Name ~= "Card" or not v490:IsA("GuiObject") then
                continue
            end
            v_u_9.settle(v490)
        end
    end
end
local v_u_491 = 0
function v_u_9.spotlight(p492, p493, p494, p495, p496, p497, p_u_498) -- name: spotlight
    -- upvalues: (copy) v_u_9, (ref) v_u_491
    local v_u_499 = v_u_9.box(p492, UDim2.fromScale(1, 1), UDim2.new())
    v_u_499.Name = "Spotlight"
    v_u_491 = v_u_491 + 1
    v_u_499.Destroying:Once(function()
        -- upvalues: (ref) v_u_491
        v_u_491 = v_u_491 - 1
    end)
    local v_u_500 = false
    local v_u_501 = v_u_9.spotDim(v_u_499, function()
        -- upvalues: (copy) p_u_498, (ref) v_u_500
        if p_u_498 and not v_u_500 then
            p_u_498()
        end
    end)
    local _, v502, v_u_503 = v_u_9.spotCard(v_u_499, p493, p494, p495, p496, p497)
    if p_u_498 then
        v_u_9.backKey(v502, function()
            -- upvalues: (ref) v_u_500, (copy) p_u_498
            if not v_u_500 then
                p_u_498()
            end
        end)
    end
    return {
        ["card"] = v502,
        ["scale"] = v_u_503,
        ["close"] = function(p_u_504) -- name: close
            -- upvalues: (ref) v_u_500, (ref) v_u_9, (copy) v_u_501, (copy) v_u_503, (copy) v_u_499
            if not v_u_500 then
                v_u_500 = true
                v_u_9.stop(v_u_501)
                local v_u_505 = v_u_501.BackgroundTransparency
                v_u_9.close(v_u_503, function(p506)
                    -- upvalues: (ref) v_u_501, (copy) v_u_505
                    v_u_501.BackgroundTransparency = v_u_505 + (1 - v_u_505) * p506
                end, function()
                    -- upvalues: (ref) v_u_499, (copy) p_u_504
                    v_u_499:Destroy()
                    if p_u_504 then
                        p_u_504()
                    end
                end)
            end
        end
    }
end
function v_u_9.spotsUp() -- name: spotsUp
    -- upvalues: (ref) v_u_491
    return v_u_491
end
local v507 = {
    ["glass"] = nil,
    ["glassClear"] = 0.24,
    ["drawerClear"] = 0.06,
    ["buttonClear"] = 0.28,
    ["chipClear"] = 0.38,
    ["radius"] = 18,
    ["buttonRadius"] = 14,
    ["keyline"] = 2,
    ["keylineClear"] = 0.65,
    ["rim"] = 2,
    ["rimClear"] = 0.78,
    ["sub"] = nil,
    ["ink"] = nil,
    ["volt"] = nil,
    ["voltDown"] = nil,
    ["shadow"] = 3,
    ["shadowClear"] = 0.68,
    ["halo"] = nil,
    ["glow"] = 0.62,
    ["press"] = 0.94,
    ["drop"] = nil,
    ["slam"] = nil,
    ["icons"] = nil,
    ["slot"] = nil,
    ["glass"] = v_u_10("#0d142a"),
    ["sub"] = v_u_10("#b7c1d8"),
    ["ink"] = v_u_10("#0d142a"),
    ["volt"] = { v_u_10("#e6ff6a"), v_u_10("#d6ff2f"), v_u_10("#c5ee14") },
    ["voltDown"] = Color3.fromRGB(222, 222, 222),
    ["halo"] = {
        ["image"] = "rbxassetid://128267526789797",
        ["margin"] = 34,
        ["slice"] = nil,
        ["corner"] = 22,
        ["clear"] = 0.65,
        ["slice"] = Rect.new(56, 56, 60, 60)
    },
    ["drop"] = {
        ["time"] = 0.27,
        ["from"] = -34,
        ["over"] = 16,
        ["back"] = -3
    },
    ["slam"] = {
        ["from"] = 1.2,
        ["peak"] = 2,
        ["time"] = 0.2,
        ["step"] = 0.04,
        ["stroke"] = 3.5,
        ["drop"] = 6,
        ["dropClear"] = 0.6
    },
    ["icons"] = {
        ["vs"] = "rbxassetid://125653948096875",
        ["dance"] = "rbxassetid://125432652990851"
    },
    ["slot"] = {
        ["d"] = 52,
        ["w"] = 104,
        ["top"] = 62,
        ["pitch"] = 76,
        ["right"] = 6,
        ["tuck"] = 8,
        ["plateH"] = 26,
        ["platePad"] = 10,
        ["discClear"] = 0.14
    }
}
v_u_9.G = v507
local v_u_508 = v_u_9.G
v_u_9.HEAD = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy, Enum.FontStyle.Italic)
v_u_9.BODY = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
function v_u_9.reducedMotion() -- name: reducedMotion
    -- upvalues: (copy) v_u_1
    local function v509()
        -- upvalues: (ref) v_u_1
        return v_u_1.ReducedMotionEnabled
    end
    local v510, v511 = pcall(v509)
    if v510 then
        v510 = v511 == true
    end
    return v510
end
local function v_u_516(p512, p513) -- name: cornerOf
    local v514 = p512:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
    local v515
    if p513 then
        v515 = UDim.new(0, p513)
    else
        v515 = UDim.new(0.5, 0)
    end
    v514.CornerRadius = v515
    v514.Parent = p512
end
local v_u_517 = {
    "Text",
    "TextSize",
    "FontFace",
    "TextXAlignment",
    "TextYAlignment",
    "TextWrapped",
    "TextScaled",
    "LineHeight",
    "RichText",
    "TextTruncate"
}
function v_u_9.text(p518, p519, p520, p521) -- name: text
    -- upvalues: (copy) v_u_9, (copy) v_u_508, (copy) v_u_517
    local v_u_522 = p521 or {}
    local v_u_523 = Instance.new("TextLabel")
    v_u_523.Name = "Text"
    v_u_523.BackgroundTransparency = 1
    v_u_523.Size = UDim2.new(1, 0, 0, p520)
    v_u_523.FontFace = v_u_522.font or v_u_9.HEAD
    v_u_523.TextSize = p520
    v_u_523.TextColor3 = v_u_522.colour or Color3.new(1, 1, 1)
    v_u_523.Text = p519
    v_u_523.TextWrapped = false
    v_u_523.TextTransparency = 1
    v_u_523:SetAttribute("Soft", true)
    local v_u_524 = {}
    local function v534(p525, p526, p527, p528, p529, p530) -- name: layer
        -- upvalues: (copy) v_u_522, (copy) v_u_523, (copy) v_u_524
        local v531 = Instance.new("TextLabel")
        v531.Name = p525
        v531.BackgroundTransparency = 1
        v531.Size = UDim2.fromScale(1, 1)
        v531.Position = UDim2.fromOffset(0, p527)
        v531.ZIndex = p526
        v531.TextColor3 = p528
        v531.TextTransparency = p529
        v531:SetAttribute("Clear", p529)
        if v_u_522.stroke and v_u_522.stroke > 0 then
            local v532 = Instance.new("UIStroke")
            v532.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
            v532.LineJoinMode = Enum.LineJoinMode.Round
            v532.Color = p530
            v532.Thickness = v_u_522.stroke
            v532.Transparency = p529
            v532.Parent = v531
        end
        v531.Parent = v_u_523
        local v533 = v_u_524
        table.insert(v533, v531)
        return v531
    end
    local v535 = v_u_522.shadow or v_u_508.shadow
    if v535 > 0 then
        local v536 = v_u_522.shadowClear or v_u_508.shadowClear
        v534("Shadow", 1, v535, Color3.new(0, 0, 0), v536, Color3.new(0, 0, 0))
    end
    local v_u_537 = v534("Face", 2, 0, v_u_523.TextColor3, 0, v_u_522.strokeColour or v_u_508.ink)
    for _, v_u_538 in v_u_517 do
        local function v540() -- name: copy
            -- upvalues: (copy) v_u_524, (copy) v_u_538, (copy) v_u_523
            for _, v539 in v_u_524 do
                v539[v_u_538] = v_u_523[v_u_538]
            end
        end
        for _, v541 in v_u_524 do
            v541[v_u_538] = v_u_523[v_u_538]
        end
        v_u_523:GetPropertyChangedSignal(v_u_538):Connect(v540)
    end
    v_u_523:GetPropertyChangedSignal("TextColor3"):Connect(function()
        -- upvalues: (copy) v_u_537, (copy) v_u_523
        v_u_537.TextColor3 = v_u_523.TextColor3
    end)
    v_u_523.Parent = p518
    return v_u_523
end
function v_u_9.halo(p_u_542, p543, p544, p_u_545) -- name: halo
    -- upvalues: (copy) v_u_508
    local v_u_546 = v_u_508.halo
    if v_u_546.image == "" then
        return nil
    end
    local v_u_547 = Instance.new("ImageLabel")
    v_u_547.Name = "Halo"
    v_u_547.BackgroundTransparency = 1
    v_u_547.Image = v_u_546.image
    v_u_547.ImageColor3 = p543 or Color3.new(0, 0, 0)
    v_u_547.ImageTransparency = p544 or v_u_546.clear
    v_u_547.ScaleType = Enum.ScaleType.Slice
    v_u_547.SliceCenter = v_u_546.slice
    local function v553() -- name: fit
        -- upvalues: (copy) p_u_545, (copy) p_u_542, (copy) v_u_546, (copy) v_u_547
        local v548
        if p_u_545 == "round" then
            local v549 = p_u_542.Size.X.Offset
            local v550 = p_u_542.Size.Y.Offset
            v548 = math.min(v549, v550) / 2
        else
            v548 = p_u_545 or 0
        end
        local v551 = v548 / v_u_546.corner
        local v552 = math.max(1, v551)
        v_u_547.SliceScale = v552
        v_u_547.Size = UDim2.new(1, 2 * v_u_546.margin * v552, 1, 2 * v_u_546.margin * v552)
    end
    v553()
    if p_u_545 == "round" then
        p_u_542:GetPropertyChangedSignal("Size"):Connect(v553)
    end
    v_u_547.Position = UDim2.fromScale(0.5, 0.5)
    v_u_547.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_547.ZIndex = 0
    v_u_547.Active = false
    v_u_547.Parent = p_u_542
    return v_u_547
end
local function v_u_562(p554, p555, p556, p557) -- name: rimOn
    -- upvalues: (copy) v_u_9
    local v558 = v_u_9.box(p554, UDim2.fromScale(1, 1), UDim2.new())
    v558.Name = "Rim"
    local v_u_559 = p554:FindFirstChildOfClass("UICorner")
    if v_u_559 then
        local v_u_560 = v_u_559:Clone()
        v_u_560.Parent = v558
        v_u_559:GetPropertyChangedSignal("CornerRadius"):Connect(function()
            -- upvalues: (copy) v_u_560, (copy) v_u_559
            v_u_560.CornerRadius = v_u_559.CornerRadius
        end)
    end
    local v561 = v_u_9.border(v558, p555, p556, Enum.LineJoinMode.Round)
    v561.Transparency = p557
    return v561
end
local function v_u_568(p563, p564, p565) -- name: fadeDown
    local v566 = Instance.new("UIGradient")
    v566.Rotation = 90
    local v567
    if p564 then
        v567 = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(p565, 1), NumberSequenceKeypoint.new(1, 1) })
    else
        v567 = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(p565, 1), NumberSequenceKeypoint.new(1, 0) })
    end
    v566.Transparency = v567
    v566.Parent = p563
end
function v_u_9.glassSkin(p569, p570, p571) -- name: glassSkin
    -- upvalues: (copy) v_u_516, (copy) v_u_508, (copy) v_u_562, (copy) v_u_568, (copy) v_u_9
    v_u_516(p569, p571)
    if p570 == "volt" then
        p569.BackgroundTransparency = 0
        p569.BackgroundColor3 = Color3.new(1, 1, 1)
        local v572 = Instance.new("UIGradient")
        v572.Rotation = 90
        v572.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v_u_508.volt[1]), ColorSequenceKeypoint.new(0.45, v_u_508.volt[2]), ColorSequenceKeypoint.new(1, v_u_508.volt[3]) })
        v572.Parent = p569
        v_u_568(v_u_562(p569, 2, Color3.new(1, 1, 1), 0.4), true, 0.3)
        v_u_568(v_u_562(p569, 4, Color3.new(0, 0, 0), 0.88), false, 0.7)
    else
        p569.BackgroundColor3 = v_u_508.glass
        local v573
        if p570 == "glass" then
            v573 = v_u_508.glassClear
        elseif p570 == "button" then
            v573 = v_u_508.buttonClear
        else
            v573 = v_u_508.chipClear
        end
        p569.BackgroundTransparency = v573
        local v574 = v_u_9.border(p569, v_u_508.keyline, Color3.new(0, 0, 0), Enum.LineJoinMode.Round)
        v574.BorderStrokePosition = Enum.BorderStrokePosition.Outer
        v574.Transparency = v_u_508.keylineClear
        v_u_562(p569, v_u_508.rim, Color3.new(1, 1, 1), v_u_508.rimClear)
    end
end
function v_u_9.glass(p575, p576, p577, p578, p579, p580, p581) -- name: glass
    -- upvalues: (copy) v_u_9, (copy) v_u_508
    local v582 = v_u_9.box(p575, UDim2.fromOffset(p576, p577), p578, p579)
    v582.Name = "Glass"
    v_u_9.halo(v582, nil, nil, p580 == "chip" and p581 == nil and "round" or (p581 or v_u_508.radius))
    local v583 = v_u_9.box(v582, UDim2.fromScale(1, 1), UDim2.new())
    v583.Name = "Face"
    v583.ZIndex = 1
    local v584 = v_u_9.glassSkin
    local v585 = p580 or "glass"
    if p580 ~= "chip" and not p581 then
        p581 = v_u_508.radius
    end
    v584(v583, v585, p581)
    return {
        ["holder"] = v582,
        ["face"] = v583
    }
end
function v_u_9.chip(p586, p_u_587, p588, p589, p590, p591, p_u_592) -- name: chip
    -- upvalues: (copy) v_u_9
    local v_u_593 = v_u_9.box(p586, UDim2.fromOffset(p_u_587, p_u_587), p588, p589)
    v_u_593.Name = "Chip"
    local v594 = v_u_9.box(v_u_593, UDim2.fromScale(1, 1), UDim2.new())
    v594.Name = "Face"
    v594.ZIndex = 1
    v_u_9.glassSkin(v594, "chip")
    local v_u_595 = v_u_9.text(v594, "", p590, p591)
    v_u_595.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_595.Position = UDim2.fromScale(0.5, 0.5)
    v_u_595.Size = UDim2.new(1, 0, 0, p590 + 2)
    local function v600() -- name: fit
        -- upvalues: (copy) v_u_593, (ref) v_u_9, (copy) v_u_595, (copy) p_u_592, (copy) p_u_587
        local v596 = v_u_593
        local v597 = UDim2.fromOffset
        local v598 = v_u_9.textWidth(v_u_595) + p_u_592 * 2
        local v599 = p_u_587
        v596.Size = v597(math.max(v598, v599), p_u_587)
    end
    v_u_595:GetPropertyChangedSignal("TextBounds"):Connect(v600)
    local v601 = UDim2.fromOffset
    local v602 = v_u_9.textWidth(v_u_595) + p_u_592 * 2
    v_u_593.Size = v601(math.max(v602, p_u_587), p_u_587)
    return {
        ["holder"] = v_u_593,
        ["face"] = v594,
        ["text"] = v_u_595
    }
end
function v_u_9.rimColour(p603, p604, p605) -- name: rimColour
    local v606 = p603:FindFirstChild("Rim")
    if v606 then
        v606 = v606:FindFirstChildOfClass("UIStroke")
    end
    if v606 then
        v606.Color = p604
        v606.Transparency = p605 or 0
    end
end
local v_u_607 = {
    ["rookie"] = "Rookie",
    ["club"] = "Club",
    ["pro"] = "Pro",
    ["star"] = "Star",
    ["legend"] = "Legend"
}
function v_u_9.cased(p608) -- name: cased
    -- upvalues: (copy) v_u_607
    local v611 = string.gsub(string.lower(p608), "%a+", function(p609)
        -- upvalues: (ref) v_u_607
        local v610 = v_u_607[p609]
        if v610 then
            p609 = v610
        elseif p609 == "i" or (p609 == "ii" or (p609 == "iii" or p609 == "iv")) then
            return string.upper(p609)
        end
        return p609
    end)
    return string.gsub(v611, "%a", string.upper, 1)
end
function v_u_9.glassButton(p612, p613, p614, p615, p616, p_u_617, p618, p_u_619) -- name: glassButton
    -- upvalues: (copy) v_u_508, (copy) v_u_11, (copy) v_u_9
    local v_u_620 = nil
    local v_u_621 = nil
    local function v626(p622) -- name: down
        -- upvalues: (copy) p_u_617, (ref) v_u_620, (ref) v_u_508, (ref) v_u_621, (ref) v_u_11, (copy) p_u_619
        if p_u_617 == "volt" then
            local v623 = v_u_620.face
            local v624
            if p622 then
                v624 = v_u_508.voltDown
            else
                v624 = Color3.new(1, 1, 1)
            end
            v623.BackgroundColor3 = v624
            if v_u_621 then
                v_u_621.ImageTransparency = p622 and 0.78 or v_u_508.glow
            end
        else
            local v625 = v_u_620.face:FindFirstChild("Rim")
            if v625 then
                v625 = v625:FindFirstChildOfClass("UIStroke")
            end
            if v625 then
                v625.Transparency = p622 and 0.28 or v_u_508.rimClear
            end
        end
        if p_u_617 ~= "disc" then
            v_u_620.face.Position = UDim2.new(0.5, 0, v_u_11.pressY, p622 and 2 or 0)
        end
        if p_u_619 then
            p_u_619(p622)
        end
    end
    v_u_620 = v_u_9.button(p612, p613, p615, p616, p618, v626, p_u_617 == "disc")
    local v627 = v_u_620.hit
    local v628 = UDim2.fromOffset
    if p_u_617 == "disc" then
        p614 = p613
    end
    v627.Size = v628(p613, p614)
    v_u_620.press = v_u_508.press
    local v629 = p_u_617 == "disc" and "round" or v_u_508.buttonRadius
    if p_u_617 == "volt" then
        v_u_621 = v_u_9.halo(v_u_620.hit, v_u_508.volt[2], v_u_508.glow, v629)
    else
        v_u_621 = v_u_9.halo(v_u_620.hit, nil, nil, v629)
    end
    v_u_620.face.ZIndex = 1
    local v630 = v_u_9.glassSkin
    local v631 = v_u_620.face
    local v632 = p_u_617 == "volt" and "volt" or "button"
    local v633
    if p_u_617 == "disc" then
        v633 = nil
    else
        v633 = v_u_508.buttonRadius
    end
    v630(v631, v632, v633)
    return v_u_620
end
local v_u_634 = {}
function v_u_9.dropIn(p_u_635, p636) -- name: dropIn
    -- upvalues: (copy) v_u_508, (copy) v_u_313, (copy) v_u_634, (copy) v_u_9, (copy) v_u_1
    local v_u_637 = v_u_508.drop
    local v_u_638 = v_u_313[p_u_635] or p_u_635.Position
    v_u_313[p_u_635] = v_u_638
    local v_u_639 = (v_u_634[p_u_635] or 0) + 1
    v_u_634[p_u_635] = v_u_639
    v_u_9.stop(p_u_635)
    p_u_635.Position = v_u_638
    local v_u_640
    if p_u_635:IsA("CanvasGroup") then
        v_u_640 = p_u_635
    else
        v_u_640 = nil
    end
    local function v648() -- name: go
        -- upvalues: (ref) v_u_634, (copy) p_u_635, (copy) v_u_639, (ref) v_u_1, (ref) v_u_9, (copy) v_u_637, (copy) v_u_638, (copy) v_u_640
        if v_u_634[p_u_635] == v_u_639 and p_u_635.Parent then
            p_u_635.Visible = true
            local function v641()
                -- upvalues: (ref) v_u_1
                return v_u_1.ReducedMotionEnabled
            end
            local v642, v643 = pcall(v641)
            if v642 then
                v642 = v643 == true
            end
            if not v642 then
                v_u_9.run(p_u_635, v_u_637.time, function(p644)
                    -- upvalues: (ref) v_u_637, (ref) p_u_635, (ref) v_u_638, (ref) v_u_640
                    local v645
                    if p644 < 0.25 then
                        v645 = v_u_637.from + (v_u_637.over - v_u_637.from) * (p644 / 0.25)
                    elseif p644 < 0.5 then
                        v645 = v_u_637.over + (v_u_637.back - v_u_637.over) * ((p644 - 0.25) / 0.25)
                    else
                        v645 = v_u_637.back * (1 - (p644 - 0.5) / 0.5)
                    end
                    p_u_635.Position = v_u_638 + UDim2.fromOffset(0, v645)
                    if v_u_640 then
                        local v646 = v_u_640
                        local v647 = p644 / 0.25
                        v646.GroupTransparency = 1 - math.min(v647, 1)
                    end
                end)
            end
        else
            return
        end
    end
    if p636 and p636 > 0 then
        p_u_635.Visible = false
        task.delay(p636, v648)
    elseif v_u_634[p_u_635] == v_u_639 then
        if not p_u_635.Parent then
            return
        end
        p_u_635.Visible = true
        local function v649()
            -- upvalues: (ref) v_u_1
            return v_u_1.ReducedMotionEnabled
        end
        local v650, v651 = pcall(v649)
        if v650 then
            v650 = v651 == true
        end
        if v650 then
            return
        end
        v_u_9.run(p_u_635, v_u_637.time, function(p652)
            -- upvalues: (copy) v_u_637, (copy) p_u_635, (copy) v_u_638, (copy) v_u_640
            local v653
            if p652 < 0.25 then
                v653 = v_u_637.from + (v_u_637.over - v_u_637.from) * (p652 / 0.25)
            elseif p652 < 0.5 then
                v653 = v_u_637.over + (v_u_637.back - v_u_637.over) * ((p652 - 0.25) / 0.25)
            else
                v653 = v_u_637.back * (1 - (p652 - 0.5) / 0.5)
            end
            p_u_635.Position = v_u_638 + UDim2.fromOffset(0, v653)
            if v_u_640 then
                local v654 = v_u_640
                local v655 = p652 / 0.25
                v654.GroupTransparency = 1 - math.min(v655, 1)
            end
        end)
    end
end
function v_u_9.settle(p656) -- name: settle
    -- upvalues: (copy) v_u_634, (copy) v_u_9, (copy) v_u_313
    v_u_634[p656] = (v_u_634[p656] or 0) + 1
    v_u_9.stop(p656)
    local v657 = v_u_313[p656]
    if v657 then
        p656.Position = v657
    end
    p656.Visible = true
    if p656:IsA("CanvasGroup") then
        p656.GroupTransparency = 0
    end
end
function v_u_9.slam(p658, p659, p_u_660, p_u_661) -- name: slam
    -- upvalues: (copy) v_u_508, (copy) v_u_9, (copy) v_u_1
    local v_u_662 = v_u_508.slam
    local v_u_663 = v_u_9.box(p658, UDim2.fromOffset(0, p_u_660), UDim2.new(), Vector2.new(0.5, 0.5))
    v_u_663.Name = "Slam"
    local v_u_664 = {}
    local function v_u_668() -- name: layout
        -- upvalues: (copy) v_u_664, (ref) v_u_9, (copy) p_u_660, (copy) v_u_663
        local v665 = 0
        for _, v666 in v_u_664 do
            if v666.w == nil or v666.scale.Scale == 1 then
                v666.w = v_u_9.textWidth(v666.label)
            end
            local v667 = v666.w
            v666.label.Size = UDim2.fromOffset(v667, p_u_660)
            v666.label.Position = UDim2.fromOffset(v665 + v667 / 2, p_u_660 / 2)
            v665 = v665 + v667
        end
        v_u_663.Size = UDim2.fromOffset(v665, p_u_660)
    end
    local function v676(p669) -- name: set
        -- upvalues: (copy) v_u_664, (ref) v_u_9, (copy) v_u_663, (copy) p_u_660, (copy) p_u_661, (copy) v_u_662, (ref) v_u_508, (copy) v_u_668
        for _, v670 in v_u_664 do
            v670.label:Destroy()
        end
        local v671 = v_u_664
        table.clear(v671)
        for _, v672 in utf8.codes(p669) do
            local v673 = v_u_9.text(v_u_663, utf8.char(v672), p_u_660, {
                ["colour"] = p_u_661 or v_u_9.C.volt,
                ["stroke"] = v_u_662.stroke,
                ["strokeColour"] = v_u_508.ink,
                ["shadow"] = v_u_662.drop,
                ["shadowClear"] = v_u_662.dropClear
            })
            v673.AnchorPoint = Vector2.new(0.5, 0.5)
            v673.Size = UDim2.fromOffset(p_u_660, p_u_660)
            local v674 = Instance.new("UIScale")
            v674.Parent = v673
            v673:GetPropertyChangedSignal("TextBounds"):Connect(v_u_668)
            local v675 = v_u_664
            table.insert(v675, {
                ["label"] = nil,
                ["scale"] = nil,
                ["w"] = nil,
                ["label"] = v673,
                ["scale"] = v674
            })
        end
        v_u_668()
    end
    v676(p659)
    local v_u_677 = 0
    return {
        ["frame"] = v_u_663,
        ["play"] = function(p678) -- name: play
            -- upvalues: (ref) v_u_677, (copy) v_u_664, (ref) v_u_9, (ref) v_u_1, (copy) v_u_662
            v_u_677 = v_u_677 + 1
            local v_u_679 = v_u_677
            for v680, v_u_681 in v_u_664 do
                v_u_9.stop(v_u_681.scale)
                local function v682()
                    -- upvalues: (ref) v_u_1
                    return v_u_1.ReducedMotionEnabled
                end
                local v683, v684 = pcall(v682)
                if v683 then
                    v683 = v684 == true
                end
                if v683 then
                    v_u_681.scale.Scale = 1
                    v_u_9.fade(v_u_681.label, 0)
                else
                    v_u_681.scale.Scale = v_u_662.from
                    v_u_9.fade(v_u_681.label, 1)
                    task.delay((p678 or 0) + (v680 - 1) * v_u_662.step, function()
                        -- upvalues: (ref) v_u_677, (copy) v_u_679, (copy) v_u_681, (ref) v_u_9, (ref) v_u_662
                        if v_u_677 == v_u_679 and v_u_681.label.Parent then
                            v_u_9.run(v_u_681.scale, v_u_662.time, function(p685)
                                -- upvalues: (ref) v_u_681, (ref) v_u_662, (ref) v_u_9
                                if p685 < 0.25 then
                                    local v686 = p685 / 0.25
                                    v_u_681.scale.Scale = v_u_662.from + (v_u_662.peak - v_u_662.from) * v686
                                    v_u_9.fade(v_u_681.label, 1 - v686)
                                else
                                    local v687 = v_u_681.scale
                                    local v688 = v_u_662.peak
                                    local v689 = 1 - v_u_662.peak
                                    local v690 = (p685 - 0.25) / 0.75
                                    v687.Scale = v688 + v689 * (1 - (1 - v690) * (1 - v690))
                                    v_u_9.fade(v_u_681.label, 0)
                                end
                            end)
                        end
                    end)
                end
            end
        end,
        ["set"] = v676
    }
end
function v_u_9.hubSlot(p691) -- name: hubSlot
    -- upvalues: (copy) v_u_508
    local v692 = v_u_508.slot
    return UDim2.new(1, -v692.right, 0, v692.top + (p691 - 1) * v692.pitch)
end
function v_u_9.hubDiscH() -- name: hubDiscH
    -- upvalues: (copy) v_u_508
    local v693 = v_u_508.slot
    return v693.d - v693.tuck + v693.plateH
end
function v_u_9.hubDiscAt(p694, p695, p696, p697, p698) -- name: hubDiscAt
    -- upvalues: (copy) v_u_508, (copy) v_u_9, (copy) v_u_516, (copy) v_u_562
    local v_u_699 = v_u_508.slot
    local v700 = v_u_9.button(p694, v_u_699.w, p695, p696)
    v700.hit.Size = UDim2.fromOffset(v_u_699.w, v_u_9.hubDiscH())
    v700.press = v_u_508.press
    local v701 = v_u_9.box(v700.face, UDim2.fromOffset(v_u_699.d, v_u_699.d), UDim2.fromScale(0.5, 0), Vector2.new(0.5, 0))
    v701.Name = "Seat"
    v_u_9.halo(v701, nil, nil, "round")
    local v702 = v_u_9.box(v701, UDim2.fromScale(1, 1), UDim2.new())
    v702.Name = "Disc"
    v702.ZIndex = 1
    v_u_9.glassSkin(v702, "button")
    v702.BackgroundTransparency = v_u_699.discClear
    local v_u_703 = v_u_9.box(v700.face, UDim2.fromOffset(v_u_699.w, v_u_699.plateH), UDim2.new(0.5, 0, 0, v_u_699.d - v_u_699.tuck), Vector2.new(0.5, 0), v_u_508.glass)
    v_u_703.Name = "Plate"
    v_u_703.ZIndex = 3
    v_u_516(v_u_703)
    local v704 = v_u_9.border(v_u_703, v_u_508.keyline, Color3.new(0, 0, 0), Enum.LineJoinMode.Round)
    v704.BorderStrokePosition = Enum.BorderStrokePosition.Outer
    v704.Transparency = v_u_508.keylineClear
    v_u_562(v_u_703, 1.5, Color3.new(1, 1, 1), 0.84)
    local v_u_705 = v_u_9.text(v_u_703, p697, v_u_9.MIN_TEXT, {
        ["font"] = nil,
        ["shadow"] = 0,
        ["font"] = v_u_9.BODY
    })
    v_u_705.Size = UDim2.fromScale(1, 1)
    v_u_705.ZIndex = 4
    for _, v706 in v_u_705:GetChildren() do
        if not v706:IsA("TextLabel") then
            continue
        end
        v706.ZIndex = 4
    end
    local function v711() -- name: fit
        -- upvalues: (copy) v_u_703, (ref) v_u_9, (copy) v_u_705, (copy) v_u_699
        local v707 = v_u_703
        local v708 = UDim2.fromOffset
        local v709 = v_u_9.textWidth(v_u_705) + 2 * v_u_699.platePad
        local v710 = v_u_699.w
        v707.Size = v708(math.min(v709, v710), v_u_699.plateH)
    end
    v_u_705:GetPropertyChangedSignal("TextBounds"):Connect(v711)
    local v712 = UDim2.fromOffset
    local v713 = v_u_9.textWidth(v_u_705) + 2 * v_u_699.platePad
    local v714 = v_u_699.w
    v_u_703.Size = v712(math.min(v713, v714), v_u_699.plateH)
    v700.tap.Activated:Connect(p698)
    return {
        ["button"] = v700,
        ["disc"] = v702,
        ["word"] = v_u_705
    }
end
function v_u_9.hubIcon(p715, p716, p717) -- name: hubIcon
    -- upvalues: (copy) v_u_508
    local v718 = Instance.new("ImageLabel")
    v718.Name = "Icon"
    v718.BackgroundTransparency = 1
    v718.Image = v_u_508.icons[p716]
    v718.ScaleType = Enum.ScaleType.Fit
    v718.Size = UDim2.fromOffset(p717, p717)
    v718.AnchorPoint = Vector2.new(0.5, 0.5)
    v718.Position = UDim2.fromScale(0.5, 0.5)
    v718.ZIndex = 2
    v718.Parent = p715
    return v718
end
function v_u_9.hubDisc(p719, p720, p721, p722) -- name: hubDisc
    -- upvalues: (copy) v_u_9
    return v_u_9.hubDiscAt(p719, v_u_9.hubSlot(p720), Vector2.new(1, 0), p721, p722)
end
function v_u_9.hubLit(p723, p724) -- name: hubLit
    -- upvalues: (copy) v_u_9, (copy) v_u_508
    local v725
    if p724 then
        v725 = v_u_9.C.volt
    else
        v725 = v_u_508.glass
    end
    p723.BackgroundColor3 = v725
    p723.BackgroundTransparency = p724 and 0 or v_u_508.slot.discClear
    for _, v726 in p723:GetChildren() do
        if not (v726:IsA("TextLabel") and v726:GetAttribute("Soft")) then
            continue
        end
        local v727
        if p724 then
            v727 = v_u_508.ink
        else
            v727 = Color3.new(1, 1, 1)
        end
        v726.TextColor3 = v727
    end
end
return v_u_9
