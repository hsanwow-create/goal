local v_u_18 = {
    ["Where"] = {
        ["ASH"] = { 39.04, -77.49, "Ashburn" },
        ["IAD"] = { 38.95, -77.45, "Washington Dulles" },
        ["LGA"] = { 40.78, -73.87, "New York" },
        ["CMH"] = { 39.96, -82.99, "Columbus" },
        ["CHI"] = { 41.88, -87.63, "Chicago" },
        ["ORD"] = { 41.98, -87.9, "Chicago O\'Hare" },
        ["ATL"] = { 33.75, -84.39, "Atlanta" },
        ["MIA"] = { 25.79, -80.29, "Miami" },
        ["DFW"] = { 32.9, -97.04, "Dallas" },
        ["QRO"] = { 20.59, -100.39, "Quer\195\169taro" },
        ["LAX"] = { 33.94, -118.41, "Los Angeles" },
        ["SFO"] = { 37.62, -122.38, "San Francisco" },
        ["PDX"] = { 45.59, -122.6, "Portland" },
        ["SEA"] = { 47.45, -122.31, "Seattle" },
        ["GRU"] = { -23.43, -46.47, "S\195\163o Paulo" },
        ["BUE"] = { -34.6, -58.38, "Buenos Aires" },
        ["SCL"] = { -33.39, -70.79, "Santiago" },
        ["LIM"] = { -12.02, -77.11, "Lima" },
        ["LHR"] = { 51.47, -0.45, "London" },
        ["DUB"] = { 53.42, -6.27, "Dublin" },
        ["AMS"] = { 52.31, 4.76, "Amsterdam" },
        ["CDG"] = { 49.01, 2.55, "Paris" },
        ["FRA"] = { 50.04, 8.56, "Frankfurt" },
        ["ZRH"] = { 47.46, 8.55, "Zurich" },
        ["MXP"] = { 45.63, 8.72, "Milan" },
        ["WAW"] = { 52.17, 20.97, "Warsaw" },
        ["ATH"] = { 37.94, 23.94, "Athens" },
        ["IST"] = { 41.26, 28.74, "Istanbul" },
        ["TLV"] = { 32.01, 34.89, "Tel Aviv" },
        ["CPT"] = { -33.97, 18.6, "Cape Town" },
        ["BOM"] = { 19.09, 72.87, "Mumbai" },
        ["SIN"] = { 1.36, 103.99, "Singapore" },
        ["KUL"] = { 2.74, 101.71, "Kuala Lumpur" },
        ["CGK"] = { -6.13, 106.66, "Jakarta" },
        ["NRT"] = { 35.77, 140.39, "Tokyo" },
        ["KIX"] = { 34.43, 135.24, "Osaka" },
        ["SYD"] = { -33.94, 151.18, "Sydney" }
    },
    ["known"] = function(p1) -- name: known
        local v2
        if type(p1) == "string" and p1 ~= "" then
            v2 = p1 ~= "?"
        else
            v2 = false
        end
        return v2
    end,
    ["km"] = function(p3, p4) -- name: km
        -- upvalues: (copy) v_u_18
        if p3 == p4 then
            return 0
        end
        local v5 = v_u_18.Where[p3]
        local v6 = v_u_18.Where[p4]
        if not (v5 and v6) then
            return nil
        end
        local v7 = v5[1] * 0.017453292519943295
        local v8 = v6[1] * 0.017453292519943295
        local v9 = v8 - v7
        local v10 = (v6[2] - v5[2]) * 0.017453292519943295
        local v11 = v9 / 2
        local v12 = math.sin(v11) ^ 2
        local v13 = math.cos(v7) * math.cos(v8)
        local v14 = v10 / 2
        local v15 = v12 + v13 * math.sin(v14) ^ 2
        local v16 = math.sqrt(v15)
        local v17 = math.min(1, v16)
        return math.asin(v17) * 12742
    end
}
return v_u_18
