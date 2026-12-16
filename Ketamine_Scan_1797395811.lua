local v_u_1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("TweenService")
local function v_u_6(p3, p4) -- name: resolvePath
    for _, v5 in ipairs(p4) do
        p3 = p3:FindFirstChild(v5)
        if p3 then
            continue
        end
        return nil
    end
    return p3
end
local v_u_7 = {}
v_u_7.__index = v_u_7
function v_u_7.new(p8, p9) -- name: new
    -- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_1
    local v10 = p9.monster
    local v11 = v_u_7
    local v12 = setmetatable({}, v11)
    v12.cfg = v10
    v12.angleIndex = 1
    local v13 = Instance.new("ViewportFrame")
    v13.Name = "MonsterViewport"
    v13.BackgroundTransparency = 1
    v13.Size = UDim2.fromScale(1, 1)
    v13.Parent = p8
    v13.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    v13.Ambient = Color3.fromRGB(21, 21, 21)
    v13.LightColor = Color3.fromRGB(255, 255, 255)
    v12.instance = v13
    local v14 = Instance.new("WorldModel")
    v14.Parent = v13
    v12.worldModel = v14
    local v15 = Instance.new("Camera")
    v15.FieldOfView = v10.fov
    v15.Parent = v13
    v13.CurrentCamera = v15
    v12.camera = v15
    local v16 = v_u_6(v_u_1, v10.path)
    local v17
    if v16 then
        v17 = v16:Clone()
    else
        warn("[MainMenu] \208\157\208\181 \208\189\208\176\208\185\208\180\208\181\208\189\208\176 \208\188\208\190\208\180\208\181\208\187\209\140 \208\188\208\190\208\189\209\129\209\130\209\128\208\176 \208\191\208\190 \208\191\209\131\209\130\208\184 ReplicatedStorage." .. table.concat(v10.path, "."))
        v17 = Instance.new("Model")
        v17.Name = "BonBon_Placeholder"
        local v18 = Instance.new("Part")
        v18.Name = "Placeholder"
        v18.Size = Vector3.new(2, 5, 1)
        v18.Color = Color3.fromRGB(120, 20, 20)
        v18.Anchored = true
        v18.CFrame = CFrame.new(0, 2.5, 0)
        v18.Parent = v17
        v17.PrimaryPart = v18
    end
    v17.Parent = v14
    v12.model = v17
    local v19 = v17.PrimaryPart or v17:FindFirstChildWhichIsA("BasePart", true)
    if v19 then
        local v20 = Instance.new("PointLight")
        v20.Brightness = 2
        v20.Range = 20
        v20.Color = Color3.fromRGB(255, 235, 210)
        v20.Parent = v19
    end
    v12:setAngle(1, true)
    v12:_playIdleAnimation()
    return v12
end
function v_u_7._playIdleAnimation(p21) -- name: _playIdleAnimation
    if p21.cfg.idleAnimationId == "" then
        return
    else
        local v22 = p21.model:FindFirstChildWhichIsA("Humanoid") or p21.model:FindFirstChildWhichIsA("AnimationController")
        if v22 then
            local v_u_23 = v22:FindFirstChildWhichIsA("Animator")
            if not v_u_23 then
                v_u_23 = Instance.new("Animator")
                v_u_23.Parent = v22
            end
            local v_u_24 = Instance.new("Animation")
            v_u_24.AnimationId = p21.cfg.idleAnimationId
            local function v25()
                -- upvalues: (ref) v_u_23, (copy) v_u_24
                return v_u_23:LoadAnimation(v_u_24)
            end
            local v26, v27 = pcall(v25)
            if v26 and v27 then
                v27.Looped = true
                v27:Play()
                p21.idleTrack = v27
            end
        end
    end
end
function v_u_7.setAngle(p28, p29, p30) -- name: setAngle
    -- upvalues: (copy) v_u_2
    local v31 = p28.cfg.angles[p29]
    if v31 then
        p28.angleIndex = p29
        if p30 then
            p28.camera.CFrame = v31.cframe
        else
            v_u_2:Create(p28.camera, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                ["CFrame"] = v31.cframe
            }):Play()
        end
    else
        return
    end
end
function v_u_7.switchAngle(p32) -- name: switchAngle
    p32:setAngle(p32.angleIndex % #p32.cfg.angles + 1, true)
end
function v_u_7.scare(p_u_33) -- name: scare
    -- upvalues: (copy) v_u_2
    local v_u_34 = p_u_33.camera.CFrame
    local v35 = {
        ["CFrame"] = v_u_34 * CFrame.new(0, 0, -1.2)
    }
    v_u_2:Create(p_u_33.camera, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v35):Play()
    task.delay(0.18, function()
        -- upvalues: (copy) p_u_33, (copy) v_u_34
        if p_u_33.camera then
            p_u_33.camera.CFrame = v_u_34
        end
    end)
end
function v_u_7.pause(p36) -- name: pause
    if p36.idleTrack then
        p36.idleTrack:Stop()
    end
    p36.instance.Visible = false
end
function v_u_7.resume(p37) -- name: resume
    p37.instance.Visible = true
    if p37.idleTrack then
        p37.idleTrack:Play()
    end
end
function v_u_7.destroy(p38) -- name: destroy
    if p38.idleTrack then
        p38.idleTrack:Stop()
    end
    p38.instance:Destroy()
end
return v_u_7
