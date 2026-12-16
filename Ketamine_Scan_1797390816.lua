local v_u_1 = require(script.Parent.Config)
local v_u_34 = {
    ["new"] = function(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11) -- name: new
        return {
            ["id"] = p2,
            ["from"] = p3,
            ["to"] = p4,
            ["t0"] = p5,
            ["flight"] = p6,
            ["arc"] = p7,
            ["after"] = p8,
            ["out"] = p9,
            ["ground"] = p10,
            ["bend"] = p11
        }
    end,
    ["swingAt"] = function(p12, p13) -- name: swingAt
        local v14 = 0
        local v15 = 0
        local v16 = 0
        for _, v17 in p12.knots do
            if p13 <= v17[1] then
                local v18 = p13 - v14
                local v19 = v17[1] - v14
                local v20 = v18 / math.max(v19, 1e-6)
                local v21 = math.clamp(v20, 0, 1)
                local v22 = v17[2] - v15
                local v23 = 3.141592653589793 * v21
                local v24 = v15 + v22 * (1 - math.cos(v23)) / 2
                local v25 = v17[3] - v16
                local v26 = 3.141592653589793 * v21
                return v24, v16 + v25 * (1 - math.cos(v26)) / 2
            end
            v14 = v17[1]
            v15 = v17[2]
            v16 = v17[3]
        end
        local v27 = p13 - v14
        local v28 = 1 - v14
        local v29 = v27 / math.max(v28, 1e-6)
        local v30 = math.clamp(v29, 0, 1)
        return v15 * (1 - v30), v16 * (1 - v30)
    end,
    ["lastU"] = function(p31) -- name: lastU
        local v32 = #p31.knots
        return v32 <= 0 and 0 or p31.knots[v32][1]
    end,
    ["lastSwerve"] = function(p33) -- name: lastSwerve
        -- upvalues: (copy) v_u_34
        return p33.t0 + (not p33.swing and 0 or v_u_34.lastU(p33.swing) * p33.flight)
    end
}
local function v_u_43(p35) -- name: endWay
    local v36 = p35.to - p35.from
    local v37 = p35.swing
    if v37 and #v37.knots > 0 then
        local v38 = v37.knots[#v37.knots]
        local v39 = v37.right * v38[2]
        local v40 = v38[3]
        local v41 = v39 + Vector3.new(0, v40, 0)
        local v42 = 1 - v38[1]
        return v36 - v41 / math.max(v42, 1e-6)
    elseif p35.bend then
        return v36 - p35.bend
    else
        return v36
    end
end
v_u_34.endWay = v_u_43
local function v_u_55(p44, p45, p46, p47) -- name: fly
    -- upvalues: (copy) v_u_1
    local v48 = math.min(p47, 1.2)
    local v49 = v_u_1.Ball.Size / 2
    local v50 = p45.X + p46.X * v48
    local v51 = p45.Z + p46.Z * v48
    local v52 = p45.Y + p46.Y * v48 - 0.5 * v_u_1.Ball.Gravity * v48 * v48
    local v53 = (p44.ground or 0) + v49
    local v54 = math.max(v52, v53)
    return Vector3.new(v50, v54, v51)
end
function v_u_34.arrival(p56) -- name: arrival
    return p56.t0 + p56.flight
end
function v_u_34.positionAt(p57, p58) -- name: positionAt
    -- upvalues: (copy) v_u_34, (copy) v_u_43, (copy) v_u_55, (copy) v_u_1
    local v59 = (p58 - p57.t0) / p57.flight
    if v59 <= 0 then
        return p57.from
    end
    if v59 < 1 then
        local v60 = p57.from:Lerp(p57.to, v59)
        local v61 = v59 * (1 - v59)
        if p57.bend then
            v60 = v60 + p57.bend * v61
        end
        local v62 = p57.swing
        if v62 then
            local v63, v64 = v_u_34.swingAt(v62, v59)
            v60 = v60 + (v62.right * v63 + Vector3.new(0, v64, 0))
        end
        local v65 = p57.arc * 4 * v61
        return v60 + Vector3.new(0, v65, 0)
    end
    if p57.after == "on" then
        local v66 = v_u_43(p57) / p57.flight
        local v67 = p57.arc * 4 / p57.flight
        local v68 = v66 - Vector3.new(0, v67, 0)
        return v_u_55(p57, p57.to, v68, (v59 - 1) * p57.flight)
    end
    if p57.after == "bounce" and p57.out then
        return v_u_55(p57, p57.to, p57.out, (v59 - 1) * p57.flight)
    end
    if p57.after ~= "net" then
        return p57.to
    end
    local v69 = v_u_43(p57)
    local v70 = v69.X
    local v71 = v69.Z
    local v72 = Vector3.new(v70, 0, v71)
    if v72.Magnitude < 0.001 then
        return p57.to
    end
    local v73 = (v59 - 1) * 4
    local v74 = math.min(v73, 1)
    local v75 = v_u_1.Ball.NetDepth * (1 - (1 - v74) ^ 2)
    local v76 = p57.to + v72.Unit * v75
    local v77 = (p57.to.Y - (p57.ground or 0) - v_u_1.Ball.Size / 2) * v74
    return v76 - Vector3.new(0, v77, 0)
end
function v_u_34.crossingTime(p78, p79) -- name: crossingTime
    -- upvalues: (copy) v_u_34
    local v80 = p78.to.Z - p78.from.Z
    if math.abs(v80) < 1e-6 then
        return v_u_34.arrival(p78)
    end
    local v81 = (p79 - p78.from.Z) / v80
    local v82 = math.clamp(v81, 0, 1)
    return p78.t0 + v82 * p78.flight
end
function v_u_34.closestXZ(p83, p84, p85) -- name: closestXZ
    local v86 = p83.X
    local v87 = p83.Z
    local v88 = p84.X - v86
    local v89 = p84.Z - v87
    local v90 = v88 * v88 + v89 * v89
    local v91
    if v90 > 1e-9 then
        local v92 = ((p85.X - v86) * v88 + (p85.Z - v87) * v89) / v90
        v91 = math.clamp(v92, 0, 1)
    else
        v91 = 0
    end
    local v93 = v86 + v88 * v91 - p85.X
    local v94 = v87 + v89 * v91 - p85.Z
    local v95 = v93 * v93 + v94 * v94
    return math.sqrt(v95), v91
end
v_u_34.PARKED = 1000000
function v_u_34.hang(p96, p97, p98, p99, p100, p101, p102, p103, p104, p105) -- name: hang
    -- upvalues: (copy) v_u_34
    local v106 = p97:Lerp(p98, p102)
    local v107 = p101 * 4 * p102 * (1 - p102)
    local v108 = v106 + Vector3.new(0, v107, 0)
    local v109 = v_u_34.new(p96, v108, p98, p99 + v_u_34.PARKED, p100 * (1 - p102), 0, p103, p104, p105)
    v109.lead = {
        ["from"] = p97,
        ["t0"] = p99,
        ["t1"] = p99 + p100 * p102,
        ["arc"] = p101,
        ["u"] = p102
    }
    v109.hung = true
    return v109
end
function v_u_34.go(p110, p111, p112) -- name: go
    local v113 = p110.lead
    if v113 then
        local v114 = v113.t1
        p111 = math.max(p111, v114)
    end
    p110.t0 = p111
    local v115 = p112 - p111
    p110.flight = math.max(v115, 0.2)
    p110.hung = nil
end
function v_u_34.drawAt(p116, p117) -- name: drawAt
    -- upvalues: (copy) v_u_34
    local v118 = p116.lead
    if not v118 or p117 >= v118.t1 then
        return v_u_34.positionAt(p116, p117)
    end
    local v119 = p117 - v118.t0
    local v120 = v118.t1 - v118.t0
    local v121 = v119 / math.max(v120, 0.001)
    local v122 = math.clamp(v121, 0, 1) * v118.u
    local v123 = v118.from:Lerp(p116.to, v122)
    local v124 = 4 * v118.arc * v122 * (1 - v122)
    return v123 + Vector3.new(0, v124, 0)
end
function v_u_34.leftAt(p125) -- name: leftAt
    if p125.lead then
        return p125.lead.t0
    else
        return p125.t0
    end
end
function v_u_34.lineFrom(p126, p127) -- name: lineFrom
    local v128 = p126.lead
    if v128 and p127 < v128.t1 then
        return v128.from
    else
        return p126.from
    end
end
function v_u_34.fromWire(p129) -- name: fromWire
    -- upvalues: (copy) v_u_34
    local v130 = v_u_34.new(p129.id, p129.from, p129.to, p129.t0, p129.flight, p129.arc, p129.after, p129.out, p129.ground, p129.bend)
    v130.lead = p129.lead
    v130.hung = p129.hung
    v130.swing = p129.swing
    return v130
end
function v_u_34.swing(p131, p132, p133, p134, p135, p136, p137, p138) -- name: swing
    -- upvalues: (copy) v_u_1
    local v139 = v_u_1.Powers.Pool.Curve
    local v140 = (p138 or v_u_1.Arena.GoalHalfWidth) / v_u_1.Arena.GoalHalfWidth
    local v141 = math.floor(p131)
    local v142 = math.abs(v141) % 2147483646 + 1
    local v143 = v139.Swerves[1]
    local v144 = v139.Swerves[2]
    v142 = v142 * 48271 % 2147483647
    local v145 = (v142 - 1) / 2147483646 * (v144 - v143 + 1)
    local v146 = math.floor(v145)
    local v147 = v144 - v143
    local v148 = v143 + math.min(v146, v147)
    local v149 = 1 - p137
    local v150 = math.clamp(v149, 0.1, 0.9)
    v142 = v142 * 48271 % 2147483647
    local v151 = (v142 - 1) / 2147483646 < 0.5 and -1 or 1
    local v152 = v142
    local v153 = {}
    for v154 = 1, v148 do
        local v155 = v150 * v154 / v148
        local v156 = p135:Lerp(p136, v155)
        local v157 = v151 * v140
        local v158 = v139.Wide[1]
        v142 = v152 * 48271 % 2147483647
        local v159 = v158 + (v142 - 1) / 2147483646 * (v139.Wide[2] - v139.Wide[1])
        local v160 = v139.Edge
        local v161 = v157 * math.min(v159, v160)
        if v154 == 1 then
            local v162 = math.abs(v161)
            local v163 = v139.First
            v161 = v151 * math.min(v162, v163)
        end
        local v164 = p134 + v139.High[1]
        v142 = v142 * 48271 % 2147483647
        local v165 = v164 + (v142 - 1) / 2147483646 * (v139.High[2] - v139.High[1])
        local v166 = { v155, v161 - (v156 - p133):Dot(p132), v165 - v156.Y }
        table.insert(v153, v166)
        v151 = -v151
        v152 = v142
    end
    return {
        ["right"] = p132,
        ["knots"] = v153
    }
end
function v_u_34.curve(p167, p168, p169, p170, p171, p172, p173, p174, p175, p176, p177, p178, p179) -- name: curve
    -- upvalues: (copy) v_u_34
    local v180 = v_u_34.new(p167, p168, p169, p170, p171, 0, p173, p174, p175)
    v180.swing = v_u_34.swing(p176, p177, p178, p175 or 0, p168, p169, p172 / p171, p179)
    return v180
end
return v_u_34
