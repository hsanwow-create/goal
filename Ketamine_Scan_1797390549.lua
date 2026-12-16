local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_3 = require(v2.BallPath)
local v_u_4 = require(v2.Config)
local v_u_5 = require(v2.Arena)
local v_u_6 = require(v2.Net)
local v_u_7 = require(v2.Powers)
local v_u_8 = require(v2.PartyView)
local v_u_9 = {
    ["myId"] = 0,
    ["myKey"] = nil,
    ["myPitch"] = 0,
    ["role"] = "watch",
    ["phase"] = "none",
    ["ring"] = {},
    ["keepers"] = {},
    ["balls"] = {},
    ["bots"] = {},
    ["matches"] = {},
    ["roundStart"] = 0,
    ["endsAt"] = 0,
    ["golden"] = false,
    ["overtime"] = false,
    ["twist"] = "",
    ["hot"] = "",
    ["hotFor"] = 0,
    ["friendly"] = false,
    ["tutorial"] = false,
    ["tutorialVolley"] = false,
    ["tutorialPlant"] = false,
    ["tutorialNoKick"] = false,
    ["tutorialKickTried"] = 0,
    ["tutorialButtons"] = nil,
    ["practice"] = 0,
    ["foundAt"] = 0,
    ["waitGo"] = false,
    ["gather"] = nil,
    ["vsBot"] = false,
    ["go"] = false,
    ["cross"] = nil,
    ["round"] = 0,
    ["layoutVersion"] = 0,
    ["winner"] = 0,
    ["winnerName"] = "",
    ["stats"] = {},
    ["nextAt"] = 0,
    ["overAt"] = 0,
    ["rematchUntil"] = 0,
    ["waitingSince"] = 0,
    ["caught"] = {},
    ["menuOpen"] = false,
    ["sideDrawer"] = nil,
    ["guide"] = false,
    ["guidePlay"] = false,
    ["guideHold"] = false,
    ["playButton"] = nil,
    ["playBar"] = nil,
    ["party"] = nil,
    ["partyPreview"] = nil,
    ["team"] = nil,
    ["nextUp"] = nil
}
local v_u_10 = {}
function v_u_9.on(p11, p12) -- name: on
    -- upvalues: (copy) v_u_10
    v_u_10[p11] = v_u_10[p11] or {}
    local v13 = v_u_10[p11]
    table.insert(v13, p12)
end
function v_u_9.isMine(p14) -- name: isMine
    -- upvalues: (copy) v_u_9
    local v15
    if p14 == 0 then
        v15 = false
    else
        v15 = p14 == v_u_9.myId
    end
    return v15
end
function v_u_9.onMySide(p16) -- name: onMySide
    -- upvalues: (copy) v_u_9
    if p16 == 0 or v_u_9.myId == 0 then
        return false
    end
    if p16 == v_u_9.myId then
        return true
    end
    local v17 = v_u_9.keepers[v_u_9.myId]
    local v18 = v_u_9.keepers[p16]
    local v19
    if v17 == nil or (v18 == nil or (v17.pitch == nil or (v17.pitch ~= v18.pitch or (v17.seat or 0) <= 0))) then
        v19 = false
    else
        v19 = v17.seat == v18.seat
    end
    return v19
end
function v_u_9.sameGoal(p20, p21) -- name: sameGoal
    -- upvalues: (copy) v_u_9
    if p20 == p21 then
        return p20 ~= 0
    end
    local v22 = v_u_9.keepers[p20]
    local v23 = v_u_9.keepers[p21]
    local v24
    if v22 == nil or (v23 == nil or (v22.pitch == nil or (v22.pitch ~= v23.pitch or (v22.seat or 0) <= 0))) then
        v24 = false
    else
        v24 = v22.seat == v23.seat
    end
    return v24
end
function v_u_9.seatOf(p25) -- name: seatOf
    -- upvalues: (copy) v_u_9, (copy) v_u_5
    local v26 = v_u_9.keepers[p25]
    if v26 and (v26.seat and (v26.seat >= 1 and (v26.seat <= 2 and v26.pitch))) then
        return v_u_5.pitchSeat(v26.pitch, v26.seat)
    else
        return nil
    end
end
v_u_9.frameOf = v_u_9.seatOf
function v_u_9.myChoices() -- name: myChoices
    -- upvalues: (copy) v_u_9
    local v27 = v_u_9.myKey
    if v27 then
        v27 = v_u_9.matches[v_u_9.myKey]
    end
    return v27 and v27.choices or {}
end
function v_u_9.isMyMatch(p28) -- name: isMyMatch
    -- upvalues: (copy) v_u_9
    local v29
    if p28 == nil then
        v29 = false
    else
        v29 = p28 == v_u_9.myKey
    end
    return v29
end
function v_u_9.opponent() -- name: opponent
    -- upvalues: (copy) v_u_9
    for _, v30 in v_u_9.ring do
        if v_u_9.onMySide(v30) or not v_u_9.seatOf(v30) then
            continue
        end
        return v30
    end
    return 0
end
function v_u_9.otherGoal() -- name: otherGoal
    -- upvalues: (copy) v_u_9, (copy) v_u_5
    local v31 = v_u_9.keepers[v_u_9.myId]
    if v31 and (v31.pitch and v_u_9.myKey ~= nil) then
        return v_u_5.pitchSeat(v31.pitch, v31.seat == 1 and 2 or 1)
    else
        return nil
    end
end
function v_u_9.pitchStatus(p32) -- name: pitchStatus
    -- upvalues: (copy) v_u_9
    local v33 = v_u_9.matches[("pitch%*"):format(p32)]
    if not v33 or #v33.ring == 0 then
        return "free"
    end
    local v34 = false
    local v35 = false
    for _, v36 in v33.ring do
        local v37 = v_u_9.keepers[v36]
        if v37 and v37.kind == "bot" then
            local v38 = v37.guise
            if type(v38) == "table" then
                if not v37 then
                    continue
                end
                v35 = true
            else
                v34 = true
            end
        else
            if not v37 then
                continue
            end
            v35 = true
        end
    end
    return v34 and not v35 and "free" or (#v33.ring == 1 and "waiting" or (v34 and "bot" or "full"))
end
function v_u_9.myBall() -- name: myBall
    -- upvalues: (copy) v_u_9
    for _, v39 in v_u_9.balls do
        if not v_u_9.isMine(v39.holder) or v39.phase ~= "hold" and v39.phase ~= "windup" then
            continue
        end
        return v39
    end
    return nil
end
function v_u_9.chargeOf(p40, p41) -- name: chargeOf
    -- upvalues: (copy) v_u_9, (copy) v_u_7
    local v42 = v_u_9.keepers[p40]
    if v42 then
        local v43 = v42.charge
        if type(v43) == "number" then
            local v44 = v42.match
            if v44 then
                v44 = v_u_9.matches[v42.match]
            end
            return v_u_7.charge(v42.charge, v42.chargeFrom, not v44 and 0 or v44.roundStart, p41)
        end
    end
    return 0
end
function v_u_9.twoMeters(p45) -- name: twoMeters
    -- upvalues: (copy) v_u_9
    local v46 = v_u_9.keepers[p45]
    local v47 = v46 and v46.match
    if v47 then
        v47 = v_u_9.matches[v46.match]
    end
    local v48
    if v47 == nil then
        v48 = false
    else
        v48 = v47.pool == true
    end
    return v48
end
function v_u_9.savePressed(p49) -- name: savePressed
    -- upvalues: (copy) v_u_9
    local v50 = v_u_9.keepers[p49]
    local v51 = v50 and v50.match
    if v51 then
        v51 = v_u_9.matches[v50.match]
    end
    local v52
    if v51 == nil then
        v52 = false
    else
        v52 = v51.pool == true
    end
    return v52
end
function v_u_9.saveOf(p53, p54) -- name: saveOf
    -- upvalues: (copy) v_u_9, (copy) v_u_7, (copy) v_u_4
    local v55 = v_u_9.keepers[p53]
    if v55 then
        local v56 = v55.saveCharge
        if type(v56) == "number" and v_u_9.twoMeters(p53) then
            local v57 = v55.match
            if v57 then
                v57 = v_u_9.matches[v55.match]
            end
            return v_u_7.charge(v55.saveCharge, v55.saveFrom or 0, not v57 and 0 or v57.roundStart, p54, v_u_4.Powers.Pool.Save.FillTime)
        end
    end
    return 0
end
function v_u_9.saveIdOf(p58) -- name: saveIdOf
    -- upvalues: (copy) v_u_9
    local v59 = v_u_9.keepers[p58]
    if v59 then
        local v60 = v59.saveId
        if type(v60) == "string" then
            return v59.saveId
        end
    end
    return nil
end
function v_u_9.saveOnAt(p61, p62) -- name: saveOnAt
    -- upvalues: (copy) v_u_9
    local v63 = v_u_9.keepers[p61]
    if v63 then
        v63 = v63.saveOn
    end
    if type(v63) == "table" and (v63.from - 0.001 <= p62 and p62 <= v63.to + 0.001) then
        return v63.id
    else
        return nil
    end
end
function v_u_9.saveShowOf(p64) -- name: saveShowOf
    -- upvalues: (copy) v_u_9
    local v65 = v_u_9.keepers[p64]
    if v65 then
        local v66 = v65.saveOn
        local v67 = v65.savePreview
        if type(v67) == "table" then
            if type(v66) == "table" and v66.from > v67.from then
                return v66
            else
                return v67
            end
        else
            return v66
        end
    else
        return nil
    end
end
function v_u_9.saveShownAt(p68, p69) -- name: saveShownAt
    -- upvalues: (copy) v_u_9
    local v70 = v_u_9.saveShowOf(p68)
    if type(v70) == "table" and (v70.from - 0.001 <= p69 and p69 <= v70.to + 0.001) then
        return v70.id
    else
        return nil
    end
end
function v_u_9.drawnOf(p71) -- name: drawnOf
    -- upvalues: (copy) v_u_9
    local v72 = v_u_9.keepers[p71]
    if v72 then
        local v73 = v72.drawn
        if type(v73) == "string" then
            return v72.drawn
        end
    end
    return nil
end
function v_u_9.ballHeldBy(p74) -- name: ballHeldBy
    -- upvalues: (copy) v_u_9
    for _, v75 in v_u_9.balls do
        if v75.holder ~= p74 or v75.phase ~= "hold" and v75.phase ~= "windup" then
            continue
        end
        return v75
    end
    return nil
end
v_u_9.endBusyUntil = 0
function v_u_9.endBusy() -- name: endBusy
    -- upvalues: (copy) v_u_9
    local v76
    if v_u_9.phase == "over" and v_u_9.myKey ~= nil then
        v76 = os.clock() < v_u_9.endBusyUntil
    else
        v76 = false
    end
    return v76
end
v_u_9.volleyMet = nil
v_u_9.volleyOffAt = {}
function v_u_9.volleyBall() -- name: volleyBall
    -- upvalues: (copy) v_u_9
    if v_u_9.myId == 0 or v_u_9.role ~= "keeper" then
        return nil
    end
    for _, v77 in v_u_9.balls do
        if v77.volley or not v_u_9.onMySide(v77.target) then
            continue
        end
        if v77.phase == "windup" and not v_u_9.onMySide(v77.holder) then
            return v77
        end
        if v77.phase ~= "flight" or (v77.planKind ~= "kick" or (not v77.plan or v_u_9.caught[v77.plan.id])) then
            continue
        end
        return v77
    end
    return nil
end
function v_u_9.myVolley() -- name: myVolley
    -- upvalues: (copy) v_u_9
    for _, v78 in v_u_9.balls do
        if not (v78.volley and v_u_9.isMine(v78.volley.keeper)) then
            continue
        end
        return v78
    end
    return nil
end
local function v_u_82(p79) -- name: matchOf
    -- upvalues: (copy) v_u_9
    local v80 = v_u_9.matches[p79]
    if not v80 then
        local v81 = string.match
        v80 = {
            ["key"] = nil,
            ["pitch"] = nil,
            ["phase"] = "waiting",
            ["round"] = 0,
            ["ring"] = nil,
            ["roundStart"] = 0,
            ["endsAt"] = 0,
            ["golden"] = false,
            ["overtime"] = false,
            ["twist"] = "",
            ["hot"] = "",
            ["hotFor"] = 0,
            ["tutorial"] = false,
            ["practice"] = 0,
            ["friendly"] = false,
            ["foundAt"] = 0,
            ["waitGo"] = false,
            ["gather"] = nil,
            ["vsBot"] = false,
            ["go"] = false,
            ["cross"] = nil,
            ["winner"] = 0,
            ["winnerName"] = "",
            ["stats"] = nil,
            ["nextAt"] = 0,
            ["overAt"] = 0,
            ["rematchUntil"] = 0,
            ["key"] = p79,
            ["pitch"] = tonumber(v81(p79, "^pitch(%d+)$")) or 0,
            ["ring"] = {},
            ["stats"] = {}
        }
        v_u_9.matches[p79] = v80
    end
    return v80
end
local function v_u_86() -- name: findMe
    -- upvalues: (copy) v_u_1, (copy) v_u_9
    local v83 = v_u_1.LocalPlayer.UserId
    for v84, v85 in v_u_9.keepers do
        if v85.kind ~= "human" or (v85.userId ~= v83 or (not v85.seat or v85.seat <= 0)) then
            continue
        end
        return v85.match, v84
    end
    return nil, 0
end
local function v_u_91() -- name: mirror
    -- upvalues: (copy) v_u_86, (copy) v_u_9
    local v87, v88 = v_u_86()
    local v89 = ("%*:%*"):format(v_u_9.myKey or "", v_u_9.myId)
    v_u_9.myKey = v87
    v_u_9.myId = v88
    v_u_9.role = v87 and "keeper" or "watch"
    if v87 then
        v87 = v_u_9.matches[v87]
    end
    if v87 then
        v_u_9.myPitch = v87.pitch
        v_u_9.phase = v87.phase
        v_u_9.round = v87.round
        v_u_9.ring = v87.ring
        v_u_9.roundStart = v87.roundStart
        v_u_9.endsAt = v87.endsAt
        v_u_9.golden = v87.golden
        v_u_9.overtime = v87.overtime
        v_u_9.twist = v87.twist
        v_u_9.hot = v87.hot
        v_u_9.hotFor = v87.hotFor
        v_u_9.friendly = v87.friendly == true
        v_u_9.tutorial = v87.tutorial == true
        v_u_9.practice = v87.practice
        v_u_9.foundAt = v87.foundAt
        v_u_9.waitGo = v87.waitGo
        v_u_9.gather = v87.gather
        v_u_9.vsBot = v87.vsBot
        v_u_9.go = v87.go
        v_u_9.cross = v87.cross
        v_u_9.winner = v87.winner
        v_u_9.winnerName = v87.winnerName
        v_u_9.stats = v87.stats
        v_u_9.nextAt = v87.nextAt
        v_u_9.overAt = v87.overAt
        v_u_9.rematchUntil = v87.rematchUntil
    else
        v_u_9.myPitch = 0
        v_u_9.phase = "none"
        v_u_9.round = 0
        v_u_9.ring = {}
        v_u_9.roundStart = 0
        v_u_9.endsAt = 0
        v_u_9.golden = false
        v_u_9.overtime = false
        v_u_9.twist = ""
        v_u_9.hot = ""
        v_u_9.hotFor = 0
        v_u_9.friendly = false
        v_u_9.tutorial = false
        v_u_9.practice = 0
        v_u_9.foundAt = 0
        v_u_9.waitGo = false
        v_u_9.gather = nil
        v_u_9.vsBot = false
        v_u_9.go = false
        v_u_9.cross = nil
        v_u_9.winner = 0
        v_u_9.winnerName = ""
        v_u_9.stats = {}
        v_u_9.nextAt = 0
        v_u_9.overAt = 0
        v_u_9.rematchUntil = 0
    end
    if v89 ~= ("%*:%*"):format(v_u_9.myKey or "", v_u_9.myId) then
        local v90 = v_u_9
        v90.layoutVersion = v90.layoutVersion + 1
    end
end
local function v_u_170(p92, p93, p94) -- name: apply
    -- upvalues: (copy) v_u_9, (copy) v_u_91, (copy) v_u_82, (copy) v_u_4, (copy) v_u_3
    if type(p92) == "string" and (string.match(p92, "^pitch%d+$") and type(p94) == "table") then
        if p93 == "forget" then
            v_u_9.matches[p92] = nil
            for v95, v96 in v_u_9.keepers do
                if v96.match ~= p92 then
                    continue
                end
                v_u_9.keepers[v95] = nil
                v_u_9.bots[v95] = nil
            end
            for v97, v98 in v_u_9.balls do
                if v98.match ~= p92 then
                    continue
                end
                v_u_9.balls[v97] = nil
            end
            if p92 == v_u_9.myKey then
                v_u_91()
            end
            return
        else
            local v99 = workspace:GetServerTimeNow()
            local v100 = v_u_82(p92)
            if p93 == "snapshot" then
                local v101 = v100.round
                local v102 = v100.phase
                v100.pitch = p94.pitch or v100.pitch
                v100.phase = p94.phase
                v100.round = p94.round
                v100.ring = p94.ring or {}
                v100.roundStart = p94.roundStart or 0
                v100.endsAt = p94.endsAt or 0
                v100.golden = p94.golden == true
                v100.overtime = p94.overtime == true
                local v103 = p94.twist
                v100.twist = type(v103) ~= "string" and "" or p94.twist
                v100.hot = p94.hot ~= "Ball" and p94.hot ~= "Double" and "" or p94.hot
                local v104 = p94.hotFor
                v100.hotFor = type(v104) ~= "number" and 0 or p94.hotFor
                v100.tutorial = p94.tutorial == true
                local v105 = p94.practice
                v100.practice = type(v105) ~= "number" and 0 or p94.practice
                v100.friendly = p94.friendly == true
                local v106 = p94.foundAt
                v100.foundAt = type(v106) ~= "number" and 0 or p94.foundAt
                v100.waitGo = p94.waitGo == true
                local v107 = p94.gather
                local v108
                if type(v107) == "table" then
                    local v109 = v107.t0
                    if type(v109) == "number" then
                        v108 = {}
                        local v110 = v107.mode
                        v108.mode = tostring(v110)
                        v108.t0 = v107.t0
                        local v111 = v107.at
                        local v112
                        if type(v111) == "number" then
                            v112 = v107.at
                        else
                            v112 = v107.t0
                        end
                        v108.at = v112
                    else
                        v108 = nil
                    end
                else
                    v108 = nil
                end
                v100.gather = v108
                v100.vsBot = p94.vsBot == true
                v100.go = p94.go == true
                local v113 = p94.cross
                local v114
                if type(v113) == "table" then
                    v114 = p94.cross
                else
                    v114 = nil
                end
                v100.cross = v114
                v100.pool = p94.pool == true
                if p94.phase ~= "over" then
                    v100.winner = 0
                    v100.winnerName = ""
                    v100.stats = {}
                    v100.nextAt = 0
                    v100.overAt = 0
                    v100.rematchUntil = 0
                    v100.choices = {}
                    if v_u_9.nextUp and v_u_9.nextUp.key == p92 then
                        v_u_9.nextUp = nil
                    end
                end
                for v115, v116 in v_u_9.keepers do
                    if v116.match ~= p92 then
                        continue
                    end
                    v_u_9.keepers[v115] = nil
                    v_u_9.bots[v115] = nil
                end
                for _, v117 in p94.keepers or {} do
                    v117.match = p92
                    v117.pitch = v100.pitch
                    v_u_9.keepers[v117.id] = v117
                end
                local v118 = {}
                for _, v119 in p94.balls or {} do
                    v118[v119.id] = true
                    local v120 = v119.id
                    local v121 = v_u_9.balls[v120]
                    if not v121 then
                        v121 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v120,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v120] = v121
                    end
                    v121.match = p92
                    v121.phase = v119.phase
                    v121.heat = v119.heat
                    v121.holder = v119.holder
                    v121.target = v119.target
                    v121.holdStart = v119.holdStart
                    v121.clock = v119.clock
                    v121.windup = v119.windup
                    if v121.windup and not v121.windup.credit then
                        v121.windup.credit = 0
                    end
                    local v122
                    if v119.plan then
                        v122 = v_u_3.fromWire(v119.plan)
                    else
                        v122 = nil
                    end
                    v121.plan = v122
                    v121.planKind = v119.planKind
                    v121.frozen = nil
                end
                for v123, v124 in v_u_9.balls do
                    if v124.match ~= p92 or v118[v123] then
                        continue
                    end
                    v_u_9.balls[v123] = nil
                end
                for _, v125 in p94.bots or {} do
                    v_u_9.bots[v125.keeper] = v125
                end
                local v126 = v_u_9.layoutVersion
                v_u_91()
                if v_u_9.myKey == p92 then
                    if v_u_9.layoutVersion == v126 and (v100.phase == "intro" and v100.round ~= v101) then
                        local v127 = v_u_9
                        v127.layoutVersion = v127.layoutVersion + 1
                    end
                    local v128 = v_u_9.layoutVersion ~= v126
                    if v100.phase == "waiting" and (v128 or v102 ~= "waiting") then
                        v_u_9.waitingSince = v99
                    end
                end
            else
                if p93 == "launch" then
                    v100.phase = "play"
                    local v129 = p94.ball
                    local v130 = v_u_9.balls[v129]
                    if not v130 then
                        v130 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v129,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v129] = v130
                    end
                    v130.phase = "launch"
                    v130.plan = v_u_3.fromWire(p94.plan)
                    v130.planKind = "launch"
                    v130.saved = nil
                    v130.target = p94.target
                    v130.holder = 0
                    v130.windup = nil
                    v130.frozen = nil
                elseif p93 == "hold" then
                    local v131 = p94.ball
                    local v132 = v_u_9.balls[v131]
                    if not v132 then
                        v132 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v131,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v131] = v132
                    end
                    v132.phase = "hold"
                    v132.volley = nil
                    v132.holder = p94.keeper
                    v132.heat = p94.heat
                    v132.saved = p94.save ~= nil
                    v132.touchAt = p94.touch
                    v132.holdStart = p94.t0
                    v132.clock = p94.clock
                    v132.windup = nil
                    v132.fakeLine = nil
                    v132.plan = nil
                    v132.target = 0
                elseif p93 == "windup" then
                    local v133 = p94.ball
                    local v134 = v_u_9.balls[v133]
                    if not v134 then
                        v134 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v133,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v133] = v134
                    end
                    local v135
                    if v134.volley == nil then
                        v135 = false
                    else
                        v135 = v134.volley.keeper == p94.keeper
                    end
                    v134.phase = "windup"
                    v134.holder = p94.keeper
                    v134.volley = nil
                    v134.windup = {
                        ["t0"] = p94.t0,
                        ["credit"] = p94.credit or 0,
                        ["from"] = p94.from,
                        ["to"] = p94.to,
                        ["target"] = p94.target,
                        ["volley"] = v135,
                        ["power"] = p94.power == true,
                        ["curve"] = p94.curve
                    }
                    v134.target = p94.target or 0
                elseif p93 == "line" then
                    local v136 = p94.ball
                    local v137 = v_u_9.balls[v136]
                    if not v137 then
                        v137 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v136,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v136] = v137
                    end
                    local v138 = v137.windup
                    if v138 and v137.phase == "windup" then
                        v138.to = p94.to or v138.to
                        v138.bend = p94.bend
                        v138.held = p94.held
                    end
                elseif p93 == "fakeEnd" then
                    local v139 = p94.ball
                    local v140 = v_u_9.balls[v139]
                    if not v140 then
                        v140 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v139,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v139] = v140
                    end
                    local v141 = v140.windup
                    v140.fakeLine = v141 and (v141.from and v141.to) and {
                        ["from"] = v141.from,
                        ["to"] = v141.to,
                        ["bend"] = v141.bend,
                        ["target"] = v141.target,
                        ["t0"] = v99
                    } or nil
                    v140.phase = "hold"
                    v140.heat = p94.heat
                    v140.windup = nil
                    v140.target = 0
                    v140.fakeAt = v99
                elseif p93 == "volley" then
                    local v142 = p94.ball
                    local v143 = v_u_9.balls[v142]
                    if not v143 then
                        v143 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v142,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v142] = v143
                    end
                    v143.volley = {
                        ["keeper"] = p94.keeper,
                        ["t0"] = p94.t0,
                        ["from"] = p94.from,
                        ["to"] = p94.to,
                        ["target"] = p94.target,
                        ["heat"] = p94.heat,
                        ["strikeAt"] = p94.strikeAt,
                        ["kind"] = p94.kind
                    }
                elseif p93 == "volleyOff" then
                    local v144 = p94.ball
                    local v145 = v_u_9.balls[v144]
                    if not v145 then
                        v145 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v144,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v144] = v145
                    end
                    v145.volley = nil
                    v_u_9.volleyOffAt[p94.keeper] = v99
                elseif p93 == "kick" then
                    local v146 = p94.ball
                    local v147 = v_u_9.balls[v146]
                    if not v147 then
                        v147 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v146,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v146] = v147
                    end
                    v147.phase = "flight"
                    v147.volley = nil
                    v147.plan = v_u_3.fromWire(p94.plan)
                    v147.planKind = "kick"
                    v147.saved = nil
                    v147.target = p94.target
                    v147.heat = p94.heat
                    v147.power = p94.power or 1
                    v147.style = p94.style
                    v147.powerId = p94.powerId
                    v147.guard = p94.guard
                    v147.shooter = p94.shooter
                    v147.holder = 0
                    v147.windup = nil
                elseif p93 == "replan" then
                    local v148 = p94.ball
                    local v149 = v_u_9.balls[v148]
                    if not v149 then
                        v149 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v148,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v148] = v149
                    end
                    if v149.phase == "flight" and v149.planKind == "kick" then
                        v149.plan = v_u_3.fromWire(p94.plan)
                    end
                elseif p93 == "miss" then
                    local v150 = p94.ball
                    local v151 = v_u_9.balls[v150]
                    if not v151 then
                        v151 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v150,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v150] = v151
                    end
                    v151.volley = nil
                    v151.phase = "missed"
                    v151.target = p94.target
                    v151.heat = p94.heat
                elseif p93 == "goal" then
                    local v152 = p94.ball
                    local v153 = v_u_9.balls[v152]
                    if not v153 then
                        v153 = {
                            ["id"] = nil,
                            ["match"] = nil,
                            ["phase"] = "dead",
                            ["heat"] = 0,
                            ["holder"] = 0,
                            ["target"] = 0,
                            ["holdStart"] = 0,
                            ["clock"] = nil,
                            ["id"] = v152,
                            ["match"] = p92,
                            ["clock"] = v_u_4.Shot.HoldClock
                        }
                        v_u_9.balls[v152] = v153
                    end
                    v153.phase = "scored"
                    v153.volley = nil
                    v153.target = p94.conceder
                    for _, v154 in p94.score or {} do
                        local v155 = v_u_9.keepers[v154.id]
                        if not v155 then
                            continue
                        end
                        v155.goals = v154.goals
                    end
                elseif p93 == "golden" then
                    v100.golden = true
                    v100.overtime = true
                    for v156, v157 in v_u_9.balls do
                        if v157.match ~= p92 then
                            continue
                        end
                        v_u_9.balls[v156] = nil
                    end
                elseif p93 == "over" then
                    v100.phase = "over"
                    v100.winner = p94.winner or 0
                    v100.winnerName = p94.name or ""
                    v100.stats = p94.stats or {}
                    local v158 = p94.nextAt
                    v100.nextAt = type(v158) ~= "number" and 0 or p94.nextAt
                    local v159 = p94.overAt
                    local v160
                    if type(v159) == "number" then
                        v160 = p94.overAt
                    else
                        v160 = workspace:GetServerTimeNow()
                    end
                    v100.overAt = v160
                    local v161 = p94.rematchUntil
                    v100.rematchUntil = type(v161) ~= "number" and 0 or p94.rematchUntil
                    v100.choices = {}
                    for v162, v163 in v_u_9.balls do
                        if v163.match ~= p92 then
                            continue
                        end
                        v_u_9.balls[v162] = nil
                    end
                elseif p93 == "choice" then
                    v100.choices = v100.choices or {}
                    local v164 = v100.choices
                    local v165 = p94.keeper
                    local v166
                    if p94.pick == "rematch" or p94.pick == "next" then
                        v166 = p94.pick
                    else
                        v166 = nil
                    end
                    v164[v165] = v166
                elseif p93 == "nextUp" then
                    v_u_9.nextUp = {
                        ["key"] = p92,
                        ["kind"] = p94.kind,
                        ["name"] = p94.name or "",
                        ["pitch"] = p94.pitch or 0,
                        ["nextAt"] = p94.nextAt or 0
                    }
                elseif p93 == "bot" then
                    v_u_9.bots[p94.keeper] = p94
                elseif p93 == "charge" then
                    local v167 = v_u_9.keepers[p94.keeper]
                    if v167 then
                        v167.charge = p94.charge
                        v167.chargeFrom = p94.from
                        v167.drawn = p94.drawn
                        v167.spent = p94.spent
                    end
                elseif p93 == "save" then
                    local v168 = v_u_9.keepers[p94.keeper]
                    if v168 then
                        v168.saveCharge = p94.charge
                        v168.saveFrom = p94.from
                        v168.saveId = p94.power
                    end
                elseif p93 == "saveOn" then
                    local v169 = v_u_9.keepers[p94.keeper]
                    if v169 and p94.preview then
                        v169.savePreview = {
                            ["id"] = p94.power,
                            ["from"] = p94.from,
                            ["to"] = p94.to
                        }
                    elseif v169 then
                        v169.saveOn = {
                            ["id"] = p94.power,
                            ["from"] = p94.from,
                            ["to"] = p94.to
                        }
                    end
                end
                if p92 == v_u_9.myKey then
                    v_u_91()
                end
            end
        end
    else
        return
    end
end
v_u_9._apply = v_u_170
v_u_9.quiet = nil
function v_u_9._dev(p171, p172, p173, p174) -- name: _dev
    -- upvalues: (copy) v_u_170, (copy) v_u_10
    v_u_170(p171, p172, p173)
    local v175 = v_u_10[p172]
    if p174 and v175 then
        for _, v176 in v175 do
            task.spawn(v176, p173, p171)
        end
    end
end
function v_u_9.teamBusy() -- name: teamBusy
    -- upvalues: (copy) v_u_9
    local v177 = v_u_9.team
    if type(v177) ~= "table" or v177.state ~= "seek" and v177.state ~= "trip" then
        return false
    end
    local v178 = game:GetService("Players").LocalPlayer:GetAttribute("PlayMode")
    local v179
    if v178 == nil or v178 == "2v2" then
        v179 = true
    elseif v177.state == "trip" then
        v179 = v177.name ~= nil
    else
        v179 = false
    end
    return v179
end
function v_u_9.partyNow() -- name: partyNow
    -- upvalues: (copy) v_u_9
    return v_u_9.partyPreview or v_u_9.party
end
local v_u_180 = {
    ["snapshot"] = true,
    ["over"] = true,
    ["tutorial"] = true,
    ["forget"] = true,
    ["moveOff"] = true,
    ["leftAgain"] = true,
    ["challengeIn"] = true,
    ["challengeOut"] = true
}
function v_u_9.start() -- name: start
    -- upvalues: (copy) v_u_6, (copy) v_u_9, (copy) v_u_8, (copy) v_u_170, (copy) v_u_10, (copy) v_u_180
    v_u_6.DuelEvent.OnClientEvent:Connect(function(p181, p182, p183)
        -- upvalues: (ref) v_u_9, (ref) v_u_8, (ref) v_u_170, (ref) v_u_10, (ref) v_u_180
        if p181 == "you" and p182 == "party" then
            v_u_9.party = v_u_8.read(p183)
        elseif p181 == "you" and p182 == "team" then
            local v184 = v_u_9
            local v185
            if type(p183) == "table" and p183.on == true then
                v185 = p183
            else
                v185 = nil
            end
            v184.team = v185
        end
        v_u_170(p181, p182, p183)
        local v186 = v_u_10[p182]
        local v187 = v_u_9.quiet
        if v186 and (p181 == "you" or (v_u_180[p182] or not (v187 and v187()))) then
            for _, v188 in v186 do
                task.spawn(v188, p183, p181)
            end
        end
    end)
end
return v_u_9
