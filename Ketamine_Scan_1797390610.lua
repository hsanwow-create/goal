local v_u_1 = require(script.Parent.Config).Ranked
local v_u_18 = {
    ["read"] = function(p2) -- name: read
        -- upvalues: (copy) v_u_1
        local v3
        if type(p2) == "table" then
            v3 = p2.Rating
        else
            v3 = nil
        end
        local v4
        if type(p2) == "table" then
            v4 = p2.Rated
        else
            v4 = nil
        end
        local v5
        if type(v3) == "number" and (v3 == v3 and v3 > (-1 / 0)) then
            v5 = v3 < (1 / 0)
        else
            v5 = false
        end
        if not v5 then
            v3 = v_u_1.Start
        end
        local v6
        if type(v4) == "number" and (v4 == v4 and v4 > (-1 / 0)) then
            v6 = v4 < (1 / 0)
        else
            v6 = false
        end
        if v6 and v4 >= 0 then
            return v3, math.floor(v4)
        else
            return v3, 0
        end
    end,
    ["step"] = function(p7) -- name: step
        -- upvalues: (copy) v_u_1
        if p7 < v_u_1.NewMatches then
            return v_u_1.StepNew
        else
            return v_u_1.Step
        end
    end,
    ["expected"] = function(p8, p9) -- name: expected
        -- upvalues: (copy) v_u_1
        return 1 / (1 + 10 ^ ((p9 - p8) / v_u_1.Scale))
    end,
    ["after"] = function(p10, p11, p12, p13) -- name: after
        -- upvalues: (copy) v_u_18
        return p10 + v_u_18.step(p12) * ((p13 and 1 or 0) - v_u_18.expected(p10, p11)), p12 + 1
    end,
    ["counts"] = function(p14) -- name: counts
        local v15 = p14.found and (p14.people == 2 and p14.ring == 2 and not (p14.team or p14.vsBot)) and not (p14.challenge or p14.standIn or (p14.soft or p14.practice))
        if v15 then
            v15 = p14.saves
        end
        return v15
    end,
    ["onLeave"] = function(p16, p17) -- name: onLeave
        if p16 then
            return false, false
        else
            return true, not p17
        end
    end
}
local v_u_19 = {
    ["Found"] = "Person",
    ["FoundAway"] = "Person",
    ["Moved"] = "Moved",
    ["StandIn"] = "Bot",
    ["NewKidBot"] = "Bot",
    ["NewKidWait"] = "Bot",
    ["Bot"] = "Bot",
    ["PlayBot"] = "Bot",
    ["AloneBot"] = "Bot",
    ["Idle"] = "Left",
    ["Left"] = "Left",
    ["LeftGame"] = "Left"
}
function v_u_18.searchWord(p20, p21) -- name: searchWord
    -- upvalues: (copy) v_u_1, (copy) v_u_19
    if p21 == "VsBot" or string.sub(p21, 1, 4) == "Team" then
        return nil
    end
    local v22 = v_u_1.MatchEdges
    local v23
    if p20 < v22[1] then
        v23 = ("Under %*"):format(v22[1])
    elseif p20 < v22[2] then
        v23 = ("%*-%*"):format(v22[1], v22[2] - 1)
    else
        v23 = ("%*+"):format(v22[2])
    end
    return ("%* %*"):format(v23, v_u_19[p21] or "Other")
end
function v_u_18.block(p24) -- name: block
    local v25 = p24 // 3600 % 24 / 4
    local v26 = math.floor(v25) * 4
    return string.format("h%02d-%02d", v26, v26 + 3)
end
return v_u_18
