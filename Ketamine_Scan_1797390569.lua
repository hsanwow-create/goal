local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v2:WaitForChild("Shared")
local v_u_5 = require(v4.Config)
local v_u_6 = require(v4.BallPath)
local v_u_7 = require(v4.Heat)
local v_u_8 = require(v4.PowerList)
local v_u_9 = require(v4.Arena)
local v_u_10 = require(script.Parent.State)
local v11 = require(script.Parent.RealFx)
local v_u_12 = require(script.Parent.Sfx)
local v_u_13 = {}
local v_u_14 = v_u_5.PowerTakes
local v_u_15 = v1.LocalPlayer
local function v_u_16() -- name: now
    return workspace:GetServerTimeNow()
end
local v_u_17 = nil
local function v21(p18) -- name: folder
    -- upvalues: (ref) v_u_17
    local v19 = v_u_17
    if not v19 then
        v19 = Instance.new("Folder")
        v19.Name = "PowerTakes"
        v19.Parent = workspace
        v_u_17 = v19
    end
    local v20 = v19:FindFirstChild(p18)
    if not v20 then
        v20 = Instance.new("Folder")
        v20.Name = p18
        v20.Parent = v19
    end
    return v20
end
local v_u_22 = {
    ["Left"] = "LeftHand",
    ["Right"] = "RightHand"
}
local function v_u_26(p23) -- name: bare
    local v24 = p23:Clone()
    for _, v25 in v24:GetDescendants() do
        if not (v25:IsA("JointInstance") or (v25:IsA("Constraint") or (v25:IsA("WeldConstraint") or (v25:IsA("NoCollisionConstraint") or (v25:IsA("Attachment") or (v25:IsA("Script") or v25:IsA("LocalScript"))))))) then
            continue
        end
        v25:Destroy()
    end
    v24.Anchored = false
    v24.CanCollide = false
    v24.CanQuery = false
    v24.CanTouch = false
    v24.Massless = true
    v24.CastShadow = false
    v24.LocalTransparencyModifier = 0
    return v24
end
function v_u_13.gloveRig(p_u_27) -- name: gloveRig
    -- upvalues: (copy) v_u_22, (copy) v_u_26
    local v_u_28 = {}
    for v29, v30 in v_u_22 do
        local v31 = p_u_27:FindFirstChild(v30)
        if not (v31 and v31:IsA("BasePart")) then
            return nil
        end
        v_u_28[v29] = v31
    end
    local v_u_32 = p_u_27:FindFirstChild("Gloves")
    local v_u_33 = p_u_27:GetAttribute("Gloves")
    local v_u_34 = Instance.new("Folder")
    v_u_34.Name = "BigGloves"
    v_u_34.Archivable = false
    local v_u_35 = {}
    local v_u_36 = {}
    for v37, v38 in v_u_28 do
        local v39 = v38:FindFirstChild((("%*WristRigAttachment"):format(v37)))
        local v40
        if v39 and v39:IsA("Attachment") then
            v40 = v39.CFrame
        else
            v40 = CFrame.new(0, v38.Size.Y / 2, 0)
        end
        local v41 = v38.CFrame * v40
        local v42 = {}
        if v_u_32 then
            for _, v43 in v_u_32:GetChildren() do
                if not v43:IsA("BasePart") then
                    continue
                end
                local v44 = v43:FindFirstChildWhichIsA("WeldConstraint")
                if not v44 or v44.Part0 ~= v38 then
                    if v44 then
                        continue
                    end
                    local v45 = v43.Name
                    local v46 = -#v37
                    if string.sub(v45, v46) ~= v37 then
                        continue
                    end
                end
                table.insert(v42, v43)
            end
        end
        if #v42 == 0 then
            table.insert(v42, v38)
        end
        for _, v47 in v42 do
            local v48 = v_u_26(v47)
            v48.Name = ("Big%*"):format(v47.Name)
            local v49 = Instance.new("Weld")
            v49.Part0 = v38
            v49.Part1 = v48
            v49.Parent = v48
            local v50 = v41:ToObjectSpace(v47.CFrame)
            v49.C0 = v40 * v50
            v48.Parent = v_u_34
            local v51 = {
                ["part"] = v48,
                ["weld"] = v49,
                ["size"] = v47.Size,
                ["off"] = v50,
                ["base"] = v40
            }
            table.insert(v_u_35, v51)
            table.insert(v_u_36, v47)
        end
    end
    local v_u_52 = false
    return {
        ["set"] = function(_, p53) -- name: set
            -- upvalues: (ref) v_u_52, (copy) p_u_27, (copy) v_u_36, (copy) v_u_34, (copy) v_u_35
            local v54 = p53 > 1.001
            if v54 ~= v_u_52 then
                v_u_52 = v54
                local v55 = not v54
                if v55 then
                    local v56 = p_u_27:FindFirstChild("UpperTorso") or p_u_27:FindFirstChild("Head")
                    v55 = v56 ~= nil and v56:IsA("BasePart")
                    if v55 then
                        v55 = v56.LocalTransparencyModifier >= 0.99
                    end
                end
                for _, v57 in v_u_36 do
                    if not v57.Parent then
                        continue
                    end
                    v57.LocalTransparencyModifier = (v54 or v55) and 1 or 0
                    v57:SetAttribute("BigGlovesHid", v54 and true or nil)
                end
                local v58 = v_u_34
                local v59
                if v54 then
                    v59 = p_u_27
                else
                    v59 = nil
                end
                v58.Parent = v59
            end
            if v54 then
                for _, v60 in v_u_35 do
                    v60.part.Size = v60.size * p53
                    v60.weld.C0 = v60.base * (CFrame.new(v60.off.Position * p53) * v60.off.Rotation)
                end
            end
        end,
        ["pieces"] = function(_) -- name: pieces
            -- upvalues: (copy) v_u_35
            local v61 = {}
            for _, v62 in v_u_35 do
                local v63 = v62.part
                table.insert(v61, v63)
            end
            return v61
        end,
        ["hand"] = function(_, p64) -- name: hand
            -- upvalues: (copy) v_u_28
            return v_u_28[p64]
        end,
        ["wrist"] = function(_, p65) -- name: wrist
            -- upvalues: (copy) v_u_28
            local v66 = v_u_28[p65]
            if not v66 then
                return nil
            end
            local v67 = v66.CFrame
            local v68 = v66:FindFirstChild((("%*WristRigAttachment"):format(p65)))
            local v69
            if v68 and v68:IsA("Attachment") then
                v69 = v68.CFrame
            else
                v69 = CFrame.new(0, v66.Size.Y / 2, 0)
            end
            return v67 * v69
        end,
        ["alive"] = function(_) -- name: alive
            -- upvalues: (copy) p_u_27, (copy) v_u_32, (copy) v_u_33, (ref) v_u_22, (copy) v_u_28
            if not p_u_27.Parent or (p_u_27:FindFirstChild("Gloves") ~= v_u_32 or p_u_27:GetAttribute("Gloves") ~= v_u_33) then
                return false
            end
            for v70, v71 in v_u_22 do
                if p_u_27:FindFirstChild(v71) == v_u_28[v70] and v_u_28[v70].Parent then
                    continue
                end
                return false
            end
            return true
        end,
        ["destroy"] = function(_) -- name: destroy
            -- upvalues: (copy) v_u_36, (ref) v_u_52, (copy) p_u_27, (copy) v_u_34
            for _, v72 in v_u_36 do
                if not (v72.Parent and v_u_52) then
                    continue
                end
                local v73 = p_u_27:FindFirstChild("UpperTorso") or p_u_27:FindFirstChild("Head")
                local v74 = v73 ~= nil and v73:IsA("BasePart")
                if v74 then
                    v74 = v73.LocalTransparencyModifier >= 0.99
                end
                v72.LocalTransparencyModifier = v74 and 1 or 0
                v72:SetAttribute("BigGlovesHid", nil)
            end
            v_u_34:Destroy()
        end
    }
end
local v_u_75 = {
    ["gloveRig"] = v_u_13.gloveRig,
    ["RealFx"] = v11,
    ["folder"] = v21,
    ["config"] = v_u_14
}
local v_u_76 = { "A" }
local v_u_77 = {}
local v_u_78 = {}
local function v_u_89(p79) -- name: takeOf
    -- upvalues: (copy) v_u_77, (copy) v_u_75
    local v80 = v_u_77[p79]
    if v80 == nil then
        local v81 = script.Parent:FindFirstChild("PowerTake" .. p79)
        local v82 = require
        local v83
        v83, v80 = pcall(v82, v81)
        if v83 and type(v80) == "table" then
            local v84 = v80.start
            if type(v84) == "function" then
                local v85 = v80.start
                local v86 = v_u_75
                local v87, v88 = pcall(v85, v86)
                if not v87 then
                    warn((("PowerTakes: take %* start: %*"):format(p79, v88)))
                end
            end
        else
            warn((("PowerTakes: take %* didn\'t load: %*"):format(p79, v80)))
            v80 = false
        end
        v_u_77[p79] = v80
    end
    return v80 or nil
end
function v_u_13.which() -- name: which
    -- upvalues: (copy) v_u_5, (copy) v_u_76
    if v_u_5.Powers.On and v_u_5.Powers.Pool.On then
        return v_u_76[1]
    else
        return nil
    end
end
local v_u_90 = nil
function v_u_13.on() -- name: on
    -- upvalues: (copy) v_u_13, (copy) v_u_89
    local v91 = v_u_13.which()
    local v92
    if v91 then
        v92 = v_u_89(v91)
    else
        v92 = nil
    end
    return v92 ~= nil
end
local function v_u_98(p93, p94, ...) -- name: call
    -- upvalues: (copy) v_u_78, (copy) v_u_13
    if p93 then
        p93 = p93[p94]
    end
    if type(p93) ~= "function" then
        return nil
    end
    local v95, v96 = pcall(p93, ...)
    if v95 then
        return v96
    end
    local v97 = ("%*: %*"):format(p94, v96)
    if not v_u_78[v97] then
        v_u_78[v97] = true
        warn((("PowerTakes: %*.%*"):format(v_u_13.which() or "?", v97)))
    end
    return nil
end
local v_u_99 = setmetatable({}, {
    ["__mode"] = "k"
})
function v_u_13.ball(p100, p101, p102, p103) -- name: ball
    -- upvalues: (copy) v_u_13, (copy) v_u_89, (copy) v_u_10, (copy) v_u_99, (copy) v_u_98, (copy) v_u_6
    local v104 = v_u_13.which()
    local v105
    if v104 then
        v105 = v_u_89(v104)
    else
        v105 = nil
    end
    local v106 = p101.plan
    if v105 then
        local v107 = p101.plan
        local v108
        if v107 == nil or (v107.swing == nil or p101.planKind ~= "kick") then
            v108 = false
        else
            v108 = (p101.phase == "flight" or p101.phase == "scored") and true or p101.phase == "missed"
        end
        if v108 and not v_u_10.caught[v106.id] then
            v_u_99[p100] = v106.id
            local v109 = v_u_98
            local v110 = "curve"
            local v111 = {
                ["plan"] = v106,
                ["heat"] = p101.heat,
                ["pos"] = p102,
                ["t"] = p103,
                ["phase"] = p101.phase,
                ["atMe"] = v_u_10.onMySide(p101.target)
            }
            local v112
            if p101.shooter == nil then
                v112 = false
            else
                v112 = v_u_10.isMine(p101.shooter)
            end
            v111.mine = v112
            v111.left = v_u_6.leftAt(v106) <= p103
            return v109(v105, v110, p100, v111)
        end
    end
    if v_u_99[p100] then
        v_u_99[p100] = nil
        v_u_98(v105, "curveEnd", p100)
    end
    return nil
end
function v_u_13.ballGone(p113) -- name: ballGone
    -- upvalues: (copy) v_u_99, (copy) v_u_98, (copy) v_u_13, (copy) v_u_89
    if v_u_99[p113] then
        v_u_99[p113] = nil
        local v114 = v_u_98
        local v115 = v_u_13.which()
        local v116
        if v115 then
            v116 = v_u_89(v115)
        else
            v116 = nil
        end
        v114(v116, "curveEnd", p113)
    end
end
local function v_u_130(p117, p118) -- name: strike
    -- upvalues: (copy) v_u_13, (copy) v_u_89, (copy) v_u_10, (copy) v_u_6, (copy) v_u_98
    local v119 = p117.plan
    local v120 = v_u_13.which()
    local v121
    if v120 then
        v121 = v_u_89(v120)
    else
        v121 = nil
    end
    if v121 and (v119 and (v119.swing and v_u_10.isMyMatch(p118))) then
        local v122 = v_u_6.positionAt(v119, v119.t0)
        local v123 = v_u_6.positionAt(v119, v119.t0 + 0.06) - v122
        local v124 = v119.t0 - workspace:GetServerTimeNow()
        local v_u_125 = {
            ["at"] = v122,
            ["dir"] = v123.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v123.Unit,
            ["heat"] = p117.heat or 0,
            ["plan"] = v119,
            ["shooter"] = p117.shooter
        }
        local v126
        if p117.shooter == nil then
            v126 = false
        else
            v126 = v_u_10.isMine(p117.shooter)
        end
        v_u_125.mine = v126
        v_u_125.atMe = v_u_10.onMySide(p117.target)
        if v124 > 0.01 then
            task.delay(v124, function()
                -- upvalues: (ref) v_u_98, (ref) v_u_13, (ref) v_u_89, (copy) v_u_125
                local v127 = v_u_98
                local v128 = v_u_13.which()
                local v129
                if v128 then
                    v129 = v_u_89(v128)
                else
                    v129 = nil
                end
                v127(v129, "curveStrike", v_u_125)
            end)
        else
            v_u_98(v121, "curveStrike", v_u_125)
        end
    else
        return
    end
end
local function v_u_139(p131, p132) -- name: goal
    -- upvalues: (copy) v_u_13, (copy) v_u_89, (copy) v_u_10, (copy) v_u_6, (copy) v_u_98
    local v133 = v_u_13.which()
    local v134
    if v133 then
        v134 = v_u_89(v133)
    else
        v134 = nil
    end
    local v135 = v_u_10.balls[p131.ball]
    local v136
    if v135 then
        v136 = v135.plan
    else
        v136 = v135
    end
    if v134 and (v136 and (v136.swing and v_u_10.isMyMatch(p132))) then
        local v137 = v_u_6.arrival(v136)
        local v138 = v136.to - v_u_6.positionAt(v136, v137 - 0.05)
        v_u_98(v134, "curveHit", {
            ["kind"] = "net",
            ["at"] = nil,
            ["dir"] = nil,
            ["heat"] = nil,
            ["plan"] = nil,
            ["keeper"] = nil,
            ["atMe"] = nil,
            ["at"] = v136.to,
            ["dir"] = v138.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v138.Unit,
            ["heat"] = v135.heat,
            ["plan"] = v136,
            ["keeper"] = p131.conceder,
            ["atMe"] = v_u_10.onMySide(p131.conceder)
        })
    end
end
local function v_u_158(p140, p141, p142, p143, p144) -- name: caught
    -- upvalues: (copy) v_u_13, (copy) v_u_89, (copy) v_u_10, (copy) v_u_6, (copy) v_u_98, (copy) v_u_8, (copy) v_u_12
    local v145 = v_u_13.which()
    local v146
    if v145 then
        v146 = v_u_89(v145)
    else
        v146 = nil
    end
    if v146 and p141 then
        local v147 = v_u_10.volleyMet
        if not v147 or v147.id ~= p141.id then
            local v148 = p144 or workspace:GetServerTimeNow()
            local v149 = v_u_6.arrival
            local v150 = math.min(v148, v149(p141))
            local v151 = p140 - v_u_6.positionAt(p141, v150 - 0.05)
            local v152 = v151.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or v151.Unit
            if p141.swing then
                local v153 = v_u_98
                local v154 = "curveHit"
                local v155 = {
                    ["kind"] = "gloves",
                    ["at"] = nil,
                    ["dir"] = nil,
                    ["heat"] = nil,
                    ["plan"] = nil,
                    ["keeper"] = nil,
                    ["atMe"] = nil,
                    ["t"] = nil,
                    ["at"] = p140,
                    ["dir"] = v152,
                    ["heat"] = p142,
                    ["plan"] = p141,
                    ["keeper"] = p143
                }
                local v156
                if p143 == nil then
                    v156 = false
                else
                    v156 = v_u_10.onMySide(p143)
                end
                v155.atMe = v156
                v155.t = v150
                v153(v146, v154, v155)
            end
            local v157
            if p143 then
                v157 = v_u_10.saveShownAt(p143, v150)
            else
                v157 = p143
            end
            if v157 then
                v157 = v_u_8.get(v157)
            end
            if p143 and (v157 and v157.verbs.reach) then
                v_u_12.play("glovesCatch")
                v_u_98(v146, "glovesSave", {
                    ["keeper"] = p143,
                    ["at"] = p140,
                    ["dir"] = v152,
                    ["heat"] = p142,
                    ["model"] = require(script.Parent.View).keeperModel(p143),
                    ["mine"] = v_u_10.isMine(p143)
                })
            end
        end
    else
        return
    end
end
local v_u_159 = {}
local v_u_160 = {}
local v_u_161 = v_u_5.PowerTakes.A.Gloves
local function v_u_167(p162, p163, p164, p165) -- name: glovesSounds
    -- upvalues: (copy) v_u_160, (copy) v_u_161, (copy) v_u_12
    local v166 = v_u_160[p162]
    if not v166 or v166.from ~= p163 then
        v166 = {
            ["from"] = nil,
            ["down"] = false,
            ["from"] = p163
        }
        v_u_160[p162] = v166
        if p165 <= p163 + v_u_161.Grow + v_u_161.Settle + 0.4 then
            v_u_12.play("glovesUp")
        end
    end
    if not v166.down and p164 - v_u_161.Shrink <= p165 then
        v166.down = true
        if p165 <= p164 then
            v_u_12.play("glovesDown")
        end
    end
end
local function v_u_181(p168) -- name: glovesStep
    -- upvalues: (copy) v_u_13, (copy) v_u_89, (copy) v_u_10, (copy) v_u_8, (copy) v_u_14, (copy) v_u_159, (copy) v_u_167, (copy) v_u_98, (copy) v_u_160, (ref) v_u_90
    local v169 = v_u_13.which()
    local v170
    if v169 then
        v170 = v_u_89(v169)
    else
        v170 = nil
    end
    local v171 = workspace:GetServerTimeNow()
    local v172 = {}
    if v170 then
        for _, v173 in v_u_10.ring do
            local v174 = v_u_10.saveShowOf(v173)
            local v175
            if type(v174) == "table" then
                v175 = v_u_8.get(v174.id)
            else
                v175 = nil
            end
            if not v175 or (not v175.verbs.reach or (v174.from - 0.05 > v171 or v171 > v174.to + v_u_14.Linger)) then
                continue
            end
            local v176 = require(script.Parent.View).keeperModel(v173)
            if not v176 then
                continue
            end
            v172[v173] = true
            v_u_159[v173] = true
            v_u_167(v173, v174.from, v174.to, v171)
            v_u_98(v170, "gloves", v173, v176, {
                ["from"] = v174.from,
                ["to"] = v174.to,
                ["t"] = v171,
                ["dt"] = p168,
                ["mine"] = v_u_10.isMine(v173),
                ["colour"] = v175.colour,
                ["power"] = v175.id
            })
        end
    end
    for v177 in v_u_160 do
        if v172[v177] then
            continue
        end
        v_u_160[v177] = nil
    end
    for v178 in v_u_159 do
        if v172[v178] then
            continue
        end
        v_u_159[v178] = nil
        local v179 = v_u_98
        local v180 = not v170 and v_u_90
        if v180 then
            v180 = v_u_89(v_u_90)
        end
        v179(v180, "glovesOff", v178)
    end
end
local function v_u_188() -- name: switched
    -- upvalues: (copy) v_u_13, (ref) v_u_90, (copy) v_u_89, (copy) v_u_159, (copy) v_u_98, (copy) v_u_99
    local v182 = v_u_13.which()
    if v182 ~= v_u_90 then
        local v183 = v_u_90
        if v183 then
            v183 = v_u_89(v_u_90)
        end
        if v183 then
            for v184 in v_u_159 do
                v_u_98(v183, "glovesOff", v184)
            end
            local v185 = v_u_159
            table.clear(v185)
            for v186 in v_u_99 do
                v_u_98(v183, "curveEnd", v186)
            end
            local v187 = v_u_99
            table.clear(v187)
            v_u_98(v183, "clear")
        end
        v_u_90 = v182
    end
end
local v_u_189 = 0
local v_u_190 = false
function v_u_13.previewing() -- name: previewing
    -- upvalues: (ref) v_u_190, (copy) v_u_15
    return v_u_190 or v_u_15:GetAttribute("FxQuiet") == true
end
local v_u_191 = nil
local function v_u_199(p192, p193) -- name: fixedShot
    -- upvalues: (ref) v_u_191
    if (p192 == "side" or p192 == "kick") and p193 then
        local v194 = require(script.Parent.Camera)
        local v195 = p193.look
        local v196 = p193.right
        local v197 = p193.origin + v195 * 5 + Vector3.new(0, 2.2, 0)
        local v198 = p193.origin + v196 * 15 + v195 * 11 + Vector3.new(0, 4.5, 0)
        v_u_191 = {
            ["cframe"] = nil,
            ["fov"] = 50,
            ["cframe"] = CFrame.lookAt(v198, v197)
        }
        v194.override = v_u_191
    end
end
local function v_u_206(p200, p201, p202, p203) -- name: glovesFor
    -- upvalues: (copy) v_u_8, (copy) v_u_5, (copy) v_u_10
    local v204 = v_u_8.get("biggloves")
    local v205 = p203 or v_u_5.Powers.Pool.Save.On
    v_u_10._dev(p200, "saveOn", {
        ["keeper"] = nil,
        ["power"] = nil,
        ["from"] = nil,
        ["to"] = nil,
        ["preview"] = true,
        ["keeper"] = p201,
        ["power"] = v204.id,
        ["from"] = p202,
        ["to"] = p202 + v205
    }, true)
end
local function v_u_239(p207, p208, p209, p210, p211, p212) -- name: curveShot
    -- upvalues: (copy) v_u_14, (copy) v_u_10, (ref) v_u_189, (copy) v_u_5, (copy) v_u_9, (copy) v_u_8, (copy) v_u_6, (copy) v_u_7, (copy) v_u_139
    local v213 = v_u_14.Preview
    local v214 = v_u_10.seatOf(p208)
    local v215 = require(script.Parent.View).keeperModel(p208)
    if v215 then
        v215 = v215:FindFirstChild("HumanoidRootPart") or v215.PrimaryPart
    end
    local v216 = v_u_10.seatOf(p209)
    local v217 = require(script.Parent.View).keeperModel(p209)
    if v217 then
        v217 = v217:FindFirstChild("HumanoidRootPart") or v217.PrimaryPart
    end
    if not (v214 and (v216 and v215)) then
        return "no keepers on this pitch"
    end
    v_u_189 = v_u_189 + 1
    local v218 = -1000 - v_u_189
    local v219 = v_u_189 + 1073741824
    local v220 = v_u_5.Ball
    local v221, _, v222 = v_u_9.toLocal(v214, v215.Position)
    local v223 = v_u_9.toWorld(v214, v221 + v220.KickRight, v220.KickY, v222 + v220.KickForward)
    local v224
    if p212 == "save" then
        v224 = ((v217 and v217.Position or v216.origin) - v216.origin):Dot(v216.right)
    else
        local v225 = p211 % 2 == 0 and 1 or -1
        local v226 = v213.Wide
        local v227 = v216.goalHalfWidth - 1
        v224 = v225 * math.min(v226, v227)
    end
    local v228 = v216.origin + v216.right * v224
    local v229 = 0
    local v230
    if p212 == "save" then
        v230 = v213.SaveHigh
    else
        v230 = v213.High
    end
    local v231 = v228 + Vector3.new(v229, v230, 0)
    local v232 = workspace:GetServerTimeNow()
    v_u_10._dev(p207, "hold", {
        ["ball"] = nil,
        ["keeper"] = nil,
        ["heat"] = nil,
        ["t0"] = nil,
        ["clock"] = 0,
        ["ball"] = v218,
        ["keeper"] = p208,
        ["heat"] = p210,
        ["t0"] = v232
    })
    v_u_10._dev(p207, "windup", {
        ["ball"] = nil,
        ["keeper"] = nil,
        ["t0"] = nil,
        ["from"] = nil,
        ["target"] = nil,
        ["curve"] = "curve",
        ["ball"] = v218,
        ["keeper"] = p208,
        ["t0"] = v232,
        ["from"] = v223,
        ["target"] = p209
    }, true)
    task.wait(v_u_5.Shot.WindUp - v_u_5.Shot.Freeze)
    local v233, v234 = v_u_8.curveTimes("slow")
    local v235 = workspace:GetServerTimeNow() + v_u_5.Shot.Freeze
    local v236 = v_u_6.curve(v219, v223, v231, v235, v233, v234, p212 == "save" and "on" or "net", nil, v216.origin.Y, p211, v216.right, v216.origin, v216.goalHalfWidth)
    v_u_10._dev(p207, "kick", {
        ["ball"] = nil,
        ["plan"] = nil,
        ["shooter"] = nil,
        ["target"] = nil,
        ["heat"] = nil,
        ["power"] = 1,
        ["style"] = "power",
        ["powerId"] = "curve",
        ["ball"] = v218,
        ["plan"] = v236,
        ["shooter"] = p208,
        ["target"] = p209,
        ["heat"] = p210
    }, true)
    local v237 = task.wait
    local v238 = v_u_6.arrival(v236) - workspace:GetServerTimeNow()
    v237((math.max(v238, 0)))
    if p212 == "save" then
        v_u_10._dev(p207, "hold", {
            ["ball"] = nil,
            ["keeper"] = nil,
            ["heat"] = nil,
            ["t0"] = nil,
            ["clock"] = 0,
            ["ball"] = v218,
            ["keeper"] = p209,
            ["heat"] = v_u_7.afterCatch(p210, false),
            ["t0"] = v_u_6.arrival(v236)
        })
    else
        v_u_10._dev(p207, "goal", {
            ["ball"] = v218,
            ["conceder"] = p209
        })
        v_u_139({
            ["ball"] = v218,
            ["conceder"] = p209
        }, p207)
        v_u_10.balls[v218] = nil
    end
    task.wait(v213.After)
    v_u_10.balls[v218] = nil
    return nil
end
function v_u_13.preview(p_u_240, p241, p242, p_u_243) -- name: preview
    -- upvalues: (copy) v_u_10, (ref) v_u_190, (copy) v_u_7, (copy) v_u_14, (copy) v_u_199, (copy) v_u_239, (copy) v_u_5, (copy) v_u_8, (copy) v_u_206, (copy) v_u_16, (ref) v_u_191
    local v_u_244 = v_u_10.myKey
    if not v_u_244 or (v_u_10.role ~= "keeper" or v_u_10.myId == 0) then
        return "be in a match first (PLAY)"
    end
    if v_u_190 then
        return "a preview is still playing"
    end
    local v_u_245 = v_u_10.myId
    local v_u_246 = v_u_10.opponent()
    if v_u_246 == 0 then
        return "no other keeper on this pitch"
    end
    local v247 = p241 or 1
    local v_u_248 = v_u_7.cap()
    if v247 <= 1 then
        v_u_248 = 0
    elseif v247 == 2 then
        local v249 = v_u_248 / 2
        v_u_248 = math.floor(v249)
    end
    local v_u_250 = p242 or v_u_14.Preview.Seed
    v_u_190 = true
    local v251
    if p_u_240 == "out" or p_u_240 == "theirs" then
        v251 = v_u_246
    else
        v251 = v_u_245
    end
    if p_u_243 == "kick" then
        if p_u_240 == "in" or p_u_240 == "save" then
            v251 = v_u_246
        else
            v251 = v_u_245
        end
    end
    v_u_199(p_u_243, v_u_10.seatOf(v251))
    task.spawn(function()
        -- upvalues: (copy) p_u_240, (ref) v_u_239, (copy) v_u_244, (copy) v_u_246, (copy) v_u_245, (copy) v_u_248, (copy) v_u_250, (ref) v_u_5, (ref) v_u_8, (ref) v_u_10, (ref) v_u_206, (ref) v_u_16, (ref) v_u_14, (copy) p_u_243, (ref) v_u_191, (ref) v_u_190
        local function v260()
            -- upvalues: (ref) p_u_240, (ref) v_u_239, (ref) v_u_244, (ref) v_u_246, (ref) v_u_245, (ref) v_u_248, (ref) v_u_250, (ref) v_u_5, (ref) v_u_8, (ref) v_u_10, (ref) v_u_206, (ref) v_u_16, (ref) v_u_14
            if p_u_240 == "in" then
                v_u_239(v_u_244, v_u_246, v_u_245, v_u_248, v_u_250, "net")
                return
            elseif p_u_240 == "out" then
                v_u_239(v_u_244, v_u_245, v_u_246, v_u_248, v_u_250, "net")
                return
            elseif p_u_240 == "save" then
                local v252 = v_u_244
                local v253 = v_u_245
                local v254 = workspace:GetServerTimeNow() + v_u_5.Shot.WindUp
                local v255 = v_u_8.get("biggloves")
                v_u_10._dev(v252, "saveOn", {
                    ["keeper"] = nil,
                    ["power"] = nil,
                    ["from"] = nil,
                    ["to"] = nil,
                    ["preview"] = true,
                    ["keeper"] = v253,
                    ["power"] = v255.id,
                    ["from"] = v254,
                    ["to"] = v254 + 3.2
                }, true)
                v_u_239(v_u_244, v_u_246, v_u_245, v_u_248, v_u_250, "save")
                return
            elseif p_u_240 == "gloves" then
                v_u_206(v_u_244, v_u_245, v_u_16())
                task.wait(v_u_5.Powers.Pool.Save.On + v_u_14.Linger + 0.3)
            elseif p_u_240 == "theirs" then
                local v256 = v_u_244
                local v257 = v_u_246
                local v258 = workspace:GetServerTimeNow() + v_u_5.Shot.WindUp
                local v259 = v_u_8.get("biggloves")
                v_u_10._dev(v256, "saveOn", {
                    ["keeper"] = nil,
                    ["power"] = nil,
                    ["from"] = nil,
                    ["to"] = nil,
                    ["preview"] = true,
                    ["keeper"] = v257,
                    ["power"] = v259.id,
                    ["from"] = v258,
                    ["to"] = v258 + 3.2
                }, true)
                v_u_239(v_u_244, v_u_245, v_u_246, v_u_248, v_u_250, "save")
            end
        end
        local v261, v262 = pcall(v260)
        if not v261 then
            warn((("PowerTakes.preview %*: %*"):format(p_u_240, v262)))
        end
        if p_u_243 == "side" or p_u_243 == "kick" then
            local v263 = require(script.Parent.Camera)
            if v263.override == v_u_191 then
                v263.override = nil
            end
            v_u_191 = nil
        end
        v_u_190 = false
    end)
    return nil
end
function v_u_13.start() -- name: start
    -- upvalues: (copy) v_u_10, (copy) v_u_13, (copy) v_u_130, (copy) v_u_139, (copy) v_u_158, (copy) v_u_3, (copy) v_u_188, (copy) v_u_181, (copy) v_u_15, (copy) v_u_5
    v_u_10.quiet = v_u_13.previewing
    v_u_10.on("kick", v_u_130)
    v_u_10.on("goal", v_u_139)
    require(script.Parent.CatchFx).onCatch(v_u_158)
    v_u_3.RenderStepped:Connect(function(p264)
        -- upvalues: (ref) v_u_188, (ref) v_u_181
        v_u_188()
        v_u_181(p264)
    end)
    v_u_15:GetAttributeChangedSignal("FxPreview"):Connect(function()
        -- upvalues: (ref) v_u_15, (ref) v_u_13
        local v265 = v_u_15:GetAttribute("FxPreview")
        if type(v265) == "string" and v265 ~= "" then
            local v266, v267, v268, v269 = string.match(v265, "^(%a+):?(%d*):?(%d*):?(%a*)")
            if v266 then
                local v270 = v_u_13.preview
                local v271 = tonumber(v267)
                local v272 = tonumber(v268)
                if v269 == "" then
                    v269 = nil
                end
                local v273 = v270(v266, v271, v272, v269)
                if v273 then
                    warn((("PowerTakes.preview: %*"):format(v273)))
                end
            end
        end
    end)
    if v_u_5.Powers.On and v_u_5.Powers.Pool.On then
        local v_u_274 = require(script.Parent.Admin)
        for _, v_u_275 in {
            { "FX: CURVE AT YOU", "in" },
            { "FX: YOUR CURVE", "out" },
            { "FX: GLOVES SAVE", "save" },
            { "FX: GLOVES ON", "gloves" },
            { "FX: THEIR GLOVES", "theirs" }
        } do
            v_u_274.add("PREVIEWS", v_u_275[1], function()
                -- upvalues: (copy) v_u_274, (ref) v_u_13, (copy) v_u_275
                v_u_274.close()
                return v_u_13.preview(v_u_275[2], 2)
            end)
        end
    end
end
return v_u_13
