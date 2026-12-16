local v_u_1 = game:GetService("RunService")
local v_u_2 = game:GetService("ReplicatedStorage")
local v3 = v_u_2:WaitForChild("Shared")
local v_u_4 = require(v3.GoalAnims)
local v_u_5 = require(v3.Looks)
local v_u_6 = require(v3.LookFit)
local v_u_7 = require(script.Parent.RealFx)
local v_u_8 = {}
local function v_u_15(p9) -- name: seq
    if type(p9) == "number" then
        return NumberSequence.new(p9)
    end
    local v10 = {}
    for _, v11 in p9 do
        local v12 = NumberSequenceKeypoint.new
        local v13 = v11[1]
        local v14 = v11[2]
        table.insert(v10, v12(v13, v14))
    end
    return NumberSequence.new(v10)
end
local function v_u_25(p16) -- name: tint
    if p16 == nil then
        return ColorSequence.new(Color3.new(1, 1, 1))
    elseif typeof(p16) == "Color3" then
        return ColorSequence.new(p16)
    else
        local v17 = {}
        for v18, v19 in p16 do
            if typeof(v19) == "Color3" then
                local v20 = ColorSequenceKeypoint.new
                local v21 = #p16 == 1 and 0 or (v18 - 1) / (#p16 - 1)
                table.insert(v17, v20(v21, v19))
            else
                local v22 = ColorSequenceKeypoint.new
                local v23 = v19[1]
                local v24 = v19[2]
                table.insert(v17, v22(v23, v24))
            end
        end
        if #v17 == 1 then
            return ColorSequence.new(v17[1].Value)
        else
            return ColorSequence.new(v17)
        end
    end
end
function v_u_8.frameOf(p26) -- name: frameOf
    local v27 = (-p26.look):Cross(Vector3.new(0, 1, 0)).Unit
    return CFrame.fromMatrix(p26.origin, v27, Vector3.new(0, 1, 0))
end
local function v_u_32(p28, p29, p30) -- name: v
    local v31 = -p29
    return Vector3.new(p28, p30, v31)
end
local function v_u_243(p33, p34) -- name: build
    -- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_32, (copy) v_u_5, (copy) v_u_6, (copy) v_u_15, (copy) v_u_25, (copy) v_u_7
    local v35 = v_u_4.take(p33)
    if not (v35 and v_u_4.ready(p33)) then
        return nil
    end
    local v_u_36 = v_u_2:FindFirstChild("Assets")
    if v_u_36 then
        v_u_36 = v_u_36:FindFirstChild("GoalAnims")
    end
    local v_u_37 = Instance.new("Model")
    v_u_37.Name = ("GoalAnim_%*"):format(p33)
    local v_u_38 = {
        ["cf"] = CFrame.new()
    }
    local v_u_39 = {
        ["parts"] = {},
        ["cfs"] = {}
    }
    local v_u_40 = {}
    local v_u_41 = {}
    local v_u_42 = {}
    local v_u_43 = Random.new(#p33 * 7919 + string.byte(p33, 1))
    local v_u_44 = {}
    local v_u_45 = {
        ["n"] = 0
    }
    local v60 = {
        ["opts"] = p34 or {},
        ["rand"] = function(p46, p47) -- name: rand
            -- upvalues: (copy) v_u_43
            return p46 + (p47 - p46) * v_u_43:NextNumber()
        end,
        ["v"] = v_u_32,
        ["place"] = function(p48, p49, p50, p51, p52, p53) -- name: place
            local v54 = CFrame.new
            local v55 = -p49
            local v56 = v54((Vector3.new(p48, p50, v55)))
            if p53 and p53 ~= 0 then
                v56 = v56 * CFrame.Angles(0, math.rad(p53), 0)
            end
            if p52 and p52 ~= 0 then
                v56 = v56 * CFrame.Angles(0, 0, -math.rad(p52))
            end
            if p51 and p51 ~= 0 then
                v56 = v56 * CFrame.Angles(math.rad(p51), 0, 0)
            end
            return v56
        end,
        ["when"] = function(p57, p58) -- name: when
            -- upvalues: (copy) v_u_40
            local v59 = v_u_40
            table.insert(v59, {
                ["at"] = p57,
                ["fn"] = p58
            })
        end
    }
    local function v_u_94(p_u_61, p_u_62, p_u_63, p_u_64) -- name: piece
        -- upvalues: (copy) v_u_38, (copy) v_u_39, (copy) v_u_41
        local v_u_92 = {
            ["shown"] = false,
            ["last"] = nil,
            ["last"] = {},
            ["set"] = function(_, p65, p66) -- name: set
                -- upvalues: (copy) v_u_92, (ref) v_u_38, (copy) p_u_61, (copy) p_u_62, (ref) v_u_39, (copy) p_u_63, (copy) p_u_64
                if typeof(p66) == "Vector3" then
                    if not v_u_92.raw then
                        local v67 = p66.X
                        local v68 = math.abs(v67)
                        local v69 = p66.Z
                        local v70 = math.abs(v69)
                        local v71 = p66.Y
                        local v72 = math.abs(v71)
                        p66 = Vector3.new(v68, v70, v72)
                    end
                else
                    p66 = type(p66) ~= "number" and Vector3.new(1, 1, 1) or Vector3.new(1, 1, 1) * p66
                end
                local v73 = v_u_38.cf * p65
                for v74, v75 in p_u_61 do
                    local v76 = p_u_62[v74] * p66
                    if v_u_92.last[v74] ~= v76 then
                        v_u_92.last[v74] = v76
                        local v77 = v76.X
                        local v78 = math.max(v77, 0.01)
                        local v79 = v76.Y
                        local v80 = math.max(v79, 0.01)
                        local v81 = v76.Z
                        local v82 = math.max(v81, 0.01)
                        v75.Size = Vector3.new(v78, v80, v82)
                    end
                    local v83 = v_u_39.parts
                    table.insert(v83, v75)
                    local v84 = v_u_39.cfs
                    local v85 = p_u_63
                    table.insert(v84, v85(v73, v74, p66))
                end
                if not v_u_92.shown then
                    v_u_92.shown = true
                    for v86, v87 in p_u_61 do
                        v87.Transparency = p_u_64[v86]
                    end
                end
            end,
            ["hide"] = function(_) -- name: hide
                -- upvalues: (copy) v_u_92, (copy) p_u_61
                if v_u_92.shown then
                    v_u_92.shown = false
                    for _, v88 in p_u_61 do
                        v88.Transparency = 1
                    end
                end
            end,
            ["fade"] = function(_, p89) -- name: fade
                -- upvalues: (copy) v_u_92, (copy) p_u_61, (copy) p_u_64
                if v_u_92.shown then
                    for v90, v91 in p_u_61 do
                        v91.Transparency = p_u_64[v90] + (1 - p_u_64[v90]) * math.clamp(p89, 0, 1)
                    end
                end
            end,
            ["inst"] = p_u_61[1]
        }
        local v93 = v_u_41
        table.insert(v93, function()
            -- upvalues: (copy) v_u_92
            v_u_92:hide()
        end)
        return v_u_92
    end
    function v60.part(p95) -- name: part
        -- upvalues: (copy) v_u_36, (copy) v_u_37, (copy) v_u_94
        local v_u_96 = Vector3.new(0, 0, 0)
        local v97, v98
        if p95.mesh then
            local v99 = v_u_36
            if v99 then
                v99 = v_u_36:FindFirstChild(p95.mesh)
            end
            local v100
            if v99 then
                v100 = v99:IsA("BasePart")
            else
                v100 = v99
            end
            local v101 = ("GoalAnim: Assets.GoalAnims.%* is missing"):format(p95.mesh)
            assert(v100, v101)
            v97 = v99:Clone()
            if p95.size then
                local v102 = p95.size
                local v103 = v102.X
                local v104 = math.abs(v103)
                local v105 = v102.Z
                local v106 = math.abs(v105)
                local v107 = v102.Y
                local v108 = math.abs(v107)
                v98 = Vector3.new(v104, v106, v108)
            else
                v98 = v99.Size
            end
            local v109 = v99:GetAttribute("Centre")
            if typeof(v109) == "Vector3" then
                v_u_96 = v109 * v98 / v99.Size
            end
        else
            if p95.shape == "Wedge" then
                v97 = Instance.new("WedgePart")
            elseif p95.shape == "Ellipsoid" then
                v97 = Instance.new("Part")
                local v110 = Instance.new("SpecialMesh")
                v110.MeshType = Enum.MeshType.Sphere
                v110.Parent = v97
            else
                v97 = Instance.new("Part")
                v97.Shape = Enum.PartType[p95.shape or "Block"]
            end
            local v111 = p95.size or Vector3.new(1, 1, 1)
            local v112 = v111.X
            local v113 = math.abs(v112)
            local v114 = v111.Z
            local v115 = math.abs(v114)
            local v116 = v111.Y
            local v117 = math.abs(v116)
            v98 = Vector3.new(v113, v115, v117)
        end
        v97.Anchored = true
        v97.CanCollide = false
        v97.CanQuery = false
        v97.CanTouch = false
        v97.CastShadow = false
        v97.Massless = true
        if v97:IsA("Part") then
            v97.TopSurface = Enum.SurfaceType.Smooth
            v97.BottomSurface = Enum.SurfaceType.Smooth
        end
        if p95.colour then
            v97.Color = p95.colour
        end
        v97.Reflectance = p95.reflect or 0
        v97.Material = Enum.Material[p95.material or "SmoothPlastic"]
        v97.Transparency = 1
        v97.Parent = v_u_37
        local v120 = v_u_94({ v97 }, { p95.raw and Vector3.new(1, 1, 1) or v98 }, function(p118, _, p119)
            -- upvalues: (ref) v_u_96
            if v_u_96 == Vector3.new(0, 0, 0) then
                return p118
            else
                return p118 * CFrame.new(v_u_96 * p119)
            end
        end, { p95.alpha or 0 })
        v120.raw = p95.raw == true
        return v120
    end
    function v60.glove(p121) -- name: glove
        -- upvalues: (ref) v_u_5, (copy) v_u_37, (copy) v_u_94, (ref) v_u_6
        local v122 = {}
        local v123 = {}
        local v_u_124 = {}
        local v125 = {}
        for _, v126 in v_u_5.glovePieces(p121.id or "", p121.side or "Right", p121.fallback) do
            local v127 = v126.src:Clone()
            for _, v128 in v127:GetChildren() do
                if not (v128:IsA("WeldConstraint") or v128:IsA("Weld")) then
                    continue
                end
                v128:Destroy()
            end
            v127.Anchored = true
            v127.CanCollide = false
            v127.CanQuery = false
            v127.CanTouch = false
            v127.CastShadow = false
            v127.Massless = true
            if v127:IsA("Part") then
                v127.TopSurface = Enum.SurfaceType.Smooth
                v127.BottomSurface = Enum.SurfaceType.Smooth
            end
            if v126.colour then
                v127.Color = v126.colour
                local v129 = v127:FindFirstChildOfClass("SurfaceAppearance")
                if v129 then
                    v129.Color = v126.colour
                end
            end
            v127.Transparency = 1
            v127.Parent = v_u_37
            table.insert(v122, v127)
            local v130 = v126.src.Size
            table.insert(v123, v130)
            local v131 = v126.src.PivotOffset
            table.insert(v_u_124, v131)
            table.insert(v125, 0)
        end
        local v_u_132 = 1
        local v_u_135 = v_u_94(v122, v123, function(p133, p134)
            -- upvalues: (ref) v_u_6, (copy) v_u_124, (ref) v_u_132
            return v_u_6.glovePiece(p133, v_u_124[p134], v_u_132)
        end, v125)
        local v_u_136 = v_u_135.set
        function v_u_135.set(_, p137, p138) -- name: set
            -- upvalues: (ref) v_u_132, (copy) v_u_136, (copy) v_u_135
            v_u_132 = p138
            v_u_136(v_u_135, p137, p138)
        end
        v_u_135.empty = #v122 == 0
        return v_u_135
    end
    function v60.soft(p139) -- name: soft
        -- upvalues: (copy) v_u_37, (ref) v_u_4, (ref) v_u_15, (ref) v_u_25, (ref) v_u_7, (copy) v_u_44, (copy) v_u_45, (copy) v_u_38, (copy) v_u_42
        local v_u_140 = Instance.new("Part")
        v_u_140.Name = "Soft"
        v_u_140.Size = Vector3.new(0.2, 0.2, 0.2)
        v_u_140.Anchored = true
        v_u_140.CanCollide = false
        v_u_140.CanQuery = false
        v_u_140.CanTouch = false
        v_u_140.CastShadow = false
        v_u_140.Massless = true
        if v_u_140:IsA("Part") then
            v_u_140.TopSurface = Enum.SurfaceType.Smooth
            v_u_140.BottomSurface = Enum.SurfaceType.Smooth
        end
        v_u_140.Transparency = 1
        v_u_140.Parent = v_u_37
        local v_u_141 = Instance.new("Attachment")
        v_u_141.Parent = v_u_140
        local v142 = Instance.new("ParticleEmitter")
        local v143 = p139.Image
        v142.Name = type(v143) ~= "string" and "Image" or p139.Image
        v142.Texture = ("rbxassetid://%*"):format((v_u_4.image(p139.Image)))
        v142.Rate = 0
        v142.Enabled = true
        v142.LockedToPart = false
        v142.EmissionDirection = Enum.NormalId.Top
        local v144 = p139.Life
        local v145
        if v144 == nil then
            v145 = NumberRange.new(0)
        else
            v145 = NumberRange.new(v144[1], v144[2] or v144[1])
        end
        v142.Lifetime = v145
        local v146 = p139.Speed
        local v147
        if v146 == nil then
            v147 = NumberRange.new(0)
        else
            v147 = NumberRange.new(v146[1], v146[2] or v146[1])
        end
        v142.Speed = v147
        v142.SpreadAngle = Vector2.new(p139.Spread or 0, p139.Spread or 0)
        v142.Drag = p139.Drag or 0
        local v148 = (p139.Rise or 0) - (p139.Gravity or 0)
        v142.Acceleration = Vector3.new(0, v148, 0)
        v142.Size = v_u_15(p139.Size or 1)
        v142.Transparency = v_u_15(p139.Tr or 0)
        v142.Color = v_u_25(p139.Tint)
        local v149 = p139.Rot or { 0 }
        local v150
        if v149 == nil then
            v150 = NumberRange.new(0)
        else
            v150 = NumberRange.new(v149[1], v149[2] or v149[1])
        end
        v142.Rotation = v150
        v142.RotSpeed = NumberRange.new(-(p139.Spin or 0), p139.Spin or 0)
        local v151
        if p139.Face == "along" then
            v151 = Enum.ParticleOrientation.VelocityParallel
        elseif p139.Face == "across" then
            v151 = Enum.ParticleOrientation.VelocityPerpendicular
        else
            v151 = Enum.ParticleOrientation.FacingCamera
        end
        v142.Orientation = v151
        v142.LightEmission = v_u_7.glow(p139.Glow, p139.Image)
        v142.LightInfluence = p139.Lit or 0
        v142.Brightness = v_u_7.bright(p139.Bright)
        v142.ZOffset = p139.Z or 0
        if p139.Sheet then
            v142.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
            v142.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
            v142.FlipbookStartRandom = false
        end
        v142.Parent = v_u_141
        local v152 = v_u_44
        table.insert(v152, v142)
        local v_u_153 = v142.Speed
        local v_u_154 = p139.Spread or 0
        local v_u_155 = {
            {
                ["at"] = v_u_141,
                ["e"] = v142
            }
        }
        local v_u_156 = -1
        local v_u_157 = 0
        local v182 = {
            ["emit"] = function(_, p158, p159, p160, p161, p162) -- name: emit
                -- upvalues: (ref) v_u_156, (ref) v_u_45, (ref) v_u_157, (copy) v_u_155, (copy) v_u_141, (copy) v_u_140, (ref) v_u_38, (copy) v_u_153, (copy) v_u_154
                if v_u_156 ~= v_u_45.n then
                    v_u_156 = v_u_45.n
                    v_u_157 = 0
                end
                v_u_157 = v_u_157 + 1
                local v163 = v_u_155[v_u_157]
                if not v163 then
                    local v164 = v_u_141:Clone()
                    v164.Parent = v_u_140
                    v163 = {
                        ["at"] = v164,
                        ["e"] = v164:FindFirstChildOfClass("ParticleEmitter")
                    }
                    v_u_155[v_u_157] = v163
                end
                local v165 = v_u_38.cf
                local v166 = p159.X
                local v167 = p159.Y
                local v168 = p159.Z
                local v169 = -v167
                local v170 = v165:PointToWorldSpace((Vector3.new(v166, v168, v169)))
                local v171
                if p160 and p160.Magnitude > 0.0001 then
                    local v172 = v_u_38.cf
                    local v173 = p160.X
                    local v174 = p160.Y
                    local v175 = p160.Z
                    local v176 = -v174
                    v171 = v172:VectorToWorldSpace((Vector3.new(v173, v175, v176))).Unit
                else
                    v171 = Vector3.new(0, 1, 0)
                end
                local v177 = v171.Y
                local v178 = math.abs(v177) >= 0.95 and Vector3.new(1, 0, 0) or (Vector3.new(0, 1, 0)):Cross(v171).Unit
                v163.at.WorldCFrame = CFrame.fromMatrix(v170, v178, v171)
                local v179 = v163.e
                local v180
                if p161 then
                    v180 = NumberRange.new(p161[1], p161[2] or p161[1])
                else
                    v180 = v_u_153
                end
                v179.Speed = v180
                local v181 = p162 or v_u_154
                v163.e.SpreadAngle = Vector2.new(v181, v181)
                v163.e:Emit(p158)
            end
        }
        local function v184() -- name: clear
            -- upvalues: (copy) v_u_155
            for _, v183 in v_u_155 do
                v183.e:Clear()
            end
        end
        v182.clear = v184
        local v185 = v_u_42
        table.insert(v185, v184)
        return v182
    end
    function v60.light(p186) -- name: light
        -- upvalues: (copy) v_u_37, (copy) v_u_39, (copy) v_u_38, (copy) v_u_41
        local v_u_187 = Instance.new("Part")
        v_u_187.Name = "Light"
        v_u_187.Size = Vector3.new(0.2, 0.2, 0.2)
        v_u_187.Anchored = true
        v_u_187.CanCollide = false
        v_u_187.CanQuery = false
        v_u_187.CanTouch = false
        v_u_187.CastShadow = false
        v_u_187.Massless = true
        if v_u_187:IsA("Part") then
            v_u_187.TopSurface = Enum.SurfaceType.Smooth
            v_u_187.BottomSurface = Enum.SurfaceType.Smooth
        end
        v_u_187.Transparency = 1
        v_u_187.Parent = v_u_37
        local v_u_188 = Instance.new("PointLight")
        v_u_188.Range = p186.Range or 12
        v_u_188.Color = p186.Colour or Color3.new(1, 1, 1)
        v_u_188.Brightness = 0
        v_u_188.Shadows = false
        v_u_188.Parent = v_u_187
        local v202 = {
            ["set"] = function(_, p189, p190, p191) -- name: set
                -- upvalues: (ref) v_u_39, (copy) v_u_187, (ref) v_u_38, (copy) v_u_188
                local v192 = v_u_39.parts
                local v193 = v_u_187
                table.insert(v192, v193)
                local v194 = v_u_39.cfs
                local v195 = v_u_38.cf
                local v196 = CFrame.new
                local v197 = p189.X
                local v198 = p189.Y
                local v199 = p189.Z
                local v200 = -v198
                local v201 = v195 * v196((Vector3.new(v197, v199, v200)))
                table.insert(v194, v201)
                v_u_188.Brightness = math.max(p190, 0)
                if p191 then
                    v_u_188.Color = p191
                end
            end,
            ["hide"] = function(_) -- name: hide
                -- upvalues: (copy) v_u_188
                v_u_188.Brightness = 0
            end
        }
        local v203 = v_u_41
        table.insert(v203, function()
            -- upvalues: (copy) v_u_188
            v_u_188.Brightness = 0
        end)
        return v202
    end
    function v60.beam(p_u_204) -- name: beam
        -- upvalues: (copy) v_u_37, (ref) v_u_4, (copy) v_u_44, (copy) v_u_38, (copy) v_u_41
        local v205 = Instance.new("Part")
        v205.Name = "BeamCarrier"
        v205.Size = Vector3.new(0.2, 0.2, 0.2)
        v205.Anchored = true
        v205.CanCollide = false
        v205.CanQuery = false
        v205.CanTouch = false
        v205.CastShadow = false
        v205.Massless = true
        if v205:IsA("Part") then
            v205.TopSurface = Enum.SurfaceType.Smooth
            v205.BottomSurface = Enum.SurfaceType.Smooth
        end
        v205.Transparency = 1
        v205.Parent = v_u_37
        local v_u_206 = Instance.new("Attachment")
        local v_u_207 = Instance.new("Attachment")
        v_u_206.Parent = v205
        v_u_207.Parent = v205
        local v_u_208 = Instance.new("Beam")
        v_u_208.Attachment0 = v_u_206
        v_u_208.Attachment1 = v_u_207
        v_u_208.FaceCamera = p_u_204.faceCamera ~= false
        local v209 = p_u_204.w0 or 1
        local v210 = p_u_204.w1 or 6
        v_u_208.Width0 = v209
        v_u_208.Width1 = v210
        v_u_208.Color = ColorSequence.new(p_u_204.colour or Color3.new(1, 1, 1))
        local function v_u_212(p211) -- name: fade
            -- upvalues: (copy) p_u_204
            if p_u_204.texture then
                return NumberSequence.new(p211)
            else
                return NumberSequence.new({ NumberSequenceKeypoint.new(0, p211), NumberSequenceKeypoint.new(0.8, p211 + (1 - p211) * 0.3), NumberSequenceKeypoint.new(1, 1) })
            end
        end
        local v213 = p_u_204.alpha or 0.5
        v_u_208.Transparency = v_u_212(v213)
        if p_u_204.texture then
            v_u_208.Texture = ("rbxassetid://%*"):format((v_u_4.image(p_u_204.texture)))
            v_u_208.TextureMode = Enum.TextureMode.Stretch
            v_u_208.TextureLength = 1
            local v214 = v_u_44
            table.insert(v214, v_u_208)
        end
        v_u_208.LightEmission = p_u_204.glow or 1
        v_u_208.LightInfluence = 0
        v_u_208.Segments = p_u_204.segments or 2
        v_u_208.Enabled = false
        v_u_208.Parent = v205
        local v_u_215 = {
            ["w0"] = v_u_208.Width0,
            ["w1"] = v_u_208.Width1,
            ["alpha"] = v213,
            ["texture"] = p_u_204.texture
        }
        local v231 = {
            ["set"] = function(_, p216, p217, p218) -- name: set
                -- upvalues: (copy) v_u_206, (ref) v_u_38, (copy) v_u_207, (copy) v_u_215, (copy) v_u_208, (copy) v_u_212, (ref) v_u_4
                local v219 = v_u_206
                local v220 = v_u_38.cf
                local v221 = p216.X
                local v222 = p216.Y
                local v223 = p216.Z
                local v224 = -v222
                v219.WorldPosition = v220:PointToWorldSpace((Vector3.new(v221, v223, v224)))
                local v225 = v_u_207
                local v226 = v_u_38.cf
                local v227 = p217.X
                local v228 = p217.Y
                local v229 = p217.Z
                local v230 = -v228
                v225.WorldPosition = v226:PointToWorldSpace((Vector3.new(v227, v229, v230)))
                if p218 then
                    if p218.w0 and p218.w0 ~= v_u_215.w0 then
                        v_u_215.w0 = p218.w0
                        v_u_208.Width0 = p218.w0
                    end
                    if p218.w1 and p218.w1 ~= v_u_215.w1 then
                        v_u_215.w1 = p218.w1
                        v_u_208.Width1 = p218.w1
                    end
                    if p218.alpha and p218.alpha ~= v_u_215.alpha then
                        v_u_215.alpha = p218.alpha
                        v_u_208.Transparency = v_u_212(p218.alpha)
                    end
                    if p218.texture and p218.texture ~= v_u_215.texture then
                        v_u_215.texture = p218.texture
                        v_u_208.Texture = ("rbxassetid://%*"):format((v_u_4.image(p218.texture)))
                    end
                end
                v_u_208.Enabled = true
            end,
            ["hide"] = function(_) -- name: hide
                -- upvalues: (copy) v_u_208
                v_u_208.Enabled = false
            end
        }
        local v232 = v_u_41
        table.insert(v232, function()
            -- upvalues: (copy) v_u_208
            v_u_208.Enabled = false
        end)
        return v231
    end
    local v233 = v35.build
    local v234, v_u_235 = pcall(v233, v60)
    if not v234 then
        warn((("GoalAnim: %* failed to build: %*"):format(p33, v_u_235)))
        v_u_37:Destroy()
        return nil
    end
    local v241 = {
        ["model"] = v_u_37,
        ["step"] = function(p236) -- name: step
            -- upvalues: (copy) v_u_45, (copy) v_u_235
            local v237 = v_u_45
            v237.n = v237.n + 1
            v_u_235(p236)
        end,
        ["whens"] = v_u_40,
        ["hideAll"] = function(p238) -- name: hideAll
            -- upvalues: (copy) v_u_41, (copy) v_u_42
            for _, v239 in v_u_41 do
                v239()
            end
            if p238 then
                for _, v240 in v_u_42 do
                    v240()
                end
            end
        end,
        ["frame"] = v_u_38,
        ["moves"] = v_u_39,
        ["images"] = v_u_44
    }
    v_u_37.Parent = workspace
    if #v_u_44 > 0 then
        task.spawn(function()
            -- upvalues: (copy) v_u_44
            local function v242()
                -- upvalues: (ref) v_u_44
                game:GetService("ContentProvider"):PreloadAsync(v_u_44)
            end
            pcall(v242)
        end)
    end
    return v241
end
local v_u_244 = {}
local v_u_245 = {}
local function v_u_254(p246, p247) -- name: get
    -- upvalues: (copy) v_u_244, (copy) v_u_243, (copy) v_u_245
    local v248
    if p246 == "bigglove" then
        v248 = ("%*:%*"):format(p246, p247 or "")
    else
        v248 = p246
    end
    local v249 = v_u_244[v248]
    if v249 and v249.model.Parent then
        return v249
    end
    local v250 = v_u_243(p246, {
        ["glove"] = p247
    })
    if v250 then
        v_u_244[v248] = v250
        if p246 == "bigglove" then
            local v251 = v_u_245
            table.insert(v251, v248)
            while #v_u_245 > 3 do
                local v252 = table.remove(v_u_245, 1)
                local v253 = v_u_244[v252]
                v_u_244[v252] = nil
                if not v253 then
                    continue
                end
                v253.model:Destroy()
            end
        end
    end
    return v250
end
local v_u_255 = {}
local v_u_256 = nil
local function v_u_266() -- name: frameStep
    -- upvalues: (copy) v_u_255, (copy) v_u_4, (ref) v_u_256
    local v257 = os.clock()
    for v258 = #v_u_255, 1, -1 do
        local v259 = v_u_255[v258]
        local v260 = v257 - v259.t0
        if v259.b.model.Parent then
            for v261, v262 in v259.b.whens do
                if v259.fired[v261] or v262.at > v260 then
                    continue
                end
                v259.fired[v261] = true
                task.spawn(v262.fn)
            end
            if v_u_4.End <= v260 then
                v259.b.hideAll()
                table.remove(v_u_255, v258)
            else
                v259.b.step(v260)
                local v263 = v259.b
                if #v263.moves.parts <= 0 then
                    break
                end
                workspace:BulkMoveTo(v263.moves.parts, v263.moves.cfs, Enum.BulkMoveMode.FireCFrameChanged)
                local v264 = v263.moves.parts
                table.clear(v264)
                local v265 = v263.moves.cfs
                table.clear(v265)
            end
        else
            table.remove(v_u_255, v258)
        end
    end
    if #v_u_255 == 0 and v_u_256 then
        v_u_256:Disconnect()
        v_u_256 = nil
    end
end
function v_u_8.can(p267) -- name: can
    -- upvalues: (copy) v_u_4
    local v268
    if v_u_4.take(p267) == nil then
        v268 = false
    else
        v268 = v_u_4.ready(p267)
    end
    return v268
end
function v_u_8.play(p269, p270, p271) -- name: play
    -- upvalues: (copy) v_u_254, (copy) v_u_255, (ref) v_u_256, (copy) v_u_1, (copy) v_u_266
    local v272 = v_u_254(p269, p271)
    if not v272 then
        return false
    end
    for v273 = #v_u_255, 1, -1 do
        if v_u_255[v273].b ~= v272 then
            continue
        end
        table.remove(v_u_255, v273)
    end
    v272.hideAll(true)
    v272.frame.cf = p270
    local v274 = v_u_255
    local v275 = {
        ["b"] = nil,
        ["t0"] = nil,
        ["fired"] = nil,
        ["done"] = false,
        ["b"] = v272,
        ["t0"] = os.clock(),
        ["fired"] = {}
    }
    table.insert(v274, v275)
    if not v_u_256 then
        v_u_256 = v_u_1.RenderStepped:Connect(v_u_266)
    end
    v_u_266()
    return true
end
function v_u_8.stop() -- name: stop
    -- upvalues: (copy) v_u_255
    for _, v276 in v_u_255 do
        v276.b.hideAll(true)
    end
    local v277 = v_u_255
    table.clear(v277)
end
function v_u_8.still(p278, p279, p280, p281) -- name: still
    -- upvalues: (copy) v_u_254, (copy) v_u_4
    local v282 = v_u_254(p278, p281)
    if not v282 then
        return nil
    end
    v282.hideAll(true)
    v282.frame.cf = p279
    if p280 < v_u_4.End then
        v282.step(p280)
        if #v282.moves.parts > 0 then
            workspace:BulkMoveTo(v282.moves.parts, v282.moves.cfs, Enum.BulkMoveMode.FireCFrameChanged)
            local v283 = v282.moves.parts
            table.clear(v283)
            local v284 = v282.moves.cfs
            table.clear(v284)
        end
    end
    return v282.model
end
function v_u_8.prepare(p285, p286) -- name: prepare
    -- upvalues: (copy) v_u_8, (copy) v_u_254
    if v_u_8.can(p285) then
        v_u_254(p285, p286)
    end
end
return v_u_8
