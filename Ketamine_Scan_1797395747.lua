local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = shared.liar
local v_u_3 = v_u_2.cfg("Servers")
function v_u_1.new(p4, p5) -- name: new
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    local v6 = v_u_1
    local v_u_7 = setmetatable({}, v6)
    v_u_7.frame = p4
    v_u_7.servers = p5
    v_u_7.closed = v_u_2.lib("signal").new()
    local v8 = p4:WaitForChild("Base")
    v_u_7.wrapper = v8.Body.Items.Wrapper
    v_u_7.template = v_u_7.wrapper.Template
    v_u_7.template.Visible = false
    v_u_7.joinText = v_u_7.template.Join.Label.Text
    v8.Header.Right.Exit.Trigger.Activated:Connect(function()
        -- upvalues: (copy) v_u_7
        v_u_7.closed:fire()
    end)
    p4.Visible = false
    return v_u_7
end
function v_u_1._card(p_u_9, p_u_10, p11) -- name: _card
    -- upvalues: (copy) v_u_3
    local v12 = p_u_9.template:Clone()
    v12.Name = p_u_10.key
    v12.LayoutOrder = p11
    v12.Title.Text = p_u_10.name or string.upper(p_u_10.key)
    v12.Description.Text = p_u_10.description or ""
    local v13 = p_u_10.banner
    local v14
    if v13 == nil then
        v14 = nil
    elseif type(v13) == "number" or tostring(v13):match("^%d+$") then
        v14 = "rbxassetid://" .. v13
    else
        v14 = tostring(v13)
    end
    if v14 then
        v12.Preview.Image.Image = v14
    end
    local v_u_15 = v12.Join.Label
    v12.Join.Trigger.Activated:Connect(function()
        -- upvalues: (copy) p_u_9, (copy) v_u_15, (ref) v_u_3, (copy) p_u_10
        if not p_u_9.servers.joining then
            v_u_15.Text = v_u_3.text.connecting
            p_u_9.servers:join(p_u_10.key, function(p16)
                -- upvalues: (ref) v_u_15, (ref) p_u_9
                if not p16 and v_u_15.Parent then
                    v_u_15.Text = p_u_9.joinText
                end
            end)
        end
    end)
    v12.Visible = true
    v12.Parent = p_u_9.wrapper
end
function v_u_1._build(p17) -- name: _build
    -- upvalues: (copy) v_u_3
    for _, v18 in p17.wrapper:GetChildren() do
        if not v18:IsA("GuiObject") or v18 == p17.template then
            continue
        end
        v18:Destroy()
    end
    for v19, v20 in v_u_3.list or {} do
        if not p17.servers:canJoin(v20.key) then
            continue
        end
        p17:_card(v20, v19)
    end
end
function v_u_1.show(p21) -- name: show
    p21:_build()
    p21.frame.Visible = true
end
function v_u_1.hide(p22) -- name: hide
    p22.frame.Visible = false
end
return v_u_1
