local v_u_1 = game:GetService("TweenService")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_3 = require(v2.Config)
local v_u_4 = require(v2.Heat)
local v_u_5 = v_u_3.RealFx
local v_u_6 = Color3.new(1, 1, 1)
local v_u_7 = {}
local v_u_8 = {}
local v_u_9 = {}
local v_u_10 = {}
local v_u_11 = nil
local v_u_12 = {}
local function v_u_19(p13) -- name: seq
    if type(p13) == "number" then
        return NumberSequence.new(p13)
    end
    local v14 = {}
    for _, v15 in p13 do
        local v16 = NumberSequenceKeypoint.new
        local v17 = v15[1]
        local v18 = v15[2]
        table.insert(v14, v16(v17, v18))
    end
    return NumberSequence.new(v14)
end
function v_u_7.heatOf(p20) -- name: heatOf
    -- upvalues: (copy) v_u_4
    local v21 = (1 / 0)
    local v22 = 0
    for v23 = 0, v_u_4.cap() * 4 do
        local v24 = v23 / 4
        local v25 = v_u_4.colour(v24)
        local v26 = (v25.R - p20.R) ^ 2 + (v25.G - p20.G) ^ 2 + (v25.B - p20.B) ^ 2
        if v26 >= v21 then
            continue
        end
        v22 = v24
        v21 = v26
    end
    return v22
end
local v_u_27 = {}
local v_u_28 = {
    ["glow"] = true,
    ["ring"] = true,
    ["spark"] = true,
    ["glint"] = true
}
function v_u_7.glow(p29, p30) -- name: glow
    -- upvalues: (copy) v_u_5, (copy) v_u_27
    local v31 = v_u_5.Looks and v_u_5.Looks[v_u_5.Look] or v_u_27
    local v32 = v31.GlowBy
    if v32 then
        if p30 then
            p30 = v31.GlowBy[p30]
        end
    else
        p30 = v32
    end
    return (p29 or 0) * (p30 or (v31.Glow or 1))
end
function v_u_7.bright(p33) -- name: bright
    -- upvalues: (copy) v_u_5, (copy) v_u_27
    local v34 = (v_u_5.Looks and v_u_5.Looks[v_u_5.Look] or v_u_27).BrightMax
    return not v34 and (p33 or 1) or math.min(p33 or 1, v34)
end
local function v_u_48(p35, p36, p37) -- name: tint
    -- upvalues: (copy) v_u_5, (copy) v_u_27, (copy) v_u_4, (copy) v_u_6
    local v38 = v_u_5.Looks and v_u_5.Looks[v_u_5.Look] or v_u_27
    if typeof(p35) == "Color3" then
        return ColorSequence.new(p35)
    elseif type(p35) == "table" then
        local v39 = {}
        for _, v40 in p35 do
            local v41 = ColorSequenceKeypoint.new
            local v42 = v40[1]
            local v43 = v40[2]
            table.insert(v39, v41(v42, v43))
        end
        return ColorSequence.new(v39)
    else
        local v44 = v_u_4.colour(p36)
        local v45 = v44:Lerp(v_u_6, v38.Pale or v_u_5.Pale)
        local v46 = Color3.new(v44.R * v_u_5.Deep[1], v44.G * v_u_5.Deep[2], v44.B * v_u_5.Deep[3])
        if p35 == "heat" then
            return ColorSequence.new(v44)
        elseif p35 == "hot" then
            return ColorSequence.new(v45, v44)
        elseif p35 == "spark" then
            return ColorSequence.new({
                ColorSequenceKeypoint.new(0, v_u_6),
                ColorSequenceKeypoint.new(v38.SparkWhite or 0.1, v45),
                ColorSequenceKeypoint.new(0.35, v44),
                ColorSequenceKeypoint.new(1, v46)
            })
        elseif p35 == "shade" then
            local v47 = v38.Shade and v38.Shade.Dark or 1
            return ColorSequence.new(Color3.new(v46.R * v47, v46.G * v47, v46.B * v47))
        elseif p37 and v38.White then
            return ColorSequence.new(v44:Lerp(v_u_6, v38.White))
        else
            return ColorSequence.new(v_u_6)
        end
    end
end
local function v_u_55(p49, p50, p51) -- name: shadeOf
    if type(p49) == "number" then
        return p51(p49 * p50)
    end
    local v52 = {}
    for _, v53 in p49 do
        local v54 = { v53[1], p51(v53[2] * p50) }
        table.insert(v52, v54)
    end
    return v52
end
local function v_u_68(p56) -- name: newPiece
    -- upvalues: (ref) v_u_11, (copy) v_u_7, (copy) v_u_4, (copy) v_u_5, (copy) v_u_27, (copy) v_u_55
    if not v_u_11 then
        local v57 = Instance.new("Folder")
        v57.Name = "RealFx"
        v57.Parent = workspace
        v_u_11 = v57
    end
    local v58 = Instance.new("Part")
    local v59 = p56.Image
    local v60
    if type(v59) == "string" then
        v60 = p56.Image
    else
        v60 = p56.Light and "Light" or "Image"
    end
    v58.Name = v60
    v58.Anchored = true
    v58.CanCollide = false
    v58.CanQuery = false
    v58.CanTouch = false
    v58.CastShadow = false
    v58.Transparency = 1
    v58.Size = Vector3.new(0.1, 0.1, 0.1)
    if not p56.Light then
        local v61 = v_u_7.emitter(p56, v_u_4.cap() / 2, v58)
        local v_u_62 = (v_u_5.Looks and v_u_5.Looks[v_u_5.Look] or v_u_27).Shade
        local v63
        if v_u_62 and (p56.Image == "glow" or p56.Image == "ring") and ((p56.Count or 1) == 1 and (p56.Glow or 0) > 0) then
            local v64 = table.clone(p56)
            v64.Tint = "shade"
            v64.Glow = 0
            v64.Bright = 1
            v64.Z = (p56.Z or 0) - (v_u_62.Z or 0.05)
            v64.Size = v_u_55(p56.Size, v_u_62.Size or 1.15, function(p65)
                return p65
            end)
            v64.Tr = v_u_55(p56.Tr or 0, 1, function(p66)
                -- upvalues: (copy) v_u_62
                return 1 - (1 - p66) * (v_u_62.Alpha or 0.5)
            end)
            v63 = v_u_7.emitter(v64, v_u_4.cap() / 2, v58)
            v63.Name = "Shade"
        else
            v63 = nil
        end
        v58.Parent = v_u_11
        return {
            ["spec"] = p56,
            ["part"] = v58,
            ["emitter"] = v61,
            ["shade"] = v63
        }
    end
    local v67 = Instance.new("PointLight")
    v67.Brightness = 0
    v67.Range = p56.Light.Range
    v67.Shadows = false
    v67.Parent = v58
    v58.Parent = v_u_11
    return {
        ["spec"] = p56,
        ["part"] = v58,
        ["light"] = v67
    }
end
function v_u_7.emitter(p69, p70, p71) -- name: emitter
    -- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_48, (copy) v_u_28, (copy) v_u_19, (copy) v_u_7
    local v72 = Instance.new("ParticleEmitter")
    local v73 = p69.Image
    local v74
    if type(v73) == "number" then
        v74 = v73
    else
        v74 = v_u_5.Images[v73]
    end
    if (v73 == "fire" or v73 == "fireGlow") and v_u_4.tier(p70) == 1 then
        v74 = v_u_5.Images[v73 == "fire" and "ice" or "iceGlow"]
    end
    v72.Texture = "rbxassetid://" .. tostring(v74)
    v72.Color = v_u_48(p69.Tint, p70, v_u_28[p69.Image])
    v72.Size = v_u_19(p69.Size)
    v72.Rate = p69.Rate or 0
    v72.Enabled = true
    v72.LockedToPart = p69.Locked == true
    v72.EmissionDirection = Enum.NormalId.Top
    local v75 = p69.Life
    local v76
    if v75 == nil then
        v76 = NumberRange.new(0)
    else
        v76 = NumberRange.new(v75[1], v75[2] or v75[1])
    end
    v72.Lifetime = v76
    local v77 = p69.Speed
    local v78
    if v77 == nil then
        v78 = NumberRange.new(0)
    else
        v78 = NumberRange.new(v77[1], v77[2] or v77[1])
    end
    v72.Speed = v78
    v72.SpreadAngle = Vector2.new(p69.Spread or 0, p69.Spread or 0)
    v72.Drag = p69.Drag or 0
    local v79 = (p69.Rise or 0) - (p69.Gravity or 0)
    v72.Acceleration = Vector3.new(0, v79, 0)
    v72.Transparency = v_u_19(p69.Tr or 0)
    local v80 = p69.Rot or { 0 }
    local v81
    if v80 == nil then
        v81 = NumberRange.new(0)
    else
        v81 = NumberRange.new(v80[1], v80[2] or v80[1])
    end
    v72.Rotation = v81
    v72.RotSpeed = NumberRange.new(-(p69.Spin or 0), p69.Spin or 0)
    local v82
    if p69.Face == "along" then
        v82 = Enum.ParticleOrientation.VelocityParallel
    elseif p69.Face == "across" then
        v82 = Enum.ParticleOrientation.VelocityPerpendicular
    else
        v82 = Enum.ParticleOrientation.FacingCamera
    end
    v72.Orientation = v82
    v72.LightEmission = v_u_7.glow(p69.Glow, p69.Image)
    v72.LightInfluence = p69.Lit or 0
    v72.Brightness = v_u_7.bright(p69.Bright)
    v72.ZOffset = p69.Z or 0
    if p69.Sheet then
        v72.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
        v72.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
        v72.FlipbookStartRandom = false
    end
    v72.Parent = p71
    return v72
end
local function v_u_88(p83) -- name: span
    local v84 = 0
    for _, v85 in p83 do
        local v86
        if v85.Light then
            v86 = v85.Light.Fade
        else
            v86 = v85.Life[2] or v85.Life[1]
        end
        local v87 = (v85.At or 0) + v86
        v84 = math.max(v84, v87)
    end
    return v84
end
function v_u_7.define(p89, p90, p91) -- name: define
    -- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_10, (copy) v_u_88, (copy) v_u_12
    v_u_8[p89] = p90
    v_u_9[p89] = p91 or {}
    v_u_10[p89] = v_u_88(p90)
    v_u_12[p89] = {}
end
v_u_7.define("kick", v_u_5.Kick.Pieces, {
    ["Width"] = v_u_5.Kick.Width,
    ["Cap"] = v_u_5.Kick.Cap
})
v_u_7.define("goalHit", v_u_5.Goal.Hit)
local v92 = table.clone(v_u_5.Goal.Hit)
local function v_u_97(p93) -- name: newSet
    -- upvalues: (copy) v_u_8, (copy) v_u_68
    local v94 = {}
    for v95, v96 in v_u_8[p93] do
        v94[v95] = v_u_68(v96)
    end
    return {
        ["pieces"] = nil,
        ["until_"] = 0,
        ["pieces"] = v94
    }
end
local function v_u_103(p98, p99) -- name: scaled
    -- upvalues: (copy) v_u_19
    if type(p98) == "number" then
        return NumberSequence.new(p98 * p99)
    end
    local v100 = {}
    for _, v101 in p98 do
        local v102 = { v101[1], v101[2] * p99 }
        table.insert(v100, v102)
    end
    return v_u_19(v100)
end
for _, v104 in v_u_5.Goal.Fire do
    table.insert(v92, v104)
end
v_u_7.define("goal", v92)
function v_u_7.after(p105, p106)
    task.delay(p105, p106)
end
local v_u_107 = setmetatable({}, {
    ["__mode"] = "k"
})
function v_u_7.flare(p108, p109, p110)
    -- upvalues: (copy) v_u_1, (copy) v_u_107
    p108.Brightness = p109
    local v111 = v_u_1:Create(p108, TweenInfo.new(p110, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ["Brightness"] = 0
    })
    v_u_107[p108] = v111
    v111:Play()
end
local v_u_112 = {}
local function v_u_119(p113, p114) -- name: setFor
    -- upvalues: (copy) v_u_12, (copy) v_u_97, (copy) v_u_9, (copy) v_u_5, (copy) v_u_10
    local v115 = v_u_12[p113]
    for _, v116 in v115 do
        if v116.until_ > p114 then
            continue
        end
        return v116
    end
    local v_u_117 = v_u_97(p113)
    if #v115 < (v_u_9[p113].Pool or v_u_5.Pool) then
        table.insert(v115, v_u_117)
        return v_u_117
    else
        task.delay(v_u_10[p113] + 0.2, function()
            -- upvalues: (copy) v_u_117
            for _, v118 in v_u_117.pieces do
                v118.part:Destroy()
            end
        end)
        return v_u_117
    end
end
local function v_u_127(p120) -- name: floorUnder
    local v121 = RaycastParams.new()
    local v122 = workspace:FindFirstChild("Map")
    if v122 then
        v121.FilterType = Enum.RaycastFilterType.Include
        v121.FilterDescendantsInstances = { v122 }
    end
    local v123 = p120 + Vector3.new(0, 1, 0)
    for _ = 1, 4 do
        local v124 = workspace
        local v125 = p120.Y - 12 - v123.Y
        local v126 = v124:Raycast(v123, Vector3.new(0, v125, 0), v121)
        if not v126 then
            break
        end
        if v126.Instance.Transparency < 1 then
            return v126.Position.Y
        end
        v123 = v126.Position - Vector3.new(0, 0.01, 0)
    end
    return p120.Y - 2.2
end
local function v_u_139(p128, p129) -- name: capScale
    -- upvalues: (copy) v_u_9
    local v130 = v_u_9[p128]
    local v131 = workspace.CurrentCamera
    if not (v130 and (v130.Width and (v130.Cap and v131))) then
        return (1 / 0)
    end
    local v132 = (p129 - v131.CFrame.Position):Dot(v131.CFrame.LookVector)
    local v133 = math.max(v132, 0.5)
    local v134 = v131.ViewportSize
    local v135 = v134.Y <= 0 and 1.7777777777777777 or v134.X / v134.Y
    local v136 = v130.Cap * 2 * v133
    local v137 = v131.FieldOfView
    local v138 = math.rad(v137) / 2
    return v136 * math.tan(v138) * v135 / v130.Width
end
function v_u_7.play(p_u_140, p141, p142, p143, p144) -- name: play
    -- upvalues: (copy) v_u_8, (copy) v_u_119, (copy) v_u_10, (copy) v_u_139, (copy) v_u_112, (copy) v_u_7, (copy) v_u_127, (copy) v_u_4, (copy) v_u_5, (copy) v_u_48, (copy) v_u_28, (copy) v_u_103, (copy) v_u_27, (copy) v_u_6, (copy) v_u_55
    local v145 = v_u_8[p_u_140]
    local v146 = ("RealFx: no effect %*"):format(p_u_140)
    assert(v145, v146)
    local v147 = os.clock()
    local v148 = v_u_119(p_u_140, v147)
    v148.until_ = v147 + v_u_10[p_u_140] + 0.05
    local v149 = v_u_139(p_u_140, p141)
    local v150 = math.min(p144 or 1, v149)
    local v151 = p142.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or p142.Unit
    local v152 = v151:Cross(Vector3.new(0, 1, 0))
    local v153 = v152.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or v152.Unit
    local v_u_154 = v_u_112[p_u_140] or 0
    local v155 = nil
    for _, v156 in v148.pieces do
        local v157 = v156.spec
        local v158 = v157.Dir or { 0, 1 }
        local v159 = v151 * v158[1] + Vector3.new(0, 1, 0) * v158[2] + v153 * (v158[3] or 0)
        local v160 = v159.Magnitude <= 0.001 and Vector3.new(0, 1, 0) or v159.Unit
        local v161
        if v157.Floor then
            v155 = v155 or v_u_127(p141)
            local v162 = p141.X
            local v163 = v155 + v157.Floor
            local v164 = p141.Z
            v161 = Vector3.new(v162, v163, v164)
        else
            v161 = p141
        end
        if v157.Light then
            local v_u_165 = v157.Light
            local v_u_166 = v156.light
            v156.part.CFrame = CFrame.new(v161 + v151 * (v_u_165.Out or 0))
            v_u_166.Color = v_u_4.blend(v_u_5.Lights, p143)
            local function v_u_167() -- name: flare
                -- upvalues: (ref) v_u_7, (copy) v_u_166, (copy) v_u_165
                v_u_7.flare(v_u_166, v_u_165.Peak, v_u_165.Fade)
            end
            if (v157.At or 0) > 0 then
                local v168 = v157.At
                v_u_7.after(v168, function()
                    -- upvalues: (ref) v_u_112, (copy) p_u_140, (copy) v_u_154, (copy) v_u_167
                    if (v_u_112[p_u_140] or 0) == v_u_154 then
                        v_u_167()
                    end
                end)
            else
                v_u_7.flare(v_u_166, v_u_165.Peak, v_u_165.Fade)
            end
        else
            local v169 = v160:Dot(Vector3.new(1, 0, 0))
            local v170
            if math.abs(v169) < 0.99 then
                v170 = v160:Cross(Vector3.new(1, 0, 0)).Unit
            else
                v170 = v160:Cross(Vector3.new(0, 0, 1)).Unit
            end
            v156.part.CFrame = CFrame.fromMatrix(v161, v170, v160)
            local v_u_171 = v156.emitter
            local v172 = v157.Image
            local v173
            if type(v172) == "number" then
                v173 = v172
            else
                v173 = v_u_5.Images[v172]
            end
            if (v172 == "fire" or v172 == "fireGlow") and v_u_4.tier(p143) == 1 then
                v173 = v_u_5.Images[v172 == "fire" and "ice" or "iceGlow"]
            end
            v_u_171.Texture = "rbxassetid://" .. tostring(v173)
            v_u_171.Color = v_u_48(v157.Tint, p143, v_u_28[v157.Image])
            v_u_171.Size = v_u_103(v157.Size, v150)
            local v_u_174 = v156.shade
            if v_u_174 then
                local v175 = v_u_5.Looks and v_u_5.Looks[v_u_5.Look] or v_u_27
                local v176 = v_u_4.colour(p143)
                v176:Lerp(v_u_6, v175.Pale or v_u_5.Pale)
                local v177 = Color3.new(v176.R * v_u_5.Deep[1], v176.G * v_u_5.Deep[2], v176.B * v_u_5.Deep[3])
                local v178 = v175.Shade and v175.Shade.Dark or 1
                v_u_174.Color = ColorSequence.new(Color3.new(v177.R * v178, v177.G * v178, v177.B * v178))
                v_u_174.Size = v_u_103(v_u_55(v157.Size, ((v_u_5.Looks and v_u_5.Looks[v_u_5.Look] or v_u_27).Shade or {}).Size or 1.15, function(p179)
                    return p179
                end), v150)
            end
            local v_u_180 = v157.Count or 1
            local function v_u_181() -- name: go
                -- upvalues: (copy) v_u_171, (copy) v_u_180, (copy) v_u_174
                v_u_171:Emit(v_u_180)
                if v_u_174 then
                    v_u_174:Emit(v_u_180)
                end
            end
            if (v157.At or 0) > 0 then
                local v182 = v157.At
                v_u_7.after(v182, function()
                    -- upvalues: (ref) v_u_112, (copy) p_u_140, (copy) v_u_154, (copy) v_u_181
                    if (v_u_112[p_u_140] or 0) == v_u_154 then
                        v_u_181()
                    end
                end)
            else
                v_u_171:Emit(v_u_180)
                if not v_u_174 then
                    continue
                end
                v_u_174:Emit(v_u_180)
            end
        end
    end
end
function v_u_7.stop(p183) -- name: stop
    -- upvalues: (copy) v_u_112, (copy) v_u_12, (copy) v_u_107
    v_u_112[p183] = (v_u_112[p183] or 0) + 1
    for _, v184 in v_u_12[p183] or {} do
        v184.until_ = 0
        for _, v185 in v184.pieces do
            if v185.emitter then
                v185.emitter:Clear()
                if not v185.shade then
                    continue
                end
                v185.shade:Clear()
            else
                if not v185.light then
                    continue
                end
                local v186 = v_u_107[v185.light]
                if v186 then
                    v186:Cancel()
                end
                v185.light.Brightness = 0
            end
        end
    end
end
function v_u_7.tierScale(p187) -- name: tierScale
    -- upvalues: (copy) v_u_3, (copy) v_u_4
    return v_u_3.HitFx.TierScale[v_u_4.tier(p187)] or 1
end
function v_u_7.kickScale(p188, p189) -- name: kickScale
    -- upvalues: (copy) v_u_5, (copy) v_u_7, (copy) v_u_3
    local v190 = v_u_5.Kick.PowerFrom
    return v_u_7.tierScale(p188) / v_u_3.HitFx.TierScale[2] * (v190 + (1 - v190) * math.clamp(p189, 0, 1))
end
function v_u_7.preload(p191) -- name: preload
    -- upvalues: (copy) v_u_8, (copy) v_u_12, (copy) v_u_9, (copy) v_u_97, (copy) v_u_5
    local v_u_192 = {}
    if not p191 then
        p191 = {}
        for v193 in v_u_8 do
            table.insert(p191, v193)
        end
    end
    for _, v194 in p191 do
        while #v_u_12[v194] < (v_u_9[v194].Pool or 1) do
            local v195 = v_u_97(v194)
            local v196 = v_u_12[v194]
            table.insert(v196, v195)
            for _, v197 in v195.pieces do
                if v197.emitter then
                    local v198 = v197.emitter
                    table.insert(v_u_192, v198)
                end
                if not v197.shade then
                    continue
                end
                local v199 = v197.shade
                table.insert(v_u_192, v199)
            end
        end
    end
    for _, v200 in { "ice", "iceGlow" } do
        local v201 = Instance.new("Decal")
        local v202 = v_u_5.Images[v200]
        v201.Texture = "rbxassetid://" .. tostring(v202)
        table.insert(v_u_192, v201)
    end
    task.spawn(function()
        -- upvalues: (copy) v_u_192
        local function v203()
            -- upvalues: (ref) v_u_192
            game:GetService("ContentProvider"):PreloadAsync(v_u_192)
        end
        pcall(v203)
    end)
end
return v_u_7
