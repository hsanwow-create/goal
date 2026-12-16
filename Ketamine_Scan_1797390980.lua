local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v3 = v1:WaitForChild("Shared")
local v4 = require(v3:WaitForChild("Config"))
local v_u_5 = require(v3:WaitForChild("Arena"))
local v_u_6 = require(script.Parent.UIKit)
local v_u_7 = require(script.Parent.SocialAsks)
local v_u_8 = v_u_6.C
local v_u_9 = v4.Social.IdeasBox
local v10 = {}
local function v_u_18(p11, p12, p13, p14, p15, p16) -- name: part
    local v17 = Instance.new("Part")
    v17.Name = p12
    v17.Size = p13
    v17.CFrame = p14
    v17.Color = p15
    v17.Material = Enum.Material.SmoothPlastic
    v17.Anchored = true
    v17.CastShadow = false
    v17.TopSurface = Enum.SurfaceType.Smooth
    v17.BottomSurface = Enum.SurfaceType.Smooth
    if p16 then
        v17.Shape = Enum.PartType.Cylinder
    end
    v17.Parent = p11
    return v17
end
local function v_u_28(p19, p_u_20) -- name: dress
    -- upvalues: (copy) v_u_6, (copy) v_u_8, (copy) v_u_9, (copy) v_u_7, (copy) v_u_2
    local v_u_21 = Instance.new("BillboardGui")
    v_u_21.Name = "Bubble"
    v_u_21.Size = UDim2.fromOffset(54, 54)
    v_u_21.StudsOffsetWorldSpace = Vector3.new(0, p_u_20, 0)
    v_u_21.MaxDistance = 70
    v_u_21.LightInfluence = 0
    v_u_21.Adornee = p19
    v_u_21.Parent = p19
    local v22 = v_u_6.disc(v_u_21, 54, v_u_8.ink, 4, v_u_8.volt)
    v_u_6.spotIcon(v22, "talk", 30)
    local v23 = Instance.new("ProximityPrompt")
    v23.ActionText = "TELL US"
    v23.ObjectText = "IDEAS?"
    v23.HoldDuration = 0
    v23.MaxActivationDistance = v_u_9.Reach
    v23.RequiresLineOfSight = false
    v23.Parent = p19
    v23.Triggered:Connect(v_u_7.feedback)
    v_u_2.RenderStepped:Connect(function()
        -- upvalues: (copy) v_u_21, (copy) p_u_20
        local v24 = v_u_21
        local v25 = p_u_20
        local v26 = os.clock() * 2.4
        local v27 = v25 + math.sin(v26) * 0.15
        v24.StudsOffsetWorldSpace = Vector3.new(0, v27, 0)
    end)
end
local function v_u_57(p29) -- name: build
    -- upvalues: (copy) v_u_28, (copy) v_u_9, (copy) v_u_8, (copy) v_u_18, (copy) v_u_6
    local v30 = p29.Parent
    if v30 then
        v30 = p29.Parent:FindFirstChild("Mailbox")
    end
    if v30 and v30:IsA("BasePart") then
        v_u_28(v30, v30.Size.Y / 2 + 1.4)
    else
        local v31 = p29.Position.Y + p29.Size.Y / 2
        local v32 = p29.Position.X + v_u_9.X
        local v33 = p29.Position.Z + v_u_9.Z
        local v34 = Vector3.new(v32, v31, v33)
        local v35 = Vector3.new(-0, -0, -1)
        local v36 = p29:FindFirstChild("Slot_IdeasBox")
        if v36 and v36:IsA("Attachment") then
            local v37 = v36.WorldPosition.X
            local v38 = v36.WorldPosition.Z
            v34 = Vector3.new(v37, v31, v38)
            local v39 = v36.WorldCFrame.LookVector * Vector3.new(1, 0, 1)
            if v39.Magnitude > 0.5 then
                v35 = v39.Unit
            end
        end
        local v40 = CFrame.lookAt(v34, v34 + v35)
        local v41 = Instance.new("Model")
        v41.Name = "IdeasBox"
        local v42 = CFrame.Angles(0, 0, 1.5707963267948966)
        local v43 = v40 * CFrame.new(0, 0.03, 0)
        local v44 = v_u_8.ink
        local v45 = Instance.new("Part")
        v45.Name = "Foot"
        v45.Size = Vector3.new(1.4, 0.12, 1.4)
        v45.CFrame = v43
        v45.Color = v44
        v45.Material = Enum.Material.SmoothPlastic
        v45.Anchored = true
        v45.CastShadow = false
        v45.TopSurface = Enum.SurfaceType.Smooth
        v45.BottomSurface = Enum.SurfaceType.Smooth
        v45.Parent = v41
        v_u_18(v41, "Post", Vector3.new(1.5, 0.45, 0.45), v40 * CFrame.new(0, 0.84, 0) * v42, v_u_8.ink, true)
        local v46 = v40 * CFrame.new(0, 2.4, 0)
        local v47 = v_u_8.volt
        local v48 = Instance.new("Part")
        v48.Name = "Body"
        v48.Size = Vector3.new(1.9, 1.8, 1.3)
        v48.CFrame = v46
        v48.Color = v47
        v48.Material = Enum.Material.SmoothPlastic
        v48.Anchored = true
        v48.CastShadow = false
        v48.TopSurface = Enum.SurfaceType.Smooth
        v48.BottomSurface = Enum.SurfaceType.Smooth
        v48.Parent = v41
        v_u_18(v41, "Dome", Vector3.new(1.84, 1.3, 1.3), v40 * CFrame.new(0, 3.3, 0), v_u_8.volt, true)
        local v49 = v40 * CFrame.new(0, 2.95, -0.66)
        local v50 = v_u_8.ink
        local v51 = Instance.new("Part")
        v51.Name = "Slot"
        v51.Size = Vector3.new(1.1, 0.16, 0.1)
        v51.CFrame = v49
        v51.Color = v50
        v51.Material = Enum.Material.SmoothPlastic
        v51.Anchored = true
        v51.CastShadow = false
        v51.TopSurface = Enum.SurfaceType.Smooth
        v51.BottomSurface = Enum.SurfaceType.Smooth
        v51.Parent = v41
        local v52 = v40 * CFrame.new(0, 2.2, -0.67)
        local v53 = v_u_8.frame
        local v54 = Instance.new("Part")
        v54.Name = "Sign"
        v54.Size = Vector3.new(1.5, 0.7, 0.08)
        v54.CFrame = v52
        v54.Color = v53
        v54.Material = Enum.Material.SmoothPlastic
        v54.Anchored = true
        v54.CastShadow = false
        v54.TopSurface = Enum.SurfaceType.Smooth
        v54.BottomSurface = Enum.SurfaceType.Smooth
        v54.Parent = v41
        local v55 = Instance.new("SurfaceGui")
        v55.Face = Enum.NormalId.Front
        v55.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
        v55.PixelsPerStud = 100
        v55.LightInfluence = 0
        v55.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        v55.Parent = v54
        local v56 = v_u_6.text(v55, "Ideas?", 50, {
            ["colour"] = nil,
            ["shadow"] = 0,
            ["colour"] = v_u_8.ink
        })
        v56.Size = UDim2.fromScale(1, 1)
        v56.TextWrapped = true
        v56.TextScaled = true
        v41.Parent = workspace
        v_u_28(v48, 1.9)
    end
end
function v10.start() -- name: start
    -- upvalues: (copy) v_u_5, (copy) v_u_57
    task.spawn(function()
        -- upvalues: (ref) v_u_5, (ref) v_u_57
        v_u_57((workspace:WaitForChild("Map"):WaitForChild("Pitches"):WaitForChild(v_u_5.hubName()):WaitForChild("BoxFloor")))
    end)
end
return v10
