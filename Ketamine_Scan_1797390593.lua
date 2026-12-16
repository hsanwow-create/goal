local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_3 = require(v2.Config)
local v_u_4 = require(v2.Progress)
local v_u_5 = require(v2.Titles)
local v_u_6 = require(script.Parent.State)
local v_u_7 = require(script.Parent.Sfx)
local v_u_8 = require(script.Parent.UIKit)
local v_u_9 = require(script.Parent.SocialAsks)
local v_u_10 = require(script.Parent.RoadScreen)
local v_u_11 = require(script.Parent.StreakCard)
local v_u_12 = require(script.Parent.FriendInvite)
local v_u_13 = require(script.Parent.Admin)
local v_u_14 = require(script.Parent.ShopAsk)
local v_u_15 = v_u_8.C
local v_u_16 = { "Saves", "Goals", "Wins" }
local v_u_17 = {
    ["STRIP_BOTTOM"] = 66
}
local v_u_18 = v1.LocalPlayer
function v_u_17.totals() -- name: totals
    -- upvalues: (copy) v_u_18, (copy) v_u_4
    local v19 = v_u_18:GetAttribute("LevelXp")
    local v20 = type(v19) ~= "number" and 0 or v19
    local v21 = v_u_18:GetAttribute("Level")
    for v22 = 1, (type(v21) ~= "number" and 0 or v21) - 1 do
        v20 = v20 + v_u_4.xpToNext(v22)
    end
    local v23 = v_u_18:GetAttribute("Coins")
    if type(v23) == "number" then
        return v20, v23
    else
        return v20, 0
    end
end
function v_u_17.loaded() -- name: loaded
    -- upvalues: (copy) v_u_18
    return v_u_18:GetAttribute("ProgressLoaded") == true
end
function v_u_17.commas(p24) -- name: commas
    local v25 = math.round(p24)
    local v26 = math.max(v25, 0)
    return tostring(v26):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end
function v_u_17.badge(p27, p28) -- name: badge
    -- upvalues: (copy) v_u_8, (copy) v_u_15
    local v29 = v_u_8.icon(p27, "badge", p28)
    local v30 = v_u_8.label
    local v31 = p28 * 0.42
    local v32 = v30(v29, "", math.round(v31), 2.5, v_u_15.frame)
    v32.Size = UDim2.fromScale(1, 1)
    v32.Position = UDim2.fromScale(0, 0.06)
    v32.ZIndex = 2
    return v29, v32
end
function v_u_17.bar(p33, p_u_34, p_u_35, p36) -- name: bar
    -- upvalues: (copy) v_u_8, (copy) v_u_15
    local v37 = v_u_8.box(p33, UDim2.fromOffset(p_u_34, p_u_35), UDim2.new(), nil, v_u_15.well)
    local v38 = Instance.new("UICorner")
    v38.CornerRadius = UDim.new(0, p_u_35 / 2)
    v38.Parent = v37
    local v_u_39 = v_u_8.box(v37, UDim2.fromOffset(0, p_u_35), UDim2.new(), nil, p36)
    local v40 = Instance.new("UICorner")
    v40.CornerRadius = UDim.new(0, p_u_35 / 2)
    v40.Parent = v_u_39
    return v37, function(p41)
        -- upvalues: (copy) v_u_39, (copy) p_u_34, (copy) p_u_35
        local v42 = math.clamp(p41, 0, 1)
        local v43 = v_u_39
        local v44 = UDim2.fromOffset
        local v45
        if v42 > 0 then
            local v46 = p_u_34 * v42
            local v47 = p_u_35
            v45 = math.max(v46, v47)
        else
            v45 = 0
        end
        v43.Size = v44(v45, p_u_35)
    end
end
function v_u_17.cup(p48, p49, p50) -- name: cup
    -- upvalues: (copy) v_u_8
    local v51 = v_u_8.box(p48, UDim2.fromOffset(p49, p49), UDim2.new(), nil)
    local v52 = v_u_8.box(v51, UDim2.fromOffset(p49 * 0.92, p49 * 0.4), UDim2.fromOffset(p49 * 0.04, p49 * 0.08), nil, nil, true)
    local v53 = v_u_8.border
    local v54 = p49 * 0.1
    local v55 = math.round(v54)
    v53(v52, math.max(2, v55), p50)
    local v56 = v_u_8.box(v51, UDim2.fromOffset(p49 * 0.62, p49 * 0.56), UDim2.fromOffset(p49 * 0.19, 0), nil, p50)
    local v57 = Instance.new("UICorner")
    v57.CornerRadius = UDim.new(0.35, 0)
    v57.Parent = v56
    v_u_8.box(v51, UDim2.fromOffset(p49 * 0.16, p49 * 0.22), UDim2.fromOffset(p49 * 0.42, p49 * 0.52), nil, p50)
    local v58 = v_u_8.box(v51, UDim2.fromOffset(p49 * 0.58, p49 * 0.18), UDim2.fromOffset(p49 * 0.21, p49 * 0.74), nil, p50)
    local v59 = Instance.new("UICorner")
    v59.CornerRadius = UDim.new(0.3, 0)
    v59.Parent = v58
    return v51
end
local function v_u_124(p_u_60) -- name: buildStrip
    -- upvalues: (copy) v_u_8, (copy) v_u_15, (copy) v_u_17, (copy) v_u_7, (copy) v_u_10, (copy) v_u_14, (copy) v_u_12, (copy) v_u_4, (copy) v_u_18, (copy) v_u_3
    local v61 = v_u_8.G
    local v62 = v_u_8.box(p_u_60, UDim2.fromScale(1, 1), UDim2.new())
    local v63 = v_u_8.glass(v62, 200, 44, UDim2.fromOffset(0, 8), Vector2.new(0.5, 0))
    local v_u_64 = v63.holder
    local v65 = v63.face
    local v_u_66 = Instance.new("UIScale")
    v_u_66.Parent = v_u_64
    local function v71(p67, p68, p69) -- name: number
        -- upvalues: (ref) v_u_8
        local v70 = v_u_8.text(p67, "", 21, {
            ["font"] = v_u_8.BODY,
            ["colour"] = p69
        })
        v70.TextXAlignment = Enum.TextXAlignment.Left
        v70.Size = UDim2.fromOffset(100, 21)
        v70.Position = UDim2.fromOffset(p68, 11.5)
        return v70
    end
    local v72 = v_u_8.box(v65, UDim2.fromOffset(100, 44), UDim2.fromOffset(10, 0))
    v72.ZIndex = 2
    local v_u_73 = Instance.new("UIScale")
    v_u_73.Parent = v72
    v72.Size = UDim2.fromOffset(36, 44)
    local v_u_74 = v_u_8.dial(v72, 36, 4, v_u_15.lvl, 0)
    v_u_74.f.Position = UDim2.fromOffset(0, 4)
    local v75, v_u_76 = v_u_17.badge(v_u_74.inner, 26)
    v75.AnchorPoint = Vector2.new(0.5, 0.5)
    v75.Position = UDim2.fromScale(0.5, 0.5)
    v75.ZIndex = 4
    v_u_76.ZIndex = 5
    local v77 = v_u_8.box(v65, UDim2.fromOffset(2, 22), UDim2.fromOffset(56, 11), nil, Color3.new(1, 1, 1))
    v77.BackgroundTransparency = 0.82
    v77.ZIndex = 2
    local v_u_78 = v_u_8.box(v65, UDim2.fromOffset(100, 44), UDim2.fromOffset(68, 0))
    v_u_78.ZIndex = 2
    local v_u_79 = Instance.new("UIScale")
    v_u_79.Parent = v_u_78
    v_u_8.icon(v_u_78, "cup", 28).Position = UDim2.fromOffset(0, 8)
    local v_u_80 = v71(v_u_78, 32, v_u_15.cup)
    local v_u_81 = v_u_8.box(v65, UDim2.fromOffset(2, 22), UDim2.fromOffset(0, 11), nil, Color3.new(1, 1, 1))
    v_u_81.BackgroundTransparency = 0.82
    v_u_81.ZIndex = 2
    local v_u_82 = v_u_8.box(v65, UDim2.fromOffset(100, 44), UDim2.fromOffset(0, 0))
    v_u_82.ZIndex = 2
    local v83 = Instance.new("UIScale")
    v83.Parent = v_u_82
    local v_u_84 = v83
    v_u_8.icon(v_u_82, "coin", 28).Position = UDim2.fromOffset(0, 8)
    local v_u_85 = v71(v_u_82, 32, v_u_15.coin)
    local v86 = Instance.new("TextButton")
    v86.BackgroundTransparency = 1
    v86.Text = ""
    v86.AutoButtonColor = false
    v86.Size = UDim2.fromScale(1, 1)
    v86.ZIndex = 5
    v86.Parent = v_u_64
    v86.Activated:Connect(function()
        -- upvalues: (ref) v_u_7, (ref) v_u_8, (copy) v_u_66, (ref) v_u_10
        v_u_7.play("tap")
        v_u_8.bump(v_u_66, 0.94, 0.16)
        v_u_10.open("trophies")
    end)
    local v87 = v_u_8.glassButton(v_u_64, 32, 32, UDim2.new(1, -6, 0.5, 0), Vector2.new(1, 0.5), "volt", function()
        -- upvalues: (ref) v_u_7, (ref) v_u_14
        v_u_7.play("tap")
        v_u_14.openCoins()
    end)
    v87.hit.ZIndex = 6
    v_u_8.text(v87.face, "+", 26, {
        ["colour"] = nil,
        ["shadow"] = 0,
        ["font"] = nil,
        ["colour"] = v61.ink,
        ["font"] = v_u_8.BODY
    }).Size = UDim2.fromScale(1, 1)
    local v_u_88 = 0
    local v_u_89 = v_u_8.text(v_u_82, "", 24, {
        ["font"] = v_u_8.BODY,
        ["colour"] = v_u_15.coin
    })
    v_u_89.TextXAlignment = Enum.TextXAlignment.Left
    v_u_89.Size = UDim2.fromOffset(110, 24)
    v_u_89.Position = UDim2.fromOffset(32, 48)
    v_u_89.Visible = false
    local v_u_90 = v_u_12.seats(v62)
    local function v_u_103() -- name: place
        -- upvalues: (ref) v_u_8, (copy) v_u_80, (copy) v_u_85, (copy) v_u_78, (copy) v_u_81, (copy) v_u_82, (copy) v_u_64, (copy) p_u_60, (copy) v_u_90
        local v91 = v_u_8.textWidth(v_u_80)
        local v92 = v_u_8.textWidth(v_u_85)
        local v93 = 32 + v91
        v_u_78.Size = UDim2.fromOffset(v93, 44)
        v_u_81.Position = UDim2.fromOffset(68 + v93 + 10, 11)
        local v94 = 68 + v93 + 10 + 2 + 10
        v_u_82.Position = UDim2.fromOffset(v94, 0)
        v_u_82.Size = UDim2.fromOffset(32 + v92, 44)
        local v95 = v94 + 32 + v92 + 8 + 32 + 6
        v_u_64.Size = UDim2.fromOffset(v95, 44)
        local v96 = p_u_60.AbsoluteSize.X
        local v97 = p_u_60.Size.X.Offset
        local v98 = v96 / math.max(v97, 1)
        if v98 > 0 then
            local v99 = v_u_8.topbar(p_u_60, v98)
            local v100 = p_u_60.Size.X.Offset / 2
            local v101 = v99 + 8 + v95 / 2
            local v102 = math.max(v100, v101)
            v_u_64.Position = UDim2.fromOffset(v102, 8)
            v_u_90(v102, 52)
        end
    end
    v_u_80:GetPropertyChangedSignal("TextBounds"):Connect(v_u_103)
    v_u_85:GetPropertyChangedSignal("TextBounds"):Connect(v_u_103)
    p_u_60:GetPropertyChangedSignal("AbsoluteSize"):Connect(v_u_103)
    local v_u_104 = -1
    local v_u_105 = -1
    local v_u_106 = -1
    local function v_u_114() -- name: refresh
        -- upvalues: (ref) v_u_17, (ref) v_u_4, (copy) v_u_76, (copy) v_u_74, (ref) v_u_18, (copy) v_u_80, (copy) v_u_85, (ref) v_u_88, (ref) v_u_104, (ref) v_u_106, (ref) v_u_8, (copy) v_u_73, (copy) v_u_79, (ref) v_u_105, (copy) v_u_84, (copy) v_u_103
        local v107, v108 = v_u_17.totals()
        local v109, v110, v111 = v_u_4.levelOf((math.max(v107, 0)))
        v_u_76.Text = tostring(v109)
        v_u_74.setFrac(v110 / math.max(v111, 1))
        local v112 = v_u_18:GetAttribute("Trophies")
        local v113 = type(v112) ~= "number" and 0 or v112
        v_u_80.Text = tostring(v113)
        v_u_85.Text = v_u_17.commas(v108 - v_u_88)
        if v_u_104 >= 0 then
            if v_u_106 >= 0 and v_u_106 < v109 then
                v_u_8.bump(v_u_73, 1.25, 0.32)
            end
            if v113 ~= v_u_104 then
                v_u_8.bump(v_u_79)
            end
            if v_u_105 < v108 and v_u_88 == 0 then
                v_u_8.bump(v_u_84)
            end
        end
        v_u_106 = v109
        v_u_104 = v113
        v_u_105 = v108
        v_u_103()
    end
    v_u_103()
    local v_u_115 = 0
    return v62, v_u_114, v_u_103, function(p_u_116) -- name: countUp
        -- upvalues: (ref) v_u_3, (ref) v_u_115, (ref) v_u_88, (copy) v_u_89, (ref) v_u_8, (copy) v_u_114, (ref) v_u_7, (copy) v_u_85, (ref) v_u_17, (copy) v_u_84
        local v_u_117 = v_u_3.Update.Thanks
        v_u_115 = v_u_115 + 1
        local v_u_118 = v_u_115
        v_u_88 = p_u_116
        v_u_89.Text = ("+%*"):format(p_u_116)
        v_u_89.Visible = true
        v_u_8.fade(v_u_89, 0)
        v_u_114()
        v_u_7.play("joyCoins")
        task.spawn(function()
            -- upvalues: (copy) v_u_117, (ref) v_u_88, (copy) p_u_116, (ref) v_u_85, (ref) v_u_17, (ref) v_u_115, (copy) v_u_118, (ref) v_u_114, (ref) v_u_8, (ref) v_u_84, (ref) v_u_89
            local v119 = os.clock()
            local v120 = (os.clock() - v119) / v_u_117.CountUp
            local v121 = math.clamp(v120, 0, 1)
            local v122 = p_u_116 * (1 - v121) ^ 2 + 0.5
            v_u_88 = math.floor(v122)
            v_u_85.Text = v_u_17.commas(select(2, v_u_17.totals()) - v_u_88)
            if v121 >= 1 then
                v_u_88 = 0
                v_u_114()
                v_u_8.bump(v_u_84, 1.3, 0.3)
                task.wait(1.2)
                local v123 = os.clock()
                while os.clock() - v123 < 0.4 and v_u_115 == v_u_118 do
                    v_u_8.fade(v_u_89, (os.clock() - v123) / 0.4)
                    task.wait()
                end
                if v_u_115 == v_u_118 then
                    v_u_89.Visible = false
                end
            else
                task.wait()
                if v_u_115 == v_u_118 then
                    continue
                end
            end
        end)
    end
end
local function v_u_136(p125, p126) -- name: streakButton
    -- upvalues: (copy) v_u_3, (copy) v_u_8, (copy) v_u_7, (copy) v_u_11, (copy) v_u_15, (copy) v_u_10
    if not v_u_3.Streak.On then
        return nil
    end
    local v_u_127 = v_u_8.button(p125, 52, p126, Vector2.new(1, 0), function()
        -- upvalues: (ref) v_u_7, (ref) v_u_11
        v_u_7.play("tap")
        v_u_11.open()
    end)
    v_u_127.hit.ZIndex = 20
    local v128 = v_u_8.disc(v_u_127.face, 44, v_u_15.cream, 4, v_u_15.ink)
    local v_u_129 = v_u_11.flame(v128, 30)
    v_u_129.frame.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_129.frame.Position = UDim2.fromScale(0.5, 0.5)
    v_u_129.set(v_u_11.shown())
    local v_u_130 = Instance.new("UIScale")
    v_u_130.Parent = v_u_129.frame
    local v_u_131 = nil
    v_u_131 = game:GetService("RunService").Heartbeat:Connect(function()
        -- upvalues: (copy) v_u_127, (ref) v_u_131, (ref) v_u_10, (copy) v_u_129, (ref) v_u_11, (copy) v_u_130
        if v_u_127.hit.Parent then
            if v_u_10.isOpen() then
                v_u_129.set(v_u_11.shown())
                local v132 = v_u_130
                local v133
                if v_u_11.ready() then
                    local v134 = os.clock() * 5
                    local v135 = math.sin(v134)
                    v133 = math.abs(v135) * 0.07 + 1
                else
                    v133 = 1
                end
                v132.Scale = v133
            end
        else
            v_u_131:Disconnect()
            return
        end
    end)
    return v_u_127.hit
end
function v_u_17.start() -- name: start
    -- upvalues: (copy) v_u_8, (copy) v_u_18, (copy) v_u_10, (copy) v_u_136, (copy) v_u_124, (copy) v_u_17, (copy) v_u_6, (copy) v_u_9, (copy) v_u_3, (copy) v_u_5, (copy) v_u_15, (copy) v_u_16, (copy) v_u_4, (copy) v_u_13
    local _, v137 = v_u_8.screen("ProgressHud", 2, "safe", v_u_18:WaitForChild("PlayerGui"))
    v_u_10.streakButton = v_u_136
    local v_u_138, v_u_139, v_u_140, v_u_141 = v_u_124(v137)
    v_u_138.Visible = false
    local v_u_142 = false
    local v143 = v_u_8.G
    local v_u_144 = v_u_17.STRIP_BOTTOM + 8
    local v_u_145 = Instance.new("CanvasGroup")
    v_u_145.BackgroundTransparency = 1
    v_u_145.AnchorPoint = Vector2.new(0.5, 0)
    v_u_145.Size = UDim2.fromOffset(412, 223)
    v_u_145.Visible = false
    v_u_145.Parent = v137
    local v_u_146 = Instance.new("UIScale")
    v_u_146.Parent = v_u_145
    local v_u_147 = v_u_8.glass(v_u_145, 340, 129, UDim2.new(0.5, 0, 0, 58), Vector2.new(0.5, 0), "glass")
    v_u_147.face.BackgroundTransparency = v_u_8.SPOT.clear
    local v_u_148 = v_u_8.medal(v_u_145, 54, 1)
    v_u_148.Position = UDim2.new(0.5, 0, 0, 64)
    v_u_148.ZIndex = 3
    local v149 = {
        ["colour"] = v143.volt[2]
    }
    local v150 = v_u_8.text(v_u_147.face, "New title!", 20, v149)
    v150.Position = UDim2.fromOffset(0, 34)
    v150.ZIndex = 2
    local v_u_151 = v_u_8.text(v_u_147.face, "", 30, nil)
    v_u_151.Position = UDim2.fromOffset(0, 60)
    v_u_151.ZIndex = 2
    local v152 = v_u_8.MIN_TEXT
    local v153 = {
        ["font"] = v_u_8.BODY,
        ["colour"] = v143.sub
    }
    local v_u_154 = v_u_8.text(v_u_147.face, "Wear it in the locker", v152, v153)
    v_u_154.Position = UDim2.fromOffset(0, 96)
    v_u_154.ZIndex = 2
    local v_u_155 = {}
    local v_u_156 = false
    function v_u_9.blockers.toast()
        -- upvalues: (ref) v_u_156
        return v_u_156
    end
    local function v158() -- name: refreshStripShown
        -- upvalues: (ref) v_u_17, (ref) v_u_6, (ref) v_u_142, (ref) v_u_8, (copy) v_u_138
        local v157 = v_u_17.loaded()
        if v157 then
            if v_u_6.myKey == nil then
                v157 = not v_u_6.menuOpen
            else
                v157 = false
            end
        end
        if v157 ~= v_u_142 then
            v_u_142 = v157
            v_u_8.slide(v_u_138, "top", v157, v157)
        end
    end
    local v_u_159 = {}
    local v_u_160 = true
    local function v167() -- name: refresh
        -- upvalues: (ref) v_u_17, (copy) v_u_139, (ref) v_u_16, (ref) v_u_4, (ref) v_u_18, (ref) v_u_160, (copy) v_u_159, (copy) v_u_155, (ref) v_u_156, (ref) v_u_6, (ref) v_u_3, (ref) v_u_5, (copy) v_u_151, (ref) v_u_15, (ref) v_u_8, (copy) v_u_148, (copy) v_u_145, (copy) v_u_154, (copy) v_u_147, (copy) v_u_144, (copy) v_u_146, (ref) v_u_142, (copy) v_u_138
        if v_u_17.loaded() then
            v_u_139()
            for _, v161 in v_u_16 do
                local v162 = v_u_4.tierOf
                local v163 = v_u_18:GetAttribute(v161)
                local v164 = v162(v161, type(v163) ~= "number" and 0 or v163)
                if not v_u_160 and (v_u_159[v161] or 0) < v164 then
                    local v165 = v_u_155
                    table.insert(v165, {
                        ["badge"] = v161,
                        ["tier"] = v164
                    })
                    if not v_u_156 then
                        v_u_156 = true
                        task.spawn(function()
                            -- upvalues: (ref) v_u_155, (ref) v_u_6, (ref) v_u_3, (ref) v_u_5, (ref) v_u_151, (ref) v_u_15, (ref) v_u_8, (ref) v_u_148, (ref) v_u_145, (ref) v_u_154, (ref) v_u_147, (ref) v_u_144, (ref) v_u_146, (ref) v_u_156
                            -- failed to decompile function 24: called `Option::unwrap()` on a `None` value
                        end)
                    end
                end
                v_u_159[v161] = v164
            end
            v_u_160 = false
            local v166 = v_u_17.loaded()
            if v166 then
                if v_u_6.myKey == nil then
                    v166 = not v_u_6.menuOpen
                else
                    v166 = false
                end
            end
            if v166 ~= v_u_142 then
                v_u_142 = v166
                v_u_8.slide(v_u_138, "top", v166, v166)
            end
        end
    end
    for _, v168 in {
        "ProgressLoaded",
        "Level",
        "LevelXp",
        "Coins",
        "Saves",
        "Goals",
        "Wins",
        "Trophies",
        "BestTrophies",
        "StreakCount",
        "StreakLast",
        "StreakSave"
    } do
        v_u_18:GetAttributeChangedSignal(v168):Connect(v167)
    end
    v_u_6.on("snapshot", v158)
    task.spawn(function()
        -- upvalues: (ref) v_u_17, (ref) v_u_6, (ref) v_u_142, (ref) v_u_8, (copy) v_u_138, (copy) v_u_140
        while true do
            task.wait(0.2)
            local v169 = v_u_17.loaded()
            if v169 then
                if v_u_6.myKey == nil then
                    v169 = not v_u_6.menuOpen
                else
                    v169 = false
                end
            end
            if v169 ~= v_u_142 then
                v_u_142 = v169
                v_u_8.slide(v_u_138, "top", v169, v169)
            end
            if not v_u_142 then
                continue
            end
            v_u_140()
        end
    end)
    v167()
    local v170 = v_u_17.loaded()
    if v170 then
        if v_u_6.myKey == nil then
            v170 = not v_u_6.menuOpen
        else
            v170 = false
        end
    end
    if v170 ~= v_u_142 then
        v_u_142 = v170
        v_u_8.slide(v_u_138, "top", v170, v170)
    end
    task.spawn(function()
        -- upvalues: (ref) v_u_3, (ref) v_u_18, (ref) v_u_142, (copy) v_u_141
        local v171 = v_u_3.Update.Thanks
        while true do
            local v172 = v_u_18:GetAttribute("UpdateLanded")
            if type(v172) == "number" and v172 > 0 then
                break
            end
            v_u_18:GetAttributeChangedSignal("UpdateLanded"):Wait()
        end
        local v173 = os.clock()
        while true do
            local v174 = v_u_142
            if v174 then
                v174 = v_u_18.PlayerGui:FindFirstChild("LoadingScreen") == nil
            end
            if v174 and os.clock() - v173 >= v171.LandDelay then
                v_u_141(v172)
                return
            end
            local v175 = v_u_142
            if v175 then
                v175 = v_u_18.PlayerGui:FindFirstChild("LoadingScreen") == nil
            end
            if not v175 then
                v173 = os.clock()
            end
            task.wait(0.2)
        end
    end)
    v_u_13.add("PREVIEWS", "UPDATE THANKS", function()
        -- upvalues: (copy) v_u_141, (ref) v_u_3
        v_u_141(v_u_3.Update.Thanks.Coins)
        return "the Hub pill\'s count-up, no coins"
    end)
end
return v_u_17
