local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v3 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v4 = require(v3.Config)
local v_u_5 = require(v3.BallPath)
local v_u_6 = require(script.Parent.State)
local v_u_7 = require(script.Parent.Control)
local v8 = require(script.Parent.UIKit)
local v_u_9 = v4.VolleyFx
local v10 = v8.C
local v11 = {}
local v_u_12 = Instance.new("Attachment")
v_u_12.Name = "HussVolleyMark"
v_u_12.Parent = workspace.Terrain
local v_u_13 = Instance.new("BillboardGui")
v_u_13.Name = "HussVolleyMark"
v_u_13.Adornee = v_u_12
v_u_13.AlwaysOnTop = true
v_u_13.LightInfluence = 0
v_u_13.Size = UDim2.new(v_u_9.Size, v_u_9.MinPx, v_u_9.Size, v_u_9.MinPx)
v_u_13.ClipsDescendants = false
v_u_13.ResetOnSpawn = false
v_u_13.Enabled = false
local v14 = Instance.new("Frame")
v14.Size = UDim2.fromScale(1, 1)
v14.BackgroundTransparency = 1
v14.Parent = v_u_13
local v15 = Instance.new("Frame")
v15.AnchorPoint = Vector2.new(0.5, 0.5)
v15.Position = UDim2.fromScale(0.5, 0.5)
v15.Size = UDim2.fromScale(v_u_9.Diamond, v_u_9.Diamond)
v15.Rotation = 45
v15.BackgroundTransparency = 1
v15.Parent = v14
local v16 = Instance.new("UIStroke")
v16.Color = v10.ink
v16.Thickness = v_u_9.Edge
v16.Parent = v15
local v17 = Instance.new("Frame")
v17.Size = UDim2.fromScale(1, 1)
v17.BackgroundTransparency = 1
v17.Parent = v15
local v18 = Instance.new("UIStroke")
v18.Color = v10.volt
v18.Thickness = v_u_9.Thick
v18.Parent = v17
local v_u_19 = Instance.new("UIScale")
v_u_19.Parent = v15
local v_u_20 = nil
local v_u_21 = 0
local function v_u_28() -- name: draw
    -- upvalues: (copy) v_u_6, (copy) v_u_7, (copy) v_u_13, (ref) v_u_20, (copy) v_u_5, (ref) v_u_21, (copy) v_u_12, (copy) v_u_9, (copy) v_u_19
    local v22
    if v_u_6.tutorial and not v_u_6.tutorialVolley then
        v22 = nil
    else
        v22 = v_u_7.volleyRange()
    end
    local v23
    if v22 then
        v23 = v_u_6.balls[v22.ball]
    else
        v23 = v22
    end
    if v22 and (v23 and v22.lit) then
        local v24 = workspace:GetServerTimeNow()
        local v25
        if v23.phase == "flight" and v23.plan then
            v25 = v_u_5.drawAt(v23.plan, v24)
        else
            v25 = v23.lastPos
        end
        if v25 then
            if v22.ball ~= v_u_21 then
                v_u_21 = v22.ball
                v_u_20 = nil
            end
            v_u_12.WorldPosition = v25
            v_u_13.Enabled = true
            v_u_20 = v_u_20 or v24
            local v26 = (v24 - v_u_20) / v_u_9.PopTime
            local v27 = math.clamp(v26, 0, 1)
            v_u_19.Scale = 1 + v_u_9.Pop * (1 - v27) * (1 - v27)
        else
            v_u_13.Enabled = false
            v_u_20 = nil
        end
    else
        v_u_13.Enabled = false
        v_u_20 = nil
        return
    end
end
function v11.start() -- name: start
    -- upvalues: (copy) v_u_13, (copy) v_u_1, (copy) v_u_2, (copy) v_u_28
    v_u_13.Parent = v_u_1.LocalPlayer:WaitForChild("PlayerGui")
    v_u_2:BindToRenderStep("HussVolleyMark", Enum.RenderPriority.Camera.Value + 3, v_u_28)
end
return v11
