local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.BotAim)
local v_u_3 = require(script.Parent.Heat)
local v_u_4 = require(script.Parent.Shot)
local v_u_5 = v_u_1.StandIn.Mirror
local v_u_152 = {
    ["tally"] = function() -- name: tally
        return {
            ["aSum"] = 0,
            ["aN"] = 0,
            ["kSum"] = 0,
            ["kN"] = 0,
            ["placeSum"] = 0,
            ["placeN"] = 0,
            ["bites"] = 0,
            ["faked"] = 0
        }
    end,
    ["hardness"] = function(p6, p7, p8) -- name: hardness
        -- upvalues: (copy) v_u_2, (copy) v_u_5
        local v9 = p6 - p7
        local v10 = math.abs(v9) / v_u_2.cover(p8)
        local v11 = v_u_5.ReadTop
        return math.clamp(v10, 0, v11)
    end,
    ["shot"] = function(p12, p13, p14, p15, p16) -- name: shot
        -- upvalues: (copy) v_u_4, (copy) v_u_152, (copy) v_u_5
        local v17
        if v_u_4.scores(p16) then
            local v18 = v_u_152.hardness
            local v19 = -v_u_5.KeeperFrom
            local v20 = v_u_5.KeeperFrom
            v17 = v18(p13, math.clamp(p14, v19, v20), p15)
        else
            v17 = 0
        end
        p12.aSum = p12.aSum + v17
        p12.aN = p12.aN + 1
    end,
    ["expected"] = function(p21, p22, p23) -- name: expected
        -- upvalues: (copy) v_u_5, (copy) v_u_3
        local v24 = v_u_5.Expect
        local v25 = p21 - p22
        local v26 = math.abs(v25)
        local v27 = v24.Save[#v24.Save]
        for v28, v29 in v24.Upto do
            if v26 > v29 then
                continue
            end
            v27 = v24.Save[v28]
        end
        if v_u_3.flight(p23) < v24.FastUnder then
            v27 = v27 * v24.Fast
        end
        return v27
    end,
    ["faced"] = function(p30, p31, p32, p33, p34, p35, p36) -- name: faced
        -- upvalues: (copy) v_u_152
        local v37 = v_u_152.expected(p31, p32, p33)
        p30.kSum = p30.kSum + ((p34 and 1 or 0) - v37)
        p30.kN = p30.kN + 1
        p30.placeSum = p30.placeSum + math.abs(p32)
        p30.placeN = p30.placeN + 1
        if p35 then
            p30.faked = p30.faked + 1
            if p36 then
                p30.bites = p30.bites + 1
            end
        end
    end,
    ["fresh"] = function() -- name: fresh
        -- upvalues: (copy) v_u_5
        local v38 = v_u_5.Prior
        return {
            ["A"] = nil,
            ["K"] = nil,
            ["place"] = nil,
            ["bite"] = nil,
            ["nA"] = nil,
            ["nK"] = nil,
            ["nP"] = nil,
            ["nB"] = nil,
            ["adj"] = 0,
            ["reads"] = 0,
            ["A"] = v38.A,
            ["K"] = v38.K,
            ["place"] = v38.place,
            ["bite"] = v38.bite,
            ["nA"] = v38.n,
            ["nK"] = v38.n,
            ["nP"] = v38.n,
            ["nB"] = v38.n
        }
    end,
    ["clean"] = function(p39) -- name: clean
        -- upvalues: (copy) v_u_152
        local v40 = v_u_152.fresh()
        if type(p39) ~= "table" then
            return v40
        end
        for v41, _ in v40 do
            local v42 = p39[v41]
            if type(v42) ~= "number" or v42 ~= v42 then
                continue
            end
            v40[v41] = v42
        end
        return v40
    end,
    ["cleanLast"] = function(p43) -- name: cleanLast
        -- upvalues: (copy) v_u_5
        local v44 = {}
        if type(p43) == "table" then
            for _, v45 in p43 do
                if type(v45) ~= "table" then
                    continue
                end
                local v46 = v45.won
                if type(v46) ~= "boolean" then
                    continue
                end
                local v47 = v45.target
                if type(v47) ~= "number" then
                    continue
                end
                local v48 = {
                    ["won"] = v45.won,
                    ["target"] = v45.target
                }
                table.insert(v44, v48)
            end
        end
        while #v44 > v_u_5.Last.Keep do
            table.remove(v44, 1)
        end
        return v44
    end,
    ["apply"] = function(p49, p50, p51) -- name: apply
        -- upvalues: (copy) v_u_5
        local v52 = not p51 and 1 or v_u_5.StandInWeight
        local v53 = v_u_5.Range
        local v54 = table.clone(p49)
        if p50.aN > 0 then
            local v55 = p49.A
            local v56 = p49.nA
            local v57 = p50.aSum / p50.aN
            local v58 = p50.aN * v52
            local v59 = v53.A
            if v58 > 0 then
                local v60 = v_u_5.Cap
                local v61 = math.min(v56, v60)
                local v62 = v58 / (v61 + v58)
                local v63 = v55 + (v57 - v55) * v62
                local v64 = v59[1]
                local v65 = v59[2]
                v55 = math.clamp(v63, v64, v65)
                local v66 = v61 + v58
                local v67 = v_u_5.Cap
                v56 = math.min(v66, v67)
            end
            v54.A = v55
            v54.nA = v56
        end
        if p50.kN > 0 then
            local v68 = p49.K
            local v69 = p49.nK
            local v70 = p50.kSum / p50.kN + 0.5
            local v71 = p50.kN * v52
            local v72 = v53.K
            if v71 > 0 then
                local v73 = v_u_5.Cap
                local v74 = math.min(v69, v73)
                local v75 = v71 / (v74 + v71)
                local v76 = v68 + (v70 - v68) * v75
                local v77 = v72[1]
                local v78 = v72[2]
                v68 = math.clamp(v76, v77, v78)
                local v79 = v74 + v71
                local v80 = v_u_5.Cap
                v69 = math.min(v79, v80)
            end
            v54.K = v68
            v54.nK = v69
        end
        if p50.placeN > 0 then
            local v81 = p49.place
            local v82 = p49.nP
            local v83 = p50.placeSum / p50.placeN
            local v84 = p50.placeN * v52
            local v85 = v53.place
            if v84 > 0 then
                local v86 = v_u_5.Cap
                local v87 = math.min(v82, v86)
                local v88 = v84 / (v87 + v84)
                local v89 = v81 + (v83 - v81) * v88
                local v90 = v85[1]
                local v91 = v85[2]
                v81 = math.clamp(v89, v90, v91)
                local v92 = v87 + v84
                local v93 = v_u_5.Cap
                v82 = math.min(v92, v93)
            end
            v54.place = v81
            v54.nP = v82
        end
        if p50.faked > 0 then
            local v94 = p49.bite
            local v95 = p49.nB
            local v96 = p50.bites / p50.faked
            local v97 = p50.faked * v52
            local v98 = v53.bite
            if v97 > 0 then
                local v99 = v_u_5.Cap
                local v100 = math.min(v95, v99)
                local v101 = v97 / (v100 + v97)
                local v102 = v94 + (v96 - v94) * v101
                local v103 = v98[1]
                local v104 = v98[2]
                v94 = math.clamp(v102, v103, v104)
                local v105 = v100 + v97
                local v106 = v_u_5.Cap
                v95 = math.min(v105, v106)
            end
            v54.bite = v94
            v54.nB = v95
        end
        if p50.aN + p50.kN > 0 then
            v54.reads = v54.reads + 1
        end
        return v54
    end,
    ["even"] = function(p107) -- name: even
        -- upvalues: (copy) v_u_5
        local v108 = v_u_5.Even
        local v109 = v108.From + v108.A * (p107.A - v108.A0) + v108.K * (p107.K - v108.K0)
        local v110 = v108.Top
        return math.clamp(v109, 0, v110)
    end,
    ["live"] = function(p111) -- name: live
        -- upvalues: (copy) v_u_5, (copy) v_u_1
        local v112 = v_u_5.Live
        local v113 = v_u_1.StandIn.TopLevel
        if not v112.On then
            return math.clamp(p111, 0, v113)
        end
        local v114 = v_u_1.Fair
        local v115
        if v114.On and v114.Map then
            v115 = v114.Map.Points
        else
            v115 = v112.Points
        end
        local v116 = v115[1][1]
        local v117 = math.max(p111, v116)
        for v118 = 2, #v115 do
            local v119 = v115[v118 - 1]
            local v120 = v115[v118]
            if v117 > v120[1] and v118 ~= #v115 then
                continue
            end
            local v121 = v119[2] + (v120[2] - v119[2]) * (v117 - v119[1]) / (v120[1] - v119[1])
            return math.clamp(v121, 0, v113)
        end
        local v122 = v115[1][2]
        return math.clamp(v122, 0, v113)
    end,
    ["target"] = function(p123, p124, p125) -- name: target
        -- upvalues: (copy) v_u_5
        local v126 = v_u_5.Ramp
        local v127 = math.floor(p123) + 1
        local v128 = #v126
        local v129 = v126[math.clamp(v127, 1, v128)]
        if p125 then
            return math.max(v129, p125)
        end
        if (p124 or 0) >= v_u_5.Cushion.Losses then
            local v130 = v_u_5.Cushion.Target
            v129 = math.max(v129, v130)
        end
        return v129
    end,
    ["handicap"] = function(p131) -- name: handicap
        -- upvalues: (copy) v_u_5
        local v132 = v_u_5.Handicap
        if p131 <= v132[1][1] then
            return v132[1][2]
        end
        for v133 = 2, #v132 do
            local v134 = v132[v133 - 1]
            local v135 = v132[v133]
            if p131 > v135[1] then
                continue
            end
            return v134[2] + (v135[2] - v134[2]) * (p131 - v134[1]) / (v135[1] - v134[1])
        end
        return v132[#v132][2]
    end,
    ["correct"] = function(p136, p137) -- name: correct
        -- upvalues: (copy) v_u_5
        local v138 = v_u_5.Last
        local v139 = 0
        for _, v140 in p137 do
            v139 = v139 + ((v140.won and 1 or 0) - v140.target)
        end
        if v138.Over <= v139 then
            local v141 = p136 + v138.Step
            local v142 = -v138.Max
            local v143 = v138.Max
            return math.clamp(v141, v142, v143), {}
        end
        if v139 > -v138.Over then
            return p136, p137
        end
        local v144 = p136 - v138.Step
        local v145 = -v138.Max
        local v146 = v138.Max
        return math.clamp(v144, v145, v146), {}
    end,
    ["record"] = function(p147, p148, p149, p150) -- name: record
        -- upvalues: (copy) v_u_5, (copy) v_u_152
        local v151 = table.clone(p148)
        table.insert(v151, {
            ["won"] = p149,
            ["target"] = p150
        })
        while #v151 > v_u_5.Last.Keep do
            table.remove(v151, 1)
        end
        return v_u_152.correct(p147, v151)
    end
}
local function v_u_158(p153) -- name: liveScale
    -- upvalues: (copy) v_u_5
    local v154 = v_u_5.Live.Scale
    if p153 <= v154[1][1] then
        return v154[1][2]
    end
    for v155 = 2, #v154 do
        local v156 = v154[v155 - 1]
        local v157 = v154[v155]
        if p153 > v157[1] then
            continue
        end
        return v156[2] + (v157[2] - v156[2]) * (p153 - v156[1]) / (v157[1] - v156[1])
    end
    return v154[#v154][2]
end
function v_u_152.level(p159, p160, p161, p162) -- name: level
    -- upvalues: (copy) v_u_152, (copy) v_u_1, (copy) v_u_5, (copy) v_u_158
    local v163 = v_u_152.target(p160, p161, p162)
    local v164 = v_u_1.StandIn.TopLevel
    if v_u_5.Live.On then
        local v165 = v_u_152.live(v_u_152.even(p159))
        local v166 = v165 + v_u_152.handicap(v163) * v_u_158(v165) + p159.adj
        return math.clamp(v166, 0, v164), v163
    else
        local v167 = v_u_152.even(p159)
        local v168 = math.min(v167, 1) + v_u_152.handicap(v163) + p159.adj
        return math.clamp(v168, 0, v164), v163
    end
end
function v_u_152.mateLevel(p169) -- name: mateLevel
    -- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_152
    local v170 = v_u_1.StandIn.TopLevel
    if v_u_5.Live.On then
        local v171 = v_u_152.live(v_u_152.even(p169)) + p169.adj
        return math.clamp(v171, 0, v170)
    end
    local v172 = v_u_152.even(p169)
    local v173 = math.min(v172, 1) + p169.adj
    return math.clamp(v173, 0, v170)
end
function v_u_152.nudge(p174, p175, p176, p177, p178) -- name: nudge
    -- upvalues: (copy) v_u_5, (copy) v_u_152, (copy) v_u_1
    local v179 = v_u_5.Nudge
    if p176.aN + p176.kN < v179.From then
        return p174
    end
    local v180 = v_u_152.apply(p175, p176, p177)
    local v181 = (v_u_152.even(v180) - v_u_152.even(p175)) * v179.Rate + (p178 or 0) * v179.Noise
    local v182 = -v179.Max
    local v183 = v179.Max
    local v184 = p174 + math.clamp(v181, v182, v183)
    local v185 = v_u_1.StandIn.TopLevel
    return math.clamp(v184, 0, v185)
end
return v_u_152
