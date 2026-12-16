local v_u_1 = shared.liar
local v2 = v_u_1.cfg("enum")
local function v_u_6(p_u_3, p4) -- name: bindHold
    -- upvalues: (copy) v_u_1
    local v_u_5 = v_u_1.controller("KeybindController"):findKeybind(p4)
    if v_u_5 then
        p_u_3.activated:connect(function()
            -- upvalues: (copy) v_u_5
            v_u_5:activate()
        end)
        p_u_3.deactivated:connect(function()
            -- upvalues: (copy) v_u_5
            v_u_5:deactivate()
        end)
        v_u_5.activated:connect(function()
            -- upvalues: (copy) p_u_3
            p_u_3:select(true)
        end)
        v_u_5.deactivated:connect(function()
            -- upvalues: (copy) p_u_3
            p_u_3:select(false)
        end)
    end
end
local function v_u_11(p_u_7, p8) -- name: bindToggle
    -- upvalues: (copy) v_u_1
    local v_u_9 = v_u_1.controller("KeybindController"):findKeybind(p8)
    if v_u_9 then
        p_u_7.toggled:connect(function(p10)
            -- upvalues: (copy) v_u_9
            if p10 then
                v_u_9:activate()
            else
                v_u_9:deactivate()
            end
        end)
        v_u_9.activated:connect(function()
            -- upvalues: (copy) p_u_7
            p_u_7:select(true)
            p_u_7:set(true)
        end)
        v_u_9.deactivated:connect(function()
            -- upvalues: (copy) p_u_7
            p_u_7:select(false)
            p_u_7:set(false)
        end)
    end
end
local v12 = {}
local v15 = {
    ["style"] = {
        ["image"] = "rbxassetid://2769398451",
        ["behavior"] = nil,
        ["size"] = 76,
        ["offset"] = nil,
        ["behavior"] = v2.mobile_button_behavior.holdable,
        ["offset"] = UDim2.fromOffset(-138, -170)
    },
    ["callback"] = function(p13) -- name: callback
        -- upvalues: (copy) v_u_6
        v_u_6(p13, "tool/action")
    end,
    ["visible"] = function() -- name: visible
        -- upvalues: (copy) v_u_1
        return v_u_1.controller("LoadoutController"):canUseEquipped()
    end,
    ["watch"] = function(p14) -- name: watch
        -- upvalues: (copy) v_u_1
        v_u_1.controller("LoadoutController").equippedChanged:connect(p14)
    end
}
v12["tool/action"] = v15
local v17 = {
    ["style"] = {
        ["image"] = "rbxassetid://82762939366434",
        ["behavior"] = nil,
        ["size"] = 56,
        ["offset"] = nil,
        ["behavior"] = v2.mobile_button_behavior.toggleable,
        ["offset"] = UDim2.fromOffset(-202, -138)
    },
    ["callback"] = function(p16) -- name: callback
        -- upvalues: (copy) v_u_11
        v_u_11(p16, "movement/sprinting")
    end
}
v12["movement/sprinting"] = v17
local v20 = {
    ["style"] = {
        ["image"] = "rbxassetid://104029833948407",
        ["behavior"] = nil,
        ["size"] = 52,
        ["offset"] = nil,
        ["behavior"] = v2.mobile_button_behavior.clickable,
        ["offset"] = UDim2.fromOffset(-160, -80)
    },
    ["callback"] = function(p_u_18) -- name: callback
        -- upvalues: (copy) v_u_1
        local v_u_19 = v_u_1.controller("KeybindController"):findKeybind("movement/sliding")
        if v_u_19 then
            p_u_18.clicked:connect(function()
                -- upvalues: (copy) v_u_19, (copy) p_u_18
                v_u_19:activate()
                p_u_18:select(true)
                task.delay(0.1, function()
                    -- upvalues: (ref) v_u_19, (ref) p_u_18
                    v_u_19:deactivate()
                    p_u_18:select(false)
                end)
            end)
        end
    end
}
v12["movement/sliding"] = v20
local v24 = {
    ["style"] = {
        ["behavior"] = nil,
        ["size"] = 50,
        ["offset"] = nil,
        ["behavior"] = v2.mobile_button_behavior.clickable,
        ["offset"] = UDim2.fromOffset(-230, -230)
    },
    ["callback"] = function(p_u_21) -- name: callback
        -- upvalues: (copy) v_u_1
        local v_u_22 = v_u_1.controller("KeybindController"):findKeybind("hammer/rotate")
        if v_u_22 then
            p_u_21.clicked:connect(function()
                -- upvalues: (copy) v_u_22, (copy) p_u_21
                v_u_22:activate()
                p_u_21:select(true)
                task.delay(0.1, function()
                    -- upvalues: (ref) v_u_22, (ref) p_u_21
                    v_u_22:deactivate()
                    p_u_21:select(false)
                end)
            end)
        end
    end,
    ["visible"] = function() -- name: visible
        -- upvalues: (copy) v_u_1
        return v_u_1.controller("LoadoutController"):getEquippedAction() == "hammer"
    end,
    ["watch"] = function(p23) -- name: watch
        -- upvalues: (copy) v_u_1
        v_u_1.controller("LoadoutController").equippedChanged:connect(p23)
    end
}
v12["hammer/rotate"] = v24
local v27 = {
    ["style"] = {
        ["image"] = "rbxassetid://11713358131",
        ["behavior"] = nil,
        ["size"] = 44,
        ["offset"] = nil,
        ["behavior"] = v2.mobile_button_behavior.clickable,
        ["offset"] = UDim2.fromOffset(-70, -310)
    },
    ["callback"] = function(p_u_25) -- name: callback
        -- upvalues: (copy) v_u_1
        local v_u_26 = v_u_1.controller("KeybindController"):findKeybind("emote/wheel")
        if v_u_26 then
            p_u_25.clicked:connect(function()
                -- upvalues: (copy) v_u_26, (copy) p_u_25
                v_u_26:activate()
                p_u_25:select(true)
                task.delay(0.1, function()
                    -- upvalues: (ref) v_u_26, (ref) p_u_25
                    v_u_26:deactivate()
                    p_u_25:select(false)
                end)
            end)
        end
    end
}
v12["emote/wheel"] = v27
local v32 = {
    ["style"] = {
        ["image"] = "rbxassetid://7129955849",
        ["behavior"] = nil,
        ["size"] = 56,
        ["offset"] = nil,
        ["behavior"] = v2.mobile_button_behavior.clickable,
        ["offset"] = UDim2.fromOffset(-70, -240)
    },
    ["callback"] = function(p_u_28) -- name: callback
        -- upvalues: (copy) v_u_1
        local v_u_29 = v_u_1.controller("KeybindController"):findKeybind("action/push")
        if v_u_29 then
            p_u_28.clicked:connect(function()
                -- upvalues: (copy) v_u_29, (copy) p_u_28
                v_u_29:activate()
                p_u_28:select(true)
                task.delay(0.1, function()
                    -- upvalues: (ref) v_u_29, (ref) p_u_28
                    v_u_29:deactivate()
                    p_u_28:select(false)
                end)
            end)
        end
        local v_u_30 = p_u_28.instance:FindFirstChild("Icon")
        v_u_1.controller("PushController").cooldownChanged:connect(function(p31)
            -- upvalues: (copy) v_u_30
            if v_u_30 then
                v_u_30.ImageTransparency = p31 > 0 and 0.65 or 0
            end
        end)
    end
}
v12["action/push"] = v32
return v12
