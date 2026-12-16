local v1 = {}
local v_u_2 = shared.liar
local v_u_3 = false
function v1.new(_, p4) -- name: new
    -- upvalues: (ref) v_u_3, (copy) v_u_2
    v_u_3 = true
    v_u_2.controller("RadarController"):wear(p4)
end
function v1.Destroy() -- name: Destroy
    -- upvalues: (ref) v_u_3, (copy) v_u_2
    if v_u_3 then
        v_u_3 = false
        v_u_2.controller("RadarController"):unwear()
    end
end
function v1.use(_) -- name: use end
return v1
