local v1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Shop)
local v_u_3 = v1.Winter
local v_u_33 = {
    ["ID"] = v_u_3.Id,
    ["on"] = function(p4, p5) -- name: on
        -- upvalues: (copy) v_u_3
        local v6
        if p5 == true then
            v6 = true
        elseif v_u_3.Starts <= p4 then
            v6 = p4 < v_u_3.Ends
        else
            v6 = false
        end
        return v6
    end,
    ["live"] = function() -- name: live
        -- upvalues: (copy) v_u_33
        return v_u_33.on(workspace:GetServerTimeNow(), workspace:GetAttribute("WinterNow") == true)
    end,
    ["newSave"] = function() -- name: newSave
        return {}
    end,
    ["reconcile"] = function(p7) -- name: reconcile
        local v8 = p7.Seasons
        if type(v8) ~= "table" then
            p7.Seasons = {}
        end
    end,
    ["claimed"] = function(p9) -- name: claimed
        -- upvalues: (copy) v_u_3
        local v10 = p9.Seasons
        local v11
        if type(v10) == "table" then
            v11 = p9.Seasons[v_u_3.Id] == true
        else
            v11 = false
        end
        return v11
    end,
    ["giftDue"] = function(p12, p13) -- name: giftDue
        -- upvalues: (copy) v_u_33
        if p13 then
            p13 = not v_u_33.claimed(p12)
        end
        return p13
    end,
    ["claim"] = function(p14, p15, p16, p17) -- name: claim
        -- upvalues: (copy) v_u_33, (copy) v_u_3, (copy) v_u_2
        if not p15 then
            return nil, "off"
        end
        v_u_33.reconcile(p14)
        if v_u_33.claimed(p14) then
            return nil, "claimed"
        end
        p14.Seasons[v_u_3.Id] = true
        local v18 = {
            ["packs"] = nil,
            ["items"] = nil,
            ["set"] = nil,
            ["coins"] = 0,
            ["packs"] = {},
            ["items"] = {},
            ["set"] = {}
        }
        for _, v19 in v_u_3.Packs do
            local v20 = v_u_2.pack(v19)
            if v20 and (not v_u_2.packComplete(v20, p14.Owned) and (not p17 or v_u_2.packReady(v20, p17))) then
                local v21 = p14.Coins
                local v22 = v_u_2.packOpen(p14, v20, 1, p16, false)
                v18.coins = v18.coins + (p14.Coins - v21)
                for _, v23 in v22 do
                    if not v23.item then
                        continue
                    end
                    local v24 = v18.items
                    local v25 = v23.item
                    table.insert(v24, v25)
                end
                local v26 = v18.packs
                local v27 = {
                    ["pack"] = v19,
                    ["rolls"] = v22,
                    ["coins"] = p14.Coins - v21
                }
                table.insert(v26, v27)
            else
                p14.Coins = p14.Coins + v_u_3.PackCoins
                v18.coins = v18.coins + v_u_3.PackCoins
                local v28 = v18.packs
                local v29 = {
                    ["pack"] = v19,
                    ["coins"] = v_u_3.PackCoins
                }
                table.insert(v28, v29)
            end
        end
        for _, v30 in v_u_3.Items do
            if not v_u_2.item(v30) or p14.Owned[v30] then
                continue
            end
            p14.Owned[v30] = true
            local v31 = v18.set
            table.insert(v31, v30)
            local v32 = v18.items
            table.insert(v32, v30)
        end
        return v18, nil
    end
}
return v_u_33
