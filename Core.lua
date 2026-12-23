-- SlimStrip: una línea con oro, durabilidad, huecos libres, FPS y latencia.
-- Oro, durabilidad y bolsas se actualizan solo cuando el juego avisa de un
-- cambio. FPS y latencia no tienen aviso: se leen cada 2 s, y solo si se ven.
local _, ns = ...
local L = ns.L

ns.DEFAULTS = { gold = true, durability = true, bags = true, fps = true, latency = true, locked = false }

local ORDER = { "gold", "durability", "bags", "fps", "latency" }
local EVENTS = {
    PLAYER_MONEY = "gold",
    UPDATE_INVENTORY_DURABILITY = "durability",
    BAG_UPDATE_DELAYED = "bags",
}
local TICK = 2
local FIRST_SLOT, LAST_SLOT = 1, 18 -- huecos del personaje con posible durabilidad
local LAST_BAG = 4
local WHITE, YELLOW, RED = "ffffff", "ffd100", "ff4040"

local strip, text
local parts = {}  -- trozo -> texto ya con color
local startMoney
local ticking = false

local function Paint(color, s) return "|cff" .. color .. s .. "|r" end

-- Color según lo malo que sea: low y bad son los límites.
local function Shade(value, low, bad)
    return value <= bad and RED or value <= low and YELLOW or WHITE
end

local function Coins(amount)
    return C_CurrencyInfo.GetCoinTextureString(amount, 12)
end

-- Durabilidad de la pieza más gastada, en %. nil si nada se gasta.
local function LowestDurability()
    local lowest
    for slot = FIRST_SLOT, LAST_SLOT do
        local now, max = GetInventoryItemDurability(slot)
        if now and max and max > 0 then
            local pct = math.floor(now / max * 100)
            if not lowest or pct < lowest then lowest = pct end
        end
    end
    return lowest
end

-- Las bolsas de profesión (family distinta de 0) no cuentan como huecos libres.
local function FreeSlots()
    local free = 0
    for bag = 0, LAST_BAG do
        local n, family = C_Container.GetContainerNumFreeSlots(bag)
        if n and (family or 0) == 0 then free = free + n end
    end
    return free
end

local read = {}
function read.gold()
    -- Con más de una moneda de oro sobran la plata y el cobre.
    local money = GetMoney()
    return Coins(money >= 10000 and money - money % 10000 or money)
end
function read.durability()
    local pct = LowestDurability()
    return pct and Paint(Shade(pct, 50, 20), L.DURABILITY:format(pct))
end
function read.bags()
    local free = FreeSlots()
    return Paint(Shade(free, 5, 1), L.BAGS:format(free))
end
function read.fps()
    return Paint(WHITE, L.FPS:format(math.floor(GetFramerate() + 0.5)))
end
function read.latency()
    local _, _, home, world = GetNetStats()
    local ms = math.max(home, world)
    return Paint(ms >= 300 and RED or ms >= 150 and YELLOW or WHITE, L.LATENCY:format(ms))
end

local function Draw()
    local shown = {}
    for _, key in ipairs(ORDER) do
        if ns.db[key] and parts[key] then shown[#shown + 1] = parts[key] end
    end
    text:SetText(table.concat(shown, "  "))
    strip:SetSize(math.max(20, text:GetStringWidth() + 14), 20)
    strip:SetShown(#shown > 0)
end

local function Update(key)
    parts[key] = ns.db[key] and read[key]() or nil
end

-- Una sola cadena de avisos, que se para sola si no hay nada que mirar.
local function Tick()
    if not (ns.db.fps or ns.db.latency) then
        ticking = false
        return
    end
    Update("fps")
    Update("latency")
    Draw()
    C_Timer.After(TICK, Tick)
end

local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_ENTERING_WORLD" then
        startMoney = startMoney or GetMoney()
        for _, key in ipairs(ORDER) do Update(key) end
    else
        Update(EVENTS[event])
    end
    Draw()
end)

-- Solo se escuchan los eventos de lo que se enseña.
local function Apply()
    for event, key in pairs(EVENTS) do
        if ns.db[key] then events:RegisterEvent(event) else events:UnregisterEvent(event) end
    end
    for _, key in ipairs(ORDER) do Update(key) end
    Draw()
    if not ticking then
        ticking = true
        Tick()
    end
end

local function ShowTip(self)
    GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
    GameTooltip:AddLine("SlimStrip")
    GameTooltip:AddLine(L.TIP_GOLD:format(Coins(GetMoney())), 1, 1, 1)
    local change = GetMoney() - (startMoney or GetMoney())
    if change ~= 0 then
        GameTooltip:AddLine((change > 0 and L.TIP_WON or L.TIP_SPENT):format(Coins(math.abs(change))), 1, 1, 1)
    end
    GameTooltip:AddLine(L.TIP, 0.6, 0.6, 0.6, true)
    ns.Brand.TooltipLine(GameTooltip)
    GameTooltip:Show()
end

local function CreateStrip()
    strip = CreateFrame("Frame", nil, UIParent)
    strip:SetSize(20, 20)
    strip:SetFrameStrata("LOW")
    ns.Movable(strip, "stripPos", 0, 320)
    strip:SetScript("OnDragStart", function(self)
        if not ns.db.locked then self:StartMoving() end
    end)
    local bg = strip:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(0, 0, 0, 0.45)
    text = strip:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    text:SetPoint("CENTER")
    strip:SetScript("OnEnter", ShowTip)
    strip:SetScript("OnLeave", function() GameTooltip:Hide() end)
    strip:SetScript("OnMouseUp", function(_, button)
        if button == "RightButton" then ns.Toggle() end
    end)
    ns.strip = strip
end

function ns.BuildOptions(f)
    for i, key in ipairs(ORDER) do
        ns.Check(f, 2 + i * 26, "SHOW_" .. strupper(key), key, Apply)
    end
    ns.Check(f, 158, "LOCKED", "locked")
    return 186
end

function ns.Start()
    CreateStrip()
    events:RegisterEvent("PLAYER_ENTERING_WORLD")
    Apply()
    ns.Slash("/strip", 1, ns.Toggle)
    ns.Slash("/slimstrip", 2, ns.Toggle)
end
