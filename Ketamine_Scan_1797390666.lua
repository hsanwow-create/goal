local v1 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_2 = require(v1.Miss)
local v_u_3 = require(v1.PowerList)
local v_u_4 = require(script.Parent.State)
local v_u_5 = require(script.Parent.Sfx)
local v6 = {}
local v_u_7 = {}
local v_u_8 = setmetatable({}, {
    ["__mode"] = "k"
})
local function v_u_13(p9) -- name: lookOf
    -- upvalues: (copy) v_u_8
    local v10 = v_u_8[p9]
    if not v10 then
        local v11 = {}
        for _, v12 in p9:GetDescendants() do
            if not v12:IsA("BasePart") then
                continue
            end
            table.insert(v11, v12)
        end
        v10 = {
            ["scale"] = 1,
            ["fade"] = 0,
            ["parts"] = nil,
            ["parts"] = v11
        }
        v_u_8[p9] = v10
    end
    return v10
end
local function v_u_21(p14, p15, p16) -- name: apply
    -- upvalues: (copy) v_u_13
    local v17 = v_u_13(p14)
    if p15 < 0.05 then
        p15 = 0.05
        p16 = 1
    end
    local v18 = v17.scale - p15
    if math.abs(v18) > 0.005 then
        v17.scale = p15
        p14:ScaleTo(p15)
    end
    local v19 = v17.fade - p16
    if math.abs(v19) > 0.01 then
        v17.fade = p16
        for _, v20 in v17.parts do
            v20.LocalTransparencyModifier = p16
        end
    end
end
function v6.forget(p22) -- name: forget
    -- upvalues: (copy) v_u_7
    v_u_7[p22] = nil
end
function v6.draw(p23, p24, p25, p26, p27) -- name: draw
    -- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_3, (copy) v_u_21
    local v28 = v_u_7[p23]
    if not v28 then
        v28 = {}
        v_u_7[p23] = v28
    end
    if p24.phase == "hold" and v28.lastPhase == "missed" then
        v28.popAt = p27
        if v_u_4.isMine(p24.holder) then
            v_u_5.play("ballBack")
        end
    elseif p24.phase ~= "hold" then
        v28.popAt = nil
    end
    v28.lastPhase = p24.phase
    local v29 = 1
    local v30 = p24.plan
    if (p24.phase == "missed" or p24.phase == "flight") and (v30 and (p24.planKind == "kick" and (v_u_2.isMissPlan(v30) and not v_u_4.caught[v30.id]))) then
        v29 = v_u_2.outScale(v30, p27)
    elseif p24.phase == "hold" and v28.popAt then
        v29 = v_u_2.popScale((p27 - v28.popAt) / v_u_2.PopTime)
    end
    local v31 = workspace.CurrentCamera
    local v32 = not v31 and 0 or v_u_2.eyeFadeAt(p26, v31.CFrame.Position, v31.CFrame.LookVector)
    if p24.powerId and (p24.phase == "flight" and (v30 and p24.planKind == "kick")) then
        local v33 = v_u_3.hidden
        local v34 = p24.powerId
        v32 = math.max(v32, v33(v34, v30, p27))
    end
    v_u_21(p25, v29, v32)
    local v35
    if v32 < 0.5 then
        v35 = v29 > 0.3
    else
        v35 = false
    end
    return v35
end
return v6
