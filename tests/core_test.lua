local T = {}

local function Line(ns)
    local t = WOW.find(ns.strip, function(o) return o.kind == "FontString" end)
    return (t.text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")), t.text
end
local function Click(ns, key)
    if not (_G.SlimStripFrame and _G.SlimStripFrame:IsShown()) then ns.Toggle() end
    local want = ns.L["SHOW_" .. key]
    local n = 0
    for _, o in ipairs(_G.SlimStripFrame.children) do
        if o.kind == "CheckButton" then n = n + 1 end
        if o.text == want then break end
    end
    local i = 0
    for _, o in ipairs(_G.SlimStripFrame.children) do
        if o.kind == "CheckButton" then
            i = i + 1
            if i == n then o:SetChecked(not o:GetChecked()) o:Click() return end
        end
    end
end

T["enseña los cinco datos"] = function(ns, WOW)
    WOW.money = 1234567
    WOW.fire("PLAYER_MONEY")
    local s = Line(ns)
    local L = ns.L
    for _, piece in ipairs({ "1230000c", L.DURABILITY:format(15), L.BAGS:format(7), L.FPS:format(60), L.LATENCY:format(60) }) do
        assert(s:find(piece, 1, true), piece .. " no está en " .. s)
    end
end

T["la durabilidad baja sale en rojo"] = function(ns)
    local _, raw = Line(ns)
    assert(raw:find("|cffff4040" .. ns.L.DURABILITY:format(15), 1, true), raw)
end

T["el oro cambia con su evento"] = function(ns, WOW)
    WOW.money = 95
    WOW.fire("PLAYER_MONEY")
    assert(Line(ns):find("95c", 1, true))
end

T["un dato apagado no se enseña ni se escucha"] = function(ns, WOW)
    Click(ns, "BAGS")
    assert(ns.db.bags == false)
    assert(not Line(ns):find(ns.L.BAGS:format(7), 1, true))
    WOW.bags[0][1] = 5
    WOW.fire("BAG_UPDATE_DELAYED")
    assert(not Line(ns):find(ns.L.BAGS:format(8), 1, true))
    Click(ns, "BAGS")
    assert(Line(ns):find(ns.L.BAGS:format(8), 1, true))
end

T["una sola cadena de avisos, y ninguna sin FPS ni latencia"] = function(ns, WOW)
    WOW.advance(2) WOW.advance(2)
    assert(#WOW.timers == 1, #WOW.timers)
    Click(ns, "FPS") Click(ns, "LATENCY")
    WOW.advance(2)
    assert(#WOW.timers == 0, "no debe quedar ningún temporizador: " .. #WOW.timers)
    Click(ns, "FPS") Click(ns, "LATENCY")
    assert(#WOW.timers == 1, #WOW.timers)
end

T["sin nada que enseñar, la línea se esconde"] = function(ns)
    local all = { "GOLD", "DURABILITY", "BAGS", "FPS", "LATENCY" }
    for _, k in ipairs(all) do Click(ns, k) end
    assert(not ns.strip:IsShown())
    for _, k in ipairs(all) do Click(ns, k) end
    assert(ns.strip:IsShown())
end

T["fijada no se arrastra"] = function(ns)
    local moved = 0
    ns.strip.StartMoving = function() moved = moved + 1 end
    ns.db.locked = true
    ns.strip:Fire("OnDragStart")
    ns.db.locked = false
    ns.strip:Fire("OnDragStart")
    assert(moved == 1, moved)
end

return T
