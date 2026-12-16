local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Arena)
local v_u_3 = require(script.Parent.StandInPlay)
local v_u_46 = {
    ["ACTS"] = {
        "rail",
        "wander",
        "look",
        "pace",
        "dance",
        "emote",
        "afk",
        "approach"
    },
    ["rng"] = function(p4) -- name: rng
        local v5 = math.floor(p4)
        local v_u_6 = math.abs(v5) % 2147483646 + 1
        return function()
            -- upvalues: (ref) v_u_6
            v_u_6 = v_u_6 * 48271 % 2147483647
            return (v_u_6 - 1) / 2147483646
        end
    end,
    ["want"] = function(p7) -- name: want
        -- upvalues: (copy) v_u_1
        if p7 <= 0 then
            return 0
        end
        for _, v8 in v_u_1.BigServer.Terrace.Count do
            if p7 > v8.Kids then
                continue
            end
            return v8.Bots
        end
        return 0
    end,
    ["time"] = function(p9, p10) -- name: time
        -- upvalues: (copy) v_u_3
        return v_u_3.timeOf(p9, p10(), p10())
    end,
    ["between"] = function(p11, p12) -- name: between
        return p11[1] + (p11[2] - p11[1]) * p12()
    end,
    ["persona"] = function(p13) -- name: persona
        -- upvalues: (copy) v_u_1, (copy) v_u_46
        local v14 = v_u_1.BigServer.Terrace
        local v15 = v_u_46.rng(p13)
        local v16 = {}
        for _, v17 in v_u_46.ACTS do
            v16[v17] = (v14.Acts[v17] or 0) * (0.35 + 1.3 * v15())
        end
        local v18 = {}
        local v19 = v14.Walk
        v18.walk = v19[1] + (v19[2] - v19[1]) * v15()
        v18.varies = v15() < v14.Varies
        local v20 = v14.Turn
        v18.turn = v20[1] + (v20[2] - v20[1]) * v15()
        v18.restless = v15()
        v18.weights = v16
        return v18
    end,
    ["pick"] = function(p21, p22, p23, p24) -- name: pick
        -- upvalues: (copy) v_u_46, (copy) v_u_1
        local v25 = {}
        local v26 = 0
        for _, v27 in v_u_46.ACTS do
            local v28 = p21.weights[v27]
            local v29 = p24 and p24[v27] == false and 0 or v28
            if v27 == p22 then
                v29 = v29 * v_u_1.BigServer.Terrace.Again
            end
            v25[v27] = v29
            v26 = v26 + v29
        end
        if v26 <= 0 then
            return "wander"
        end
        local v30 = p23() * v26
        for _, v31 in v_u_46.ACTS do
            v30 = v30 - v25[v31]
            if v30 >= 0 then
                continue
            end
            return v31
        end
        return "wander"
    end,
    ["fidgetGap"] = function(p32, p33) -- name: fidgetGap
        -- upvalues: (copy) v_u_1, (copy) v_u_3
        local v34 = v_u_1.BigServer.Terrace.Fidget
        local v35 = p32.restless * 0.6 + 0.7
        return v_u_3.humanTime(v34.Mean / v35, v34.Spread, v34.Min, v34.Max, p33(), p33())
    end,
    ["fidget"] = function(p36) -- name: fidget
        -- upvalues: (copy) v_u_1
        local v37 = v_u_1.BigServer.Terrace.FidgetMix
        local v38 = p36() * (v37.turn + v37.step + v37.look)
        return v38 < v37.turn and "turn" or (v38 < v37.turn + v37.step and "step" or "look")
    end,
    ["floorAt"] = function(p39) -- name: floorAt
        -- upvalues: (copy) v_u_1, (copy) v_u_2
        local v40 = v_u_1.BigServer.Lobby
        local _, v41, v42, v43 = v_u_2.lobbyRoom()
        if v41 + v43.Rows * v43.RowD <= p39 and p39 <= v41 + v40.Depth then
            return v42
        end
        if v43.Rows <= 0 or p39 < v41 then
            return nil
        end
        local v44 = v43.Rows
        local v45 = (p39 - v41) / v43.RowD
        return v42 - (v44 - math.floor(v45)) * v43.RowH
    end
}
local function v_u_59(p47, p48) -- name: clear
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    local v49 = v_u_1.BigServer.Lobby
    local v50, v51 = v_u_2.lobbyRoom()
    for _, v52 in v49.Slots do
        if v52.Kind == "Door" or v52.Kind == "Board" then
            continue
        end
        local v53 = p47 - (v50 + v52.X)
        if math.abs(v53) >= v52.Size.X / 2 + 1.5 then
            continue
        end
        local v54 = p48 - (v51 + v52.Z)
        if math.abs(v54) >= v52.Size.Z / 2 + 1.5 then
            continue
        end
        return false
    end
    local v55 = v_u_2.lobbySpot()
    local v56 = p47 - v55.X
    local v57
    if math.abs(v56) < 4 then
        local v58 = p48 - v55.Z
        v57 = math.abs(v58) < 4
    else
        v57 = false
    end
    return not v57
end
v_u_46.clear = v_u_59
local function v_u_71(p60, p61) -- name: onRow
    -- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_46, (copy) v_u_59
    local v62 = v_u_1.BigServer.Lobby
    local v63, v64, _, v65 = v_u_2.lobbyRoom()
    local v66 = p60 - v63
    if math.abs(v66) > v62.HalfX - 1.2 or v64 + v62.Depth - 1.2 < p61 then
        return nil
    elseif v62.Radius and Vector2.new(p60 - v63, p61 - (v64 + v62.Depth / 2)).Magnitude > v62.Radius - 1.2 then
        return nil
    else
        local v67 = v64 + v65.Rows * v65.RowD
        if p61 < v67 then
            local v68 = (p61 - v64) / v65.RowD
            local v69 = v68 - math.floor(v68)
            if v69 < 0.3 or v69 > 0.7 then
                return nil
            end
        elseif p61 < v67 + 0.8 then
            return nil
        end
        local v70 = v_u_46.floorAt(p61)
        if v70 and v_u_59(p60, p61) then
            return Vector3.new(p60, v70, p61)
        else
            return nil
        end
    end
end
v_u_46.onRow = v_u_71
function v_u_46.railSpot(p72) -- name: railSpot
    -- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_59, (copy) v_u_46
    local v73 = v_u_1.BigServer.Lobby
    local v74, v75, _, v76 = v_u_2.lobbyRoom()
    local v77 = v76.RailHalf or v73.HalfX - 2.5
    local v78 = v75 + (v76.Rail or 1.1)
    local v79 = v74
    for _ = 1, 8 do
        v79 = v74 + (p72() * 2 - 1) * v77
        v78 = v75 + (v76.Rail or 1.1) + p72() * 0.4
        if not v_u_59(v79, v78) then
            continue
        end
    end
    local v80 = v_u_46.floorAt(v78)
    return Vector3.new(v79, v80, v78)
end
function v_u_46.floorSpot(p81) -- name: floorSpot
    -- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_71
    local v82 = v_u_1.BigServer.Lobby
    local v83, v84 = v_u_2.lobbyRoom()
    for _ = 1, 12 do
        local v85 = v_u_71(v83 + (p81() * 2 - 1) * v82.HalfX, v84 + p81() * v82.Depth)
        if not v85 then
            continue
        end
        return v85
    end
    return nil
end
function v_u_46.near(p86, p87, p88) -- name: near
    -- upvalues: (copy) v_u_71
    for _ = 1, 10 do
        local v89 = p88() * 2 * 3.141592653589793
        local v90 = p87 * (0.5 + 0.5 * p88())
        local v91 = v_u_71(p86.X + math.cos(v89) * v90, p86.Z + math.sin(v89) * v90)
        if not v91 then
            continue
        end
        return v91
    end
    return nil
end
function v_u_46.looks() -- name: looks
    -- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_46
    local v92 = v_u_1.BigServer.Lobby
    local v93, v94, _ = v_u_2.lobbyRoom()
    local v95 = {}
    for _, v96 in v92.Slots do
        if v96.Kind == "Door" then
            continue
        end
        local v97 = v96.Face.X
        local v98 = v96.Face.Z
        local v99 = Vector3.new(v97, 0, v98).Unit
        local v100
        if v96.Kind == "Board" then
            v100 = 4.5
        else
            local v101 = v99.X
            local v102 = math.abs(v101) * v96.Size.X / 2
            local v103 = v99.Z
            v100 = v102 + math.abs(v103) * v96.Size.Z / 2 + 1.8
        end
        for _, v104 in v96.Kind == "Board" and { -5, 5 } or { 0 } do
            local v105 = v93 + v96.X + v104
            local v106 = v94 + v96.Z
            local v107 = Vector3.new(v105, 0, v106) + v99 * v100
            local v108 = v_u_46.floorAt(v107.Z)
            if not v108 then
                continue
            end
            local v109 = {
                ["name"] = v96.Name
            }
            local v110 = v107.X
            local v111 = v107.Z
            v109.at = Vector3.new(v110, v108, v111)
            v109.face = -v99
            table.insert(v95, v109)
        end
    end
    return v95
end
function v_u_46.pitchward() -- name: pitchward
    return Vector3.new(0, 0, -1)
end
return v_u_46
