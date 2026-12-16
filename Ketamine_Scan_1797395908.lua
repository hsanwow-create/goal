game:GetService("UserInputService")
local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = shared.liar
local v_u_3 = nil
local v_u_4 = {}
function v_u_1.new() -- name: new
    -- upvalues: (copy) v_u_1
    local v5 = v_u_1
    return setmetatable({}, v5)
end
function v_u_1.equipWeapon(_, p6, p7) -- name: equipWeapon
    -- upvalues: (ref) v_u_3, (copy) v_u_4
    if v_u_3 then
        v_u_3.Destroy(p7)
        v_u_3 = nil
    end
    if v_u_4[p6.name] then
        v_u_3 = v_u_4[p6.name]
        v_u_3.new(p6, p7)
    end
end
function v_u_1.useWeapon(_, p8) -- name: useWeapon
    -- upvalues: (ref) v_u_3
    if v_u_3 then
        v_u_3.use(p8)
    end
end
function v_u_1.init(p9) -- name: init
    -- upvalues: (copy) v_u_2, (copy) v_u_4
    p9._inputController = v_u_2.controller("InputController")
    for _, v10 in script:GetChildren() do
        v_u_4[v10.Name] = require(v10)
    end
end
return v_u_1
