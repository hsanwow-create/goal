local v1 = game:GetService("RunService")
local v_u_2 = {}
v_u_2.__index = v_u_2
local v_u_3 = script
local v_u_4 = v1:IsServer()
local function v_u_11(p5, p6) -- name: waitEvent
    -- upvalues: (copy) v_u_3
    local v7 = os.clock()
    local v8 = nil
    local v9 = p6 and "UnreliableRemoteEvent" or "RemoteEvent"
    while task.wait() and (not v8 and os.clock() - v7 < 120) do
        for _, v10 in v_u_3:GetChildren() do
            if not v10:IsA(v9) or v10.Name ~= p5 then
                continue
            end
            v8 = v10
        end
    end
    if not v8 then
        warn((("Cannot find %* event!"):format(p5)))
    end
    return v8
end
function v_u_2.new(p12, p13) -- name: new
    -- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_3, (copy) v_u_11
    local v14 = v_u_2
    local v15 = setmetatable({}, v14)
    v15.name = p12
    if not v_u_4 then
        v16 = v_u_11(p12, p13)
        v15.event = v16
        v15.middlewares = {}
        v15.connections = {}
        v15:_setup()
        return v15
    end
    local v16 = Instance.new(p13 and "UnreliableRemoteEvent" or "RemoteEvent")
    v16.Name = p12
    v16.Parent = v_u_3
    if v16 then
        v15.event = v16
        v15.middlewares = {}
        v15.connections = {}
        v15:_setup()
        return v15
    end
    v16 = v_u_11(p12, p13)
    v15.event = v16
    v15.middlewares = {}
    v15.connections = {}
    v15:_setup()
    return v15
end
function v_u_2._execute(_, p17, p18, ...) -- name: _execute
    for _, v19 in p17 do
        if not p18 or v19(...) then
            continue
        end
        return false
    end
    return true
end
function v_u_2._setup(p_u_20) -- name: _setup
    -- upvalues: (copy) v_u_4
    local v21 = v_u_4 and "OnServerEvent" or "OnClientEvent"
    p_u_20.event[v21]:Connect(function(...)
        -- upvalues: (copy) p_u_20
        if p_u_20:_execute(p_u_20.middlewares, true, ...) then
            p_u_20:_execute(p_u_20.connections, false, ...)
        end
    end)
end
function v_u_2.broadcast(p22, ...) -- name: broadcast
    -- upvalues: (copy) v_u_4
    local v23 = v_u_4
    assert(v23, "Cannot use this method on client.")
    p22.event:FireAllClients(...)
    return p22
end
function v_u_2.multicast(p24, p25, ...) -- name: multicast
    -- upvalues: (copy) v_u_4
    local v26 = typeof(p25) == "table"
    assert(v26, "Players must be a table.")
    local v27 = v_u_4
    assert(v27, "Cannot use this method on client.")
    for _, v28 in p25 do
        p24.event:FireClient(v28, ...)
    end
    return p24
end
function v_u_2.unicast(p29, p30, ...) -- name: unicast
    -- upvalues: (copy) v_u_4
    local v31 = v_u_4
    assert(v31, "Cannot use this method on client.")
    p29.event:FireClient(p30, ...)
    return p29
end
function v_u_2.send(p32, ...) -- name: send
    -- upvalues: (copy) v_u_4
    local v33 = not v_u_4
    assert(v33, "Cannot use this method on server.")
    p32.event:FireServer(...)
    return p32
end
function v_u_2.use(p34, p35) -- name: use
    local v36 = typeof(p35) == "function"
    assert(v36, "Callback must be a function")
    local v37 = p34.middlewares
    table.insert(v37, p35)
    return p34
end
function v_u_2.on(p38, p39) -- name: on
    local v40 = typeof(p39) == "function"
    assert(v40, "Callback must be a function")
    local v41 = p38.connections
    table.insert(v41, p39)
    return p38
end
function v_u_2.destroy(p42) -- name: destroy
    p42.event:Destroy()
    local v43 = p42.connections
    table.clear(v43)
    local v44 = p42.middlewares
    table.clear(v44)
    table.clear(p42)
    setmetatable(p42, nil)
end
return v_u_2
