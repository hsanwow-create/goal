local v_u_1 = game:GetService("ContentProvider")
local v_u_2 = game:GetService("Players")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("RunService")
local v_u_5 = game:GetService("TweenService")
local v_u_6 = game:GetService("UserInputService")
local v7 = v3:WaitForChild("Shared")
local v_u_8 = require(v7.Config)
local v9 = require(v7.Heat)
local v_u_10 = require(v7.Powers)
local v_u_11 = require(v7.PowerList)
local v_u_12 = require(script.Parent.State)
local v_u_13 = require(script.Parent.UIKit)
local v_u_14 = require(script.Parent.Sfx)
local v_u_15 = require(script.Parent.Pad)
local v_u_16 = require(script.Parent.Admin)
local v_u_17 = require(script.Parent.RealFx)
local v_u_18 = require(script.Parent.PowerTakes)
local v19 = {}
local v_u_20 = v_u_8.Powers
local v_u_21 = v_u_20.Looks
local v_u_22 = v_u_8.PowerFxArt
local v_u_23 = v_u_20.Pool.Looks
local v_u_24 = v9.cap()
local v_u_25 = nil
v_u_17.define("powerSmash", v_u_22.Smash.Pieces, {
    ["Width"] = v_u_22.Smash.Width,
    ["Cap"] = v_u_22.Smash.Cap
})
local v_u_26 = setmetatable({}, {
    ["__mode"] = "k"
})
local function v_u_33(p27) -- name: lookOf
    -- upvalues: (copy) v_u_26, (copy) v_u_17, (copy) v_u_22, (copy) v_u_24
    local v28 = v_u_26[p27]
    if v28 then
        return v28
    end
    local v29 = p27.PrimaryPart or p27:FindFirstChildWhichIsA("BasePart", true)
    if not v29 then
        return nil
    end
    local v30 = v_u_17.emitter(v_u_22.Flight[1], v_u_24, v29)
    v30.Name = "PowerFlames"
    v30.Enabled = false
    local v31 = v_u_17.emitter(v_u_22.Flight[2], v_u_24, v29)
    v31.Name = "PowerSparks"
    v31.Enabled = false
    local v32 = {
        ["flames"] = nil,
        ["sparks"] = nil,
        ["on"] = false,
        ["sparking"] = false,
        ["smashOwn"] = false,
        ["flames"] = v30,
        ["sparks"] = v31
    }
    v_u_26[p27] = v32
    return v32
end
function v19.ball(p34, p35) -- name: ball
    -- upvalues: (copy) v_u_18, (copy) v_u_26, (copy) v_u_33, (copy) v_u_11, (copy) v_u_20, (copy) v_u_10, (copy) v_u_12, (copy) v_u_22, (copy) v_u_17, (copy) v_u_24
    local v36 = p35.windup
    local v37
    if p35.phase == "windup" and v36 ~= nil then
        v37 = v36.power == true
    else
        v37 = false
    end
    local v38
    if p35.phase == "flight" and (p35.planKind == "kick" and p35.style == "power") then
        local v39 = p35.plan and p35.plan.swing
        if v39 then
            v39 = v_u_18.on()
        end
        v38 = not v39
    else
        v38 = false
    end
    local v40 = v_u_26[p34]
    if v37 or (v38 or v40 and (v40.on or (v40.sparking or v40.smashAt))) then
        local v41 = v40 or v_u_33(p34)
        if v41 then
            if v38 then
                local v42
                if p35.powerId and p35.powerId ~= v_u_11.starter() then
                    v42 = v_u_11.get(p35.powerId)
                else
                    v42 = nil
                end
                local v43
                if v42 then
                    v43 = v42.colour
                else
                    v43 = v_u_20.Colour
                end
                if v41.sparkColour ~= v43 then
                    v41.sparkColour = v43
                    v41.sparks.Color = ColorSequence.new(Color3.new(1, 0.95, 0.8), v43)
                end
            end
            if v37 and v41.smashFor ~= v36.t0 then
                v41.smashFor = v36.t0
                v41.smashAt = v_u_10.strikeAt(v36.t0, v36.credit)
                v41.smashFrom = v36.from
                local v44 = v_u_12.seatOf(p35.holder)
                local v45
                if v44 then
                    v45 = v44.look
                else
                    v45 = nil
                end
                v41.smashDir = v45
                v41.smashOwn = v_u_12.isMine(p35.holder)
            end
            local v46 = v41.smashAt
            if v46 then
                local v47 = workspace:GetServerTimeNow()
                if v37 or v38 then
                    if v46 <= v47 then
                        v41.smashAt = nil
                        if v47 < v46 + 0.25 then
                            local v48 = v41.smashFrom or p34:GetPivot().Position
                            local v49 = v41.smashDir or Vector3.new(0, 0, -1)
                            local v50 = not v41.smashOwn and 1 or v_u_22.Smash.Own
                            v_u_17.play("powerSmash", v48, v49, v_u_24, v50)
                        end
                    end
                else
                    v41.smashAt = nil
                end
            end
            local v51 = v37 or v38
            if v41.on ~= v51 then
                v41.on = v51
                v41.flames.Enabled = v51
            end
            if v41.sparking ~= v38 then
                v41.sparking = v38
                v41.sparks.Enabled = v38
            end
        end
    else
        return
    end
end
local v_u_52 = {}
local v_u_53 = {}
local function v_u_61(p54, p55) -- name: fadedTr
    local v56 = {}
    for _, v57 in type(p54) == "number" and {
        { 0, p54 },
        { 1, p54 }
    } or p54 do
        local v58 = NumberSequenceKeypoint.new
        local v59 = v57[1]
        local v60 = 1 - (1 - v57[2]) * (1 - p55)
        table.insert(v56, v58(v59, v60))
    end
    return NumberSequence.new(v56)
end
local function v_u_72(p62) -- name: newAura
    -- upvalues: (copy) v_u_22, (copy) v_u_17, (copy) v_u_24, (ref) v_u_25
    local v63 = v_u_22.Aura
    local v64 = Instance.new("Part")
    v64.Name = "PowerAura"
    v64.Anchored = true
    v64.CanCollide = false
    v64.CanQuery = false
    v64.CanTouch = false
    v64.CastShadow = false
    v64.Transparency = 1
    local v65 = v63.Zone.Width
    local v66 = v63.Zone.Height
    local v67 = v63.Zone.Depth
    v64.Size = Vector3.new(v65, v66, v67)
    v64.CFrame = p62.CFrame * CFrame.new(0, -v_u_22.Aura.Zone.Down, 0)
    local v68 = {}
    for _, v69 in v63.Kinds do
        local v70 = v_u_17.emitter(v69, v_u_24, v64)
        v70.Shape = Enum.ParticleEmitterShape.Box
        v70.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        v70.Enabled = false
        table.insert(v68, v70)
    end
    local v71 = v_u_25
    if not v71 then
        v71 = Instance.new("Folder")
        v71.Name = "PowerFx"
        v71.Parent = workspace
        v_u_25 = v71
    end
    v64.Parent = v71
    return {
        ["root"] = nil,
        ["zone"] = nil,
        ["emitters"] = nil,
        ["fade"] = 0,
        ["on"] = false,
        ["root"] = p62,
        ["zone"] = v64,
        ["emitters"] = v68
    }
end
local function v_u_115(p73) -- name: auraStep
    -- upvalues: (copy) v_u_22, (copy) v_u_12, (copy) v_u_10, (copy) v_u_53, (copy) v_u_52, (copy) v_u_72, (copy) v_u_61
    local v74 = v_u_22.Aura
    local v75 = workspace:GetServerTimeNow()
    local v76 = require(script.Parent.View)
    local v77 = workspace.CurrentCamera
    local v78 = v77 and v77.CFrame.Position or Vector3.new(0, 0, 0)
    local v79 = v_u_12.role == "keeper"
    local v80 = {}
    local v81 = {}
    for v82, v83 in v_u_12.keepers do
        local v84 = v83.charge
        local v85
        if type(v84) == "number" then
            v85 = v_u_10.full(v_u_12.chargeOf(v82, v75))
        else
            v85 = false
        end
        local v86
        if v85 then
            v86 = not v_u_53[v82]
        else
            v86 = v85
        end
        v_u_53[v82] = v85 or nil
        if not v85 then
            continue
        end
        local v87 = v83.match
        if v87 then
            v87 = v_u_12.matches[v83.match]
        end
        if v87 and (v87.phase == "play" and not (v76.hidden[v82] or v76.blown[v82])) then
            if v79 and not v_u_12.isMyMatch(v83.match) or v79 and not v_u_12.onMySide(v82) then
                continue
            end
            local v88 = require(script.Parent.View).keeperModel(v82)
            local v89
            if v88 then
                v89 = v88:FindFirstChild("HumanoidRootPart") or v88.PrimaryPart
            else
                v89 = nil
            end
            if not v89 or not v79 and (v89.Position - v78).Magnitude > v74.Range then
                continue
            end
            local v90 = v_u_52[v82]
            if v90 and v90.root ~= v89 then
                local v91 = v_u_52[v82]
                if v91 then
                    v91.zone:Destroy()
                    v_u_52[v82] = nil
                    v90 = nil
                else
                    v90 = nil
                end
            end
            if not v90 then
                v90 = v_u_72(v89)
                v_u_52[v82] = v90
            end
            v80[v82] = true
            v90.zone.CFrame = v89.CFrame * CFrame.new(0, -v_u_22.Aura.Zone.Down, 0)
            if not v90.on then
                v90.on = true
                for _, v92 in v90.emitters do
                    v92.Enabled = true
                end
                v90.emitters[1]:Emit(not v86 and 4 or v74.Flare)
            end
            local v93 = false
            for _, v94 in v_u_12.balls do
                if v94.phase ~= "flight" or (not v94.lastPos or (v94.lastPos - v89.Position).Magnitude >= v74.Near) then
                    continue
                end
                v93 = true
            end
            local v95 = not v93 and 0 or v74.Faded
            local v96 = v82 ~= v_u_12.myId and 0 or v74.OwnFade
            local v97 = math.max(v95, v96)
            local v98 = v90.fade
            local v99 = v97 - v90.fade
            local v100 = -p73 * 5
            local v101 = p73 * 5
            local v102 = v98 + math.clamp(v99, v100, v101)
            local v103 = v102 - v90.fade
            if math.abs(v103) > 0.001 then
                local v104 = v102 * 10
                local v105 = math.floor(v104)
                local v106 = v90.fade * 10
                if v105 ~= math.floor(v106) or v102 == v97 then
                    for v107, v108 in v74.Kinds do
                        v90.emitters[v107].Transparency = v_u_61(v108.Tr or 0, v102)
                    end
                end
            end
            v90.fade = v102
        else
            v81[v82] = true
        end
    end
    for v109, v110 in v_u_52 do
        if v80[v109] then
            continue
        end
        if v_u_12.keepers[v109] and v110.root.Parent then
            if not v110.on then
                continue
            end
            v110.on = false
            for _, v111 in v110.emitters do
                v111.Enabled = false
            end
            if not v81[v109] then
                break
            end
            for _, v112 in v110.emitters do
                v112:Clear()
            end
        else
            local v113 = v_u_52[v109]
            if not v113 then
                continue
            end
            v113.zone:Destroy()
            v_u_52[v109] = nil
        end
    end
    for v114 in v_u_53 do
        if v_u_12.keepers[v114] then
            continue
        end
        v_u_53[v114] = nil
    end
end
local v_u_116 = nil
local function v_u_120() -- name: hidden
    -- upvalues: (copy) v_u_12, (copy) v_u_2
    local v117
    if v_u_12.myId == 0 then
        v117 = nil
    else
        v117 = v_u_12.keepers[v_u_12.myId]
    end
    local v118 = v_u_12.role ~= "keeper" or (v_u_12.phase ~= "play" or not v117)
    if not v118 then
        local v119 = v117.charge
        v118 = type(v119) ~= "number" or require(script.Parent.GoalCam).on() or v_u_2.LocalPlayer:GetAttribute("Filming") == true
    end
    return v118
end
local function v_u_134(p121) -- name: build
    -- upvalues: (copy) v_u_13, (copy) v_u_21, (copy) v_u_22, (copy) v_u_20, (ref) v_u_116
    local v122 = v_u_13.button(p121, v_u_21.Button, UDim2.new(1, -v_u_21.Right, 1, -v_u_21.Bottom), Vector2.new(1, 1), function()
        require(script.Parent.Control).powerButton()
    end, nil, true)
    v122.hit.Name = "PowerButton"
    local v123 = v_u_13.box(v122.face, UDim2.fromOffset(v_u_21.Face, v_u_21.Face), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
    local v124 = Instance.new("ImageLabel")
    v124.Name = "Flames"
    v124.BackgroundTransparency = 1
    local v125 = v_u_22.Button.Image
    v124.Image = "rbxassetid://" .. tostring(v125)
    v124.ImageRectSize = Vector2.new(256, 256)
    v124.Size = UDim2.fromOffset(v_u_21.Face * v_u_22.Button.Size, v_u_21.Face * v_u_22.Button.Size)
    v124.AnchorPoint = Vector2.new(0.5, 0.5)
    v124.Position = UDim2.fromScale(0.5, 0.5)
    v124.ZIndex = 0
    v124.Visible = false
    v124.Parent = v122.hit
    local v126 = { v124 }
    local v127 = v_u_13.halo(v123, v_u_13.C.volt, v_u_13.G.glow, "round")
    if v127 then
        v127.Visible = false
    end
    local v128 = v_u_13.dial(v123, v_u_21.Face, v_u_21.Ring, v_u_20.Colour, 0, true)
    v128.f.AnchorPoint = Vector2.new(0.5, 0.5)
    v128.f.Position = UDim2.fromScale(0.5, 0.5)
    local v129 = v_u_13.text(v128.inner, "0%", v_u_13.MIN_TEXT, {
        ["font"] = nil,
        ["shadow"] = 0,
        ["font"] = v_u_13.BODY
    })
    v129.AnchorPoint = Vector2.new(0.5, 0.5)
    v129.Position = UDim2.fromScale(0.5, 0.5)
    v129.Size = UDim2.new(1, 0, 0, v_u_13.MIN_TEXT + 2)
    v129.ZIndex = 4
    local v130 = v_u_13.chip(v122.hit, 26, UDim2.new(0, -6, 0.5, 0), Vector2.new(1, 0.5), v_u_13.MIN_TEXT, {
        ["font"] = nil,
        ["shadow"] = 0,
        ["font"] = v_u_13.BODY
    }, 9)
    v130.text.Text = "Power"
    v130.holder.Visible = false
    local v131 = v_u_13.text(v122.hit, "", v_u_13.MIN_TEXT + 3, {
        ["font"] = v_u_13.BODY
    })
    v131.AnchorPoint = Vector2.new(0.5, 1)
    v131.Position = UDim2.new(0.5, 0, 0, -2)
    v131.Size = UDim2.new(1, 40, 0, v_u_13.MIN_TEXT + 5)
    local v132 = v_u_13.text(v122.hit, "", v_u_13.MIN_TEXT, {
        ["font"] = v_u_13.BODY
    })
    v132.AnchorPoint = Vector2.new(0.5, 0)
    v132.Position = UDim2.new(0.5, 0, 1, 2)
    v132.Size = UDim2.new(1, 60, 0, v_u_13.MIN_TEXT + 2)
    local v133 = Instance.new("UIScale")
    v133.Parent = v123
    v122.hit.Visible = false
    v_u_116 = {
        ["hit"] = nil,
        ["dial"] = nil,
        ["pct"] = nil,
        ["chip"] = nil,
        ["chipText"] = nil,
        ["glow"] = nil,
        ["flames"] = nil,
        ["pulse"] = nil,
        ["kindText"] = nil,
        ["otherText"] = nil,
        ["full"] = false,
        ["fullSave"] = false,
        ["readyAt"] = 0,
        ["hit"] = v122.hit,
        ["dial"] = v128,
        ["pct"] = v129,
        ["chip"] = v130.holder,
        ["chipText"] = v130.text,
        ["glow"] = v127,
        ["flames"] = v126,
        ["pulse"] = v133,
        ["kindText"] = v131,
        ["otherText"] = v132
    }
end
local v_u_135 = nil
local v_u_136 = false
local v_u_137 = false
local function v_u_181() -- name: refresh
    -- upvalues: (ref) v_u_116, (copy) v_u_120, (copy) v_u_12, (copy) v_u_10, (copy) v_u_11, (copy) v_u_13, (copy) v_u_15, (copy) v_u_6, (copy) v_u_22, (copy) v_u_14, (ref) v_u_136, (ref) v_u_135, (ref) v_u_137, (copy) v_u_21
    local v138 = v_u_116
    if v138 then
        if v_u_120() then
            v138.hit.Visible = false
            return
        else
            v138.hit.Visible = true
            local v139 = v_u_12.myId
            local v140 = workspace:GetServerTimeNow()
            local v141 = v_u_12.twoMeters(v139)
            if v141 then
                v141 = v_u_12.saveIdOf(v139) ~= nil
            end
            local v142
            if v141 then
                v142 = not require(script.Parent.Control).isHolding()
            else
                v142 = v141
            end
            local v143 = v_u_12.chargeOf(v139, v140)
            local v144 = not v141 and 0 or v_u_12.saveOf(v139, v140)
            local v145
            if v142 then
                v145 = v144
            else
                v145 = v143
            end
            local v146 = v_u_10.full(v145)
            local v147
            if v142 then
                v147 = v_u_11.get(v_u_12.saveIdOf(v139))
            else
                v147 = v_u_11.get(v_u_12.drawnOf(v139))
            end
            local v148
            if v147 == nil then
                v148 = false
            else
                v148 = v147.kind == "save"
            end
            local v149
            if v146 then
                if v148 then
                    v149 = require(script.Parent.Control).saveOpen()
                else
                    v149 = require(script.Parent.Control).powerOpen()
                end
            else
                v149 = v146
            end
            v138.kindText.Text = v141 and (v142 and "SAVE" or "SHOT") or ""
            local v150 = v_u_12.saveShownAt(v139, v140)
            local v151 = v138.otherText
            local v152
            if v150 then
                v152 = ("%* ON"):format((string.upper(v_u_11.get(v150).name)))
            elseif v141 then
                local v153 = string.format
                local v154 = "%s %d%%"
                local v155 = v142 and "SHOT" or "SAVE"
                local v156 = 100
                local v157
                if v142 then
                    v157 = v143
                else
                    v157 = v144
                end
                local v158 = v156 * v157
                v152 = v153(v154, v155, (math.floor(v158)))
            else
                v152 = ""
            end
            v151.Text = v152
            v138.dial.setFrac(v145)
            local v159 = v138.pct
            local v160
            if v146 then
                v160 = "100%"
            else
                local v161 = v145 * 100
                v160 = ("%*%%"):format((math.floor(v161)))
            end
            v159.Text = v160
            local v162 = v138.pct
            local v163
            if v149 then
                v163 = v_u_13.G.ink
            else
                v163 = Color3.new(1, 1, 1)
            end
            v162.TextColor3 = v163
            local v164 = v138.dial.inner
            local v165
            if v149 then
                v165 = v_u_13.C.volt
            else
                v165 = v_u_13.G.glass
            end
            v164.BackgroundColor3 = v165
            if v138.glow then
                v138.glow.Visible = v149
            end
            v138.chip.Visible = v146
            local v166 = v138.chipText
            local v167
            if v148 then
                v167 = v147.name
            elseif v147 then
                local v168 = v147.name
                local v169 = v_u_15.active() and "Power (Y)" or (v_u_6.KeyboardEnabled and not v_u_6.TouchEnabled and "Power (E)" or "Power")
                v167 = ("%*%*"):format(v168, (string.sub(v169, 6)))
            else
                v167 = v_u_15.active() and "Power (Y)" or (v_u_6.KeyboardEnabled and not v_u_6.TouchEnabled and "Power (E)" or "Power")
            end
            v166.Text = v167
            local v170 = os.clock() * v_u_22.Button.Fps
            local v171 = math.floor(v170) % 16
            for _, v172 in v138.flames do
                v172.Visible = v146
                local v173 = Vector2.new
                local v174 = v171 % 4 * 256
                local v175 = v171 / 4
                v172.ImageRectOffset = v173(v174, math.floor(v175) * 256)
            end
            local v176
            if v141 then
                v176 = v_u_10.full(v143)
            else
                v176 = v146
            end
            if v176 and not v138.full then
                v138.readyAt = os.clock()
                v_u_13.pop(v138.pulse, 1, 1.25, 0.3)
                v_u_14.play("runUp1")
            end
            v138.full = v176
            if v176 then
                local v177
                if v141 then
                    v177 = not v142 and v149
                else
                    v177 = v149 or v148
                end
                if v177 and not v_u_136 then
                    v_u_136 = true
                    v_u_135()
                end
            else
                v_u_136 = false
            end
            if v141 then
                if v_u_12.saveIdOf(v139) == nil then
                    v141 = false
                else
                    v141 = v_u_10.full(v144)
                end
            end
            if v141 and not v138.fullSave then
                v138.readyAt = os.clock()
                v_u_13.pop(v138.pulse, 1, 1.25, 0.3)
                v_u_14.play("runUp1")
            end
            v138.fullSave = v141
            if v141 then
                if not v_u_137 and require(script.Parent.Control).saveOpen() then
                    v_u_137 = true
                    v_u_135(false, "save")
                end
            else
                v_u_137 = false
            end
            if v149 and os.clock() - v138.readyAt > 0.3 then
                local v178 = v138.pulse
                local v179 = v_u_21.Breathe
                local v180 = os.clock() * 6
                v178.Scale = 1 + v179 * math.sin(v180)
            elseif not v146 then
                v138.pulse.Scale = 1
            end
        end
    else
        return
    end
end
local v_u_182 = nil
local v_u_183 = 0
local function v_u_191(p184, p185) -- name: slam
    -- upvalues: (ref) v_u_182, (ref) v_u_183, (copy) v_u_13, (copy) v_u_20, (copy) v_u_21
    local v186 = v_u_182
    if v186 then
        v_u_183 = v_u_183 + 1
        local v_u_187 = v_u_183
        for _, v188 in { "PowerSlam", "PowerReady" } do
            local v189 = v186:FindFirstChild(v188)
            if not v189 then
                continue
            end
            v189:Destroy()
        end
        local v_u_190 = v_u_13.slam(v186, p184 or v_u_20.Word, v_u_21.SlamSize, p185 or v_u_20.Colour)
        v_u_190.frame.Name = "PowerSlam"
        v_u_190.frame.Position = UDim2.fromScale(0.5, v_u_21.SlamY)
        v_u_190.play()
        task.delay(v_u_21.SlamHold, function()
            -- upvalues: (copy) v_u_187, (ref) v_u_183, (copy) v_u_190
            if v_u_187 == v_u_183 then
                v_u_190.frame:Destroy()
            end
        end)
    end
end
local function v_u_200(p192, p193, p194) -- name: ripple
    -- upvalues: (copy) v_u_21, (copy) v_u_13, (copy) v_u_5
    local v195 = v_u_21.Ready
    local v_u_196 = v_u_13.box(p192, UDim2.fromOffset(p194, p194), UDim2.fromOffset(p193.X, p193.Y), Vector2.new(0.5, 0.5))
    v_u_196.Name = "PowerRing"
    v_u_196.ZIndex = 2
    local v197 = Instance.new("UICorner")
    v197.CornerRadius = UDim.new(0.5, 0)
    v197.Parent = v_u_196
    local v198 = v_u_13.border(v_u_196, 5, v_u_13.C.volt)
    local v199 = TweenInfo.new(v195.RingTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    v_u_5:Create(v_u_196, v199, {
        ["Size"] = UDim2.fromOffset(p194 * v195.RingGrow, p194 * v195.RingGrow)
    }):Play()
    v_u_5:Create(v198, v199, {
        ["Transparency"] = 1,
        ["Thickness"] = 1
    }):Play()
    task.delay(v195.RingTime + 0.05, function()
        -- upvalues: (copy) v_u_196
        v_u_196:Destroy()
    end)
end
v_u_135 = function(p_u_201, p202) -- name: showReady
    -- upvalues: (ref) v_u_182, (ref) v_u_116, (copy) v_u_21, (ref) v_u_183, (copy) v_u_13, (copy) v_u_12, (copy) v_u_11, (copy) v_u_23, (copy) v_u_20, (copy) v_u_15, (copy) v_u_6, (copy) v_u_14, (copy) v_u_200
    local v_u_203 = v_u_182
    local v_u_204 = v_u_116
    if v_u_203 and v_u_204 then
        local v205 = v_u_21.Ready
        v_u_183 = v_u_183 + 1
        local v_u_206 = v_u_183
        for _, v207 in { "PowerSlam", "PowerReady" } do
            local v208 = v_u_203:FindFirstChild(v207)
            if not v208 then
                continue
            end
            v208:Destroy()
        end
        local v_u_209 = v_u_13.box(v_u_203, UDim2.fromScale(1, 1), UDim2.new())
        v_u_209.Name = "PowerReady"
        local v210 = v_u_12.myId
        local v211 = v_u_12.savePressed(v210)
        local v212
        if p_u_201 then
            v212 = nil
        elseif p202 == "save" then
            v212 = v_u_11.get(v_u_12.saveIdOf(v210))
        else
            v212 = v_u_11.get(v_u_12.drawnOf(v210))
        end
        local v213
        if v212 then
            local v214 = string.format
            local v215
            if v212.kind == "save" and not v211 then
                v215 = v_u_23.OnWord
            else
                v215 = v_u_23.ReadyWord
            end
            v213 = v214(v215, string.upper(v212.name))
        else
            v213 = v205.Word
        end
        local v216 = v_u_13.slam
        local v217 = v205.Size
        local v218
        if v212 then
            v218 = v212.colour
        else
            v218 = v_u_20.Colour
        end
        local v219 = v216(v_u_209, v213, v217, v218)
        v219.frame.Position = UDim2.fromScale(0.5, v205.Y)
        v219.play()
        local v220 = v_u_13.chip(v_u_209, v205.Hint, UDim2.new(0.5, 0, v205.Y, v205.Size / 2 + 10), Vector2.new(0.5, 0), v_u_13.MIN_TEXT + 3, {
            ["font"] = nil,
            ["shadow"] = 0,
            ["font"] = v_u_13.BODY
        }, 14)
        v220.text.Text = v212 and (v212.kind == "save" and not v211) and "Goes by itself" or (v_u_15.active() and "Press Y" or (v_u_6.KeyboardEnabled and not v_u_6.TouchEnabled and "Press E" or "Tap POWER"))
        local v221 = Instance.new("UIScale")
        v221.Parent = v220.holder
        v_u_13.pop(v221, 0.6, 1.15, 0.3)
        v_u_14.play(v205.Sound)
        local v_u_222 = v_u_204.hit.AbsolutePosition + v_u_204.hit.AbsoluteSize / 2 - v_u_203.AbsolutePosition
        for v223 = 0, v205.Rings - 1 do
            task.delay(v223 * v205.RingGap, function()
                -- upvalues: (copy) v_u_206, (ref) v_u_183, (copy) p_u_201, (copy) v_u_204, (ref) v_u_200, (copy) v_u_203, (copy) v_u_222, (ref) v_u_21
                if v_u_206 == v_u_183 and (p_u_201 or v_u_204.hit.Visible) then
                    v_u_200(v_u_203, v_u_222, v_u_21.Face)
                end
            end)
        end
        task.delay(v205.Hold, function()
            -- upvalues: (copy) v_u_206, (ref) v_u_183, (copy) v_u_209
            if v_u_206 == v_u_183 then
                v_u_209:Destroy()
            end
        end)
    end
end
function v19.start() -- name: start
    -- upvalues: (copy) v_u_2, (copy) v_u_13, (ref) v_u_182, (copy) v_u_134, (copy) v_u_12, (copy) v_u_11, (copy) v_u_191, (copy) v_u_14, (copy) v_u_4, (copy) v_u_181, (copy) v_u_115, (copy) v_u_17, (copy) v_u_22, (copy) v_u_8, (copy) v_u_1, (copy) v_u_16, (ref) v_u_135
    local v224 = v_u_2.LocalPlayer:WaitForChild("PlayerGui")
    local _, v225 = v_u_13.screen("PowerHud", 2, "safe", v224)
    v_u_182 = v225
    v_u_134(v225)
    v_u_12.on("windup", function(p226, p227)
        -- upvalues: (ref) v_u_12, (ref) v_u_11, (ref) v_u_191, (ref) v_u_14
        if p226.power and (v_u_12.isMyMatch(p227) and not require(script.Parent.GoalCam).on()) then
            local v228 = v_u_12.keepers[p226.keeper]
            local v229
            if v228 then
                v229 = v_u_11.get(v228.spent)
            else
                v229 = nil
            end
            local v230 = v_u_191
            local v231
            if v229 then
                v231 = v229.word
            else
                v231 = nil
            end
            local v232
            if v229 then
                v232 = v229.colour
            else
                v232 = nil
            end
            v230(v231, v232)
            v_u_14.play("hotFinish")
        elseif p226.curve and (v_u_12.isMyMatch(p227) and not require(script.Parent.GoalCam).on()) then
            local v233 = v_u_11.get(p226.curve)
            local v234 = v_u_191
            local v235
            if v233 then
                v235 = v233.word
            else
                v235 = nil
            end
            local v236
            if v233 then
                v236 = v233.colour
            else
                v236 = nil
            end
            v234(v235, v236)
        end
    end)
    v_u_12.on("saveOn", function(p237, p238)
        -- upvalues: (ref) v_u_12, (ref) v_u_11, (ref) v_u_191
        local v239 = v_u_12.isMyMatch(p238) and (not require(script.Parent.GoalCam).on() and v_u_11.get(p237.power))
        if v239 then
            v_u_191(v239.word, v239.colour)
        end
    end)
    v_u_12.on("kick", function(p240, p241)
        -- upvalues: (ref) v_u_12, (ref) v_u_11, (ref) v_u_191, (ref) v_u_14
        if v_u_12.isMyMatch(p241) and not require(script.Parent.GoalCam).on() then
            local v242
            if v_u_11.aimed(p240.powerId) then
                v242 = v_u_11.get(p240.powerId)
            else
                v242 = nil
            end
            local v243 = v_u_11.get(p240.guard) or v242
            if v243 then
                v_u_191(v243.word, v243.colour)
                v_u_14.play("hotFinish")
            end
        end
    end)
    v_u_4.RenderStepped:Connect(function(p244)
        -- upvalues: (ref) v_u_181, (ref) v_u_115
        v_u_181()
        v_u_115(p244)
    end)
    v_u_17.preload({ "powerSmash" })
    task.spawn(function()
        -- upvalues: (ref) v_u_22, (ref) v_u_8, (ref) v_u_1
        local v_u_245 = {}
        for _, v246 in {
            v_u_22.Button.Image,
            v_u_8.RealFx.Images.flame,
            v_u_8.BallTrail.Blade.Image,
            v_u_8.BallTrail.Core.Image,
            v_u_8.BallTrail.Power.Fire.Image
        } do
            local v247 = "rbxassetid://" .. tostring(v246)
            table.insert(v_u_245, v247)
        end
        local function v248()
            -- upvalues: (ref) v_u_1, (copy) v_u_245
            v_u_1:PreloadAsync(v_u_245)
        end
        pcall(v248)
    end)
    v_u_16.add("PREVIEWS", "POWER READY", function()
        -- upvalues: (ref) v_u_16, (ref) v_u_135
        v_u_16.close()
        task.delay(0.3, v_u_135, true)
        return nil
    end)
end
return v19
