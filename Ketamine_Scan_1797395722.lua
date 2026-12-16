local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ProximityPromptService")
local v_u_3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("TweenService")
local v_u_5 = {}
v_u_5.__index = v_u_5
local v_u_6 = v1.LocalPlayer
local v_u_7 = TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v_u_8 = {
    [Enum.KeyCode.ButtonA] = "A",
    [Enum.KeyCode.ButtonB] = "B",
    [Enum.KeyCode.ButtonX] = "X",
    [Enum.KeyCode.ButtonY] = "Y"
}
function v_u_5.new() -- name: new
    -- upvalues: (copy) v_u_5, (copy) v_u_3
    local v9 = v_u_5
    local v10 = setmetatable({}, v9)
    v10.template = v_u_3:WaitForChild("Assets"):WaitForChild("Sabotage"):WaitForChild("Prompt")
    return v10
end
function v_u_5._show(p11, p_u_12, p13) -- name: _show
    -- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_4, (copy) v_u_7
    local v_u_14 = p11.template:Clone()
    local v15 = v_u_14.Panel
    local v_u_16 = v15.Fill
    v_u_14.Adornee = p_u_12.Parent
    local v17 = v15.Key.Label
    local v18
    if p13 == Enum.ProximityPromptInputType.Gamepad then
        v18 = v_u_8[p_u_12.GamepadKeyCode] or p_u_12.GamepadKeyCode.Name:gsub("^Button", "")
    else
        v18 = p13 == Enum.ProximityPromptInputType.Touch and "TAP" or p_u_12.KeyboardKeyCode.Name
    end
    v17.Text = v18
    v15.Action.Text = p_u_12.ActionText
    v15.Object.Text = p_u_12.ObjectText
    v15.Scale.Scale = 0.85
    v_u_14.Parent = v_u_6:WaitForChild("PlayerGui")
    v_u_4:Create(v15.Scale, v_u_7, {
        ["Scale"] = 1
    }):Play()
    local v_u_19 = nil
    local function v20() -- name: resetFill
        -- upvalues: (ref) v_u_19, (copy) v_u_16
        if v_u_19 then
            v_u_19:Cancel()
            v_u_19 = nil
        end
        v_u_16.Size = UDim2.fromScale(0, 1)
    end
    local v_u_21 = {}
    local v22 = p_u_12.PromptButtonHoldBegan
    local function v23()
        -- upvalues: (ref) v_u_19, (copy) v_u_16, (ref) v_u_4, (copy) p_u_12
        if v_u_19 then
            v_u_19:Cancel()
            v_u_19 = nil
        end
        v_u_16.Size = UDim2.fromScale(0, 1)
        v_u_19 = v_u_4:Create(v_u_16, TweenInfo.new(p_u_12.HoldDuration, Enum.EasingStyle.Linear), {
            ["Size"] = UDim2.fromScale(1, 1)
        })
        v_u_19:Play()
    end
    table.insert(v_u_21, v22:Connect(v23))
    local v24 = p_u_12.PromptButtonHoldEnded
    table.insert(v_u_21, v24:Connect(v20))
    local v25 = p_u_12.Triggered
    table.insert(v_u_21, v25:Connect(v20))
    if p13 == Enum.ProximityPromptInputType.Touch then
        local v26 = v15.Button.InputBegan
        table.insert(v_u_21, v26:Connect(function(p27)
            -- upvalues: (copy) p_u_12
            if p27.UserInputType == Enum.UserInputType.Touch or p27.UserInputType == Enum.UserInputType.MouseButton1 then
                p_u_12:InputHoldBegin()
            end
        end))
        local v28 = v15.Button.InputEnded
        table.insert(v_u_21, v28:Connect(function(p29)
            -- upvalues: (copy) p_u_12
            if p29.UserInputType == Enum.UserInputType.Touch or p29.UserInputType == Enum.UserInputType.MouseButton1 then
                p_u_12:InputHoldEnd()
            end
        end))
    else
        v15.Button.Visible = false
    end
    local function v31() -- name: hide
        -- upvalues: (copy) v_u_21, (ref) v_u_19, (copy) v_u_16, (copy) v_u_14
        for _, v30 in v_u_21 do
            v30:Disconnect()
        end
        if v_u_19 then
            v_u_19:Cancel()
            v_u_19 = nil
        end
        v_u_16.Size = UDim2.fromScale(0, 1)
        v_u_14:Destroy()
    end
    local v32 = p_u_12.PromptHidden
    table.insert(v_u_21, v32:Once(v31))
    local v33 = p_u_12.Destroying
    table.insert(v_u_21, v33:Once(v31))
end
function v_u_5.init(p_u_34) -- name: init
    -- upvalues: (copy) v_u_2
    v_u_2.PromptShown:Connect(function(p35, p36)
        -- upvalues: (copy) p_u_34
        if p35.Name == "RepairPrompt" and p35.Style == Enum.ProximityPromptStyle.Custom then
            p_u_34:_show(p35, p36)
        end
    end)
end
return v_u_5
