local v_u_1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("Players")
local v4 = v2:WaitForChild("Shared")
local v_u_5 = require(v4.Heat)
local v_u_6 = require(v4.BallPath)
local v_u_7 = require(v4.Looks)
local v_u_8 = require(v4.Config)
local v9 = require(v4.KeeperAnims)
local v_u_10 = require(script.Parent.State)
local v_u_11 = require(script.Parent.HitFx)
local v12 = {}
local v_u_13 = {}
local v_u_14 = {}
local function v_u_18(p15) -- name: goalOf
    -- upvalues: (copy) v_u_10
    local v16 = v_u_10.keepers[p15]
    if not v16 or (not v16.pitch or (not v16.seat or v16.seat == 0)) then
        return nil
    end
    local v17 = workspace:FindFirstChild("Map")
    if v17 then
        v17 = v17:FindFirstChild("Pitches")
    end
    if v17 then
        v17 = v17:FindFirstChild((("Pitch%*"):format(v16.pitch)))
    end
    if v17 then
        v17 = v17:FindFirstChild((("Goal%*"):format(v16.seat)))
    end
    return v17
end
local function v_u_24(p19) -- name: unlight
    -- upvalues: (copy) v_u_13, (copy) v_u_7
    local v20 = v_u_13[p19]
    if v20 then
        for v21, v22 in v20.parts do
            if not v22.Parent then
                continue
            end
            v22.Color = v20.colour[v21]
            v22.Material = v20.material[v21]
            local v23 = v20.looks[v22]
            if not v23 then
                continue
            end
            v23.Parent = v22
        end
        v20.goal:SetAttribute(v_u_7.LIT, nil)
        v_u_13[p19] = nil
    end
end
local function v_u_34(p25, p26) -- name: collect
    -- upvalues: (copy) v_u_7
    local v27 = {
        ["goal"] = p25,
        ["parts"] = {},
        ["colour"] = {},
        ["material"] = {},
        ["looks"] = {},
        ["heat"] = p26
    }
    for _, v28 in v_u_7.frameParts(p25) do
        local v29 = v27.parts
        table.insert(v29, v28)
        local v30 = v27.colour
        local v31 = v28.Color
        table.insert(v30, v31)
        local v32 = v27.material
        local v33 = v28.Material
        table.insert(v32, v33)
    end
    p25:SetAttribute(v_u_7.LIT, true)
    return v27
end
local function v_u_43(p35, p36) -- name: light
    -- upvalues: (copy) v_u_13, (copy) v_u_24, (copy) v_u_18, (copy) v_u_5, (copy) v_u_34
    local v37 = v_u_13[p35]
    if v37 and v37.heat == p36 then
        return
    else
        v_u_24(p35)
        local v38 = v_u_18(p35)
        if v38 then
            local v39 = v_u_5.colour(p36)
            local v40 = v_u_34(v38, p36)
            for _, v41 in v40.parts do
                local v42 = not v40.looks[v41] and v41:FindFirstChildOfClass("SurfaceAppearance")
                if v42 then
                    v40.looks[v41] = v42
                    v42.Parent = nil
                end
                v41.Color = v39
                v41.Material = Enum.Material.Neon
            end
            v_u_13[p35] = v40
        end
    end
end
local v_u_44 = {}
function v12.onCatch(p45) -- name: onCatch
    -- upvalues: (copy) v_u_44
    local v46 = v_u_44
    table.insert(v46, p45)
end
local function v_u_54(p47, p48, p49, p50) -- name: caught
    -- upvalues: (copy) v_u_6, (copy) v_u_11, (copy) v_u_44
    local v51 = v_u_6.positionAt(p47, p48)
    local v52 = {
        ["dir"] = v51 - v_u_6.positionAt(p47, p48 - 0.03)
    }
    v_u_11.play("catch", v51, p49, v52)
    for _, v53 in v_u_44 do
        task.spawn(v53, v51, p47, p49, p50, p48)
    end
end
local v_u_55 = {}
local v_u_56 = {}
local v_u_57 = {}
local v_u_58 = 0
local function v_u_80() -- name: holdStep
    -- upvalues: (ref) v_u_58, (copy) v_u_55, (copy) v_u_10, (copy) v_u_56, (copy) v_u_57, (copy) v_u_54, (copy) v_u_6, (copy) v_u_5, (copy) v_u_13, (copy) v_u_14, (copy) v_u_24, (copy) v_u_43
    local v59 = workspace:GetServerTimeNow()
    v_u_58 = v_u_58 + 1
    if v_u_58 > 600 then
        v_u_58 = 0
        for v60 in v_u_55 do
            if v_u_10.balls[v60] then
                continue
            end
            v_u_55[v60] = nil
        end
        for v61 in v_u_56 do
            if v_u_10.balls[v61] then
                continue
            end
            v_u_56[v61] = nil
        end
    end
    local v62 = v_u_57
    table.clear(v62)
    for _, v63 in v_u_10.balls do
        local v64 = v63.plan
        if v63.phase == "flight" and (v64 and v63.planKind == "kick") then
            local v65 = v_u_55[v63.id]
            if v65 and v65.plan == v64 then
                local v66 = v63.target
                local v67 = v63.heat
                v65.target = v66
                v65.heat = v67
            else
                v_u_55[v63.id] = {
                    ["plan"] = v64,
                    ["target"] = v63.target,
                    ["heat"] = v63.heat
                }
            end
            if not v_u_10.caught[v64.id] or (v_u_56[v63.id] == v64.id or not v_u_10.isMyMatch(v63.match)) then
                continue
            end
            v_u_56[v63.id] = v64.id
            local v68 = v_u_54
            local v69 = v_u_6.arrival
            v68(v64, math.min(v59, v69(v64)), v_u_5.afterCatch(v63.heat, false), v_u_10.myId)
        elseif v63.phase == "hold" or v63.phase == "windup" then
            v_u_57[v63.holder] = v63.heat
            local v70 = v_u_55[v63.id]
            local v71 = v70 and (v70.target ~= v63.holder and v63.saved)
            if v71 then
                v71 = v_u_10.sameGoal(v70.target, v63.holder)
            end
            if v70 and (v71 and (v_u_56[v63.id] ~= v70.plan.id and v_u_10.isMyMatch(v63.match))) then
                v_u_56[v63.id] = v70.plan.id
                local v72 = v_u_54
                local v73 = v70.plan
                local v74 = v63.touchAt or v63.holdStart
                local v75 = v_u_6.arrival
                local v76 = v70.plan
                v72(v73, math.min(v74, v75(v76)), v63.heat, v63.holder)
            end
            v_u_55[v63.id] = nil
        else
            v_u_55[v63.id] = nil
        end
    end
    for v77 in v_u_13 do
        if not v_u_10.isMine(v77) and (v_u_57[v77] or v_u_14[v77]) then
            continue
        end
        v_u_24(v77)
    end
    for v78, v79 in v_u_57 do
        if v_u_14[v78] or v_u_10.isMine(v78) then
            continue
        end
        v_u_43(v78, v79)
    end
end
function v12.lightFrame(p81, p82, p83, p84) -- name: lightFrame
    -- upvalues: (copy) v_u_14
    local v85 = workspace:GetServerTimeNow()
    v_u_14[p81] = {
        ["colour"] = p82,
        ["at"] = p83,
        ["t0"] = v85,
        ["untilT"] = v85 + p84
    }
end
local v_u_86 = {}
local function v_u_110(p87, p88, p89) -- name: paintFlash
    -- upvalues: (copy) v_u_13, (copy) v_u_24, (copy) v_u_18, (copy) v_u_34
    local v90 = v_u_13[p87]
    if not v90 or v90.heat ~= -1 then
        v_u_24(p87)
        local v91 = v_u_18(p87)
        if not v91 then
            return
        end
        v90 = v_u_34(v91, -1)
        v_u_13[p87] = v90
    end
    for _, v92 in v90.parts do
        if not v92.Parent or v92.Material == Enum.Material.Neon and v92.Color == p88.colour then
            continue
        end
        local v93
        if p88.at then
            local v94 = v92.CFrame:PointToObjectSpace(p88.at)
            local v95 = v92.Size / 2
            local v96 = v94.X
            local v97 = -v95.X
            local v98 = v95.X
            local v99 = math.clamp(v96, v97, v98)
            local v100 = v94.Y
            local v101 = -v95.Y
            local v102 = v95.Y
            local v103 = math.clamp(v100, v101, v102)
            local v104 = v94.Z
            local v105 = -v95.Z
            local v106 = v95.Z
            local v107 = math.clamp(v104, v105, v106)
            v93 = (v94 - Vector3.new(v99, v103, v107)).Magnitude / 90
        else
            v93 = 0
        end
        if p88.t0 + v93 > p89 then
            continue
        end
        local v108 = p88.colour
        local v109 = not v90.looks[v92] and v92:FindFirstChildOfClass("SurfaceAppearance")
        if v109 then
            v90.looks[v92] = v109
            v109.Parent = nil
        end
        v92.Color = v108
        v92.Material = Enum.Material.Neon
    end
end
for v111, v112 in v9 do
    if type(v112) ~= "table" or not (v112.markers and (v112.markers.Landed and (string.match(v111, "^Dive") or (string.match(v111, "^CatchHang") or string.match(v111, "^CatchLow"))))) then
        continue
    end
    v_u_86[v112.assetId] = v112.markers.Landed
end
local v_u_113 = {}
local v_u_114 = {}
local v_u_115 = {}
local v_u_116 = 0
local function v_u_127() -- name: scanKeepers
    -- upvalues: (copy) v_u_113, (copy) v_u_114, (copy) v_u_115, (copy) v_u_10, (copy) v_u_3, (copy) v_u_86
    for v117 in v_u_113 do
        if v117:IsDescendantOf(game) then
            continue
        end
        v_u_113[v117] = nil
        v_u_114[v117] = nil
    end
    for v118 in v_u_115 do
        if v_u_10.keepers[v118] then
            continue
        end
        v_u_115[v118] = nil
    end
    for _, v119 in v_u_10.keepers do
        if not v_u_10.isMyMatch(v119.match) then
            continue
        end
        local v_u_120
        if v119.kind == "human" then
            v_u_120 = v119.userId
            if v_u_120 then
                v_u_120 = v_u_3:GetPlayerByUserId(v119.userId)
            end
            if v_u_120 then
                v_u_120 = v_u_120.Character
            end
        else
            v_u_120 = require(script.Parent.View).rigOf(v119.id)
        end
        local v_u_121
        if v_u_120 then
            v_u_121 = v_u_120:FindFirstChildOfClass("Humanoid")
        else
            v_u_121 = v_u_120
        end
        if v_u_121 then
            v_u_121 = v_u_121:FindFirstChildOfClass("Animator")
        end
        if v_u_120 then
            v_u_120 = v_u_120:FindFirstChild("HumanoidRootPart")
        end
        if not (v_u_121 and (v_u_120 and v_u_120:IsA("BasePart"))) then
            continue
        end
        if v_u_113[v_u_121] == nil then
            local v_u_122 = v119.id
            v_u_113[v_u_121] = v_u_122
            v_u_121.AnimationPlayed:Connect(function(p123)
                -- upvalues: (ref) v_u_86, (ref) v_u_114, (copy) v_u_121, (ref) v_u_113, (copy) v_u_122, (copy) v_u_120
                local v124 = p123.Animation
                if v124 then
                    v124 = v_u_86[v124.AnimationId]
                end
                if v124 and p123.Speed > 0 then
                    local v125 = v124 - p123.TimePosition
                    local v126 = math.max(v125, 0) / p123.Speed
                    v_u_114[v_u_121] = {
                        ["at"] = os.clock() + v126,
                        ["id"] = v_u_113[v_u_121] or v_u_122,
                        ["root"] = v_u_120
                    }
                end
            end)
        else
            v_u_113[v_u_121] = v119.id
        end
    end
end
local function v_u_138() -- name: landStep
    -- upvalues: (ref) v_u_116, (copy) v_u_127, (copy) v_u_114, (copy) v_u_10, (copy) v_u_115, (copy) v_u_8, (copy) v_u_11
    local v128 = os.clock()
    if v_u_116 <= v128 then
        v_u_116 = v128 + 0.5
        v_u_127()
    end
    for v129, v130 in v_u_114 do
        if v130.at > v128 then
            continue
        end
        v_u_114[v129] = nil
        local v131 = v_u_10.keepers[v130.id]
        local v132 = v_u_10.seatOf(v130.id)
        if not v131 or (not v132 or (not v130.root.Parent or (not v_u_10.isMyMatch(v131.match) or v128 - (v_u_115[v130.id] or (-1 / 0)) < v_u_8.RealHits.Dust.Again))) then
            continue
        end
        v_u_115[v130.id] = v128
        local v133 = v130.root.Position
        local v134 = v_u_11.play
        local v135 = v133.X
        local v136 = v132.origin.Y + 0.5
        local v137 = v133.Z
        v134("dust", Vector3.new(v135, v136, v137), 0)
    end
end
local function v_u_142() -- name: step
    -- upvalues: (copy) v_u_80, (copy) v_u_138, (copy) v_u_14, (copy) v_u_10, (copy) v_u_24, (copy) v_u_110
    v_u_80()
    v_u_138()
    local v139 = workspace:GetServerTimeNow()
    for v140, v141 in v_u_14 do
        if v141.untilT <= v139 or v_u_10.isMine(v140) then
            v_u_14[v140] = nil
            v_u_24(v140)
        else
            v_u_110(v140, v141, v139)
        end
    end
end
function v12.start() -- name: start
    -- upvalues: (copy) v_u_1, (copy) v_u_142, (copy) v_u_10, (ref) v_u_116
    v_u_1.Heartbeat:Connect(v_u_142)
    v_u_10.on("snapshot", function()
        -- upvalues: (ref) v_u_116
        v_u_116 = 0
    end)
end
return v12
