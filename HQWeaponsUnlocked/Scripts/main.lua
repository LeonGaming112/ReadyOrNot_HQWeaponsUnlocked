-- HQWeaponsUnlocked v5 - UE4SS Lua Mod für Ready or Not
-- Deaktiviert ForceLowReadyVolume und dehnt LobbyFiringRangeArea auf die gesamte Station aus,
-- während ReceiveTick die Player-Flags dauerhaft freihält.

local UEHelpers = require("UEHelpers")

local MOD_TAG = "[HQWeaponsUnlocked] "
local Enabled = true
local InHQ = false
local TickHooked = false
local VolumesProcessed = false

local CachedPC = nil
local CachedPawn = nil
local CachedGS = nil

local function log(msg)
    print(MOD_TAG .. tostring(msg) .. "\n")
end

local function is_valid(obj)
    if not obj then return false end
    local ok, valid = pcall(function() return obj:IsValid() end)
    return ok and valid
end

local function safe_fullname(obj)
    if not is_valid(obj) then return "" end
    local ok, n = pcall(function() return obj:GetFullName() end)
    return (ok and n) and n or ""
end

local function check_hq_map()
    local world = UEHelpers.GetWorld()
    if not is_valid(world) then return false end
    local name = safe_fullname(world):lower()
    return name:find("station") ~= nil
        or name:find("lobby") ~= nil
        or name:find("hq") ~= nil
        or name:find("shootingrange") ~= nil
end

local function clear_bool_if_true(obj, prop)
    if not is_valid(obj) then return end
    local ok, v = pcall(function() return obj[prop] end)
    if ok and type(v) == "boolean" and v == true then
        pcall(function() obj[prop] = false end)
    end
end

local function set_bool_if_false(obj, prop)
    if not is_valid(obj) then return end
    local ok, v = pcall(function() return obj[prop] end)
    if ok and type(v) == "boolean" and v == false then
        pcall(function() obj[prop] = true end)
    end
end

local function dump_class_info(label, obj)
    if not is_valid(obj) then return end
    local cls = nil
    pcall(function() cls = obj:GetClass() end)
    if not is_valid(cls) then return end

    local props = {}
    local funcs = {}
    local cur = cls
    local guard = 0
    while is_valid(cur) and guard < 8 do
        guard = guard + 1
        pcall(function()
            cur:ForEachProperty(function(p)
                local pn = p:GetFName():ToString()
                local ok_v, val = pcall(function() return obj[pn] end)
                if ok_v and type(val) == "boolean" then
                    table.insert(props, pn .. "=" .. tostring(val))
                end
            end)
        end)
        pcall(function()
            cur:ForEachFunction(function(fn)
                local fn_name = fn:GetFName():ToString()
                local low = fn_name:lower()
                if low:find("fire") or low:find("shoot") or low:find("ready") or low:find("range") or low:find("holster") or low:find("equip") or low:find("throw") or low:find("use") or low:find("overlap") or low:find("lobby") then
                    table.insert(funcs, fn_name)
                end
            end)
        end)
        local ok_s, sup = pcall(function() return cur:GetSuperStruct() end)
        cur = (ok_s and sup) or nil
    end
    log("Class[" .. label .. "] Bools: " .. (#props > 0 and table.concat(props, ", ") or "(keine)"))
    if #funcs > 0 then
        log("Class[" .. label .. "] Funcs: " .. table.concat(funcs, ", "))
    end
end

local function patch_station_volumes()
    if VolumesProcessed then return end
    VolumesProcessed = true

    -- 1. ForceLowReadyVolume komplett deaktivieren & entfernen
    local ok_flr, flr_list = pcall(function() return FindAllOf("ForceLowReadyVolume") end)
    if ok_flr and type(flr_list) == "table" then
        log("ForceLowReadyVolume gefunden: " .. tostring(#flr_list))
        for i, v in ipairs(flr_list) do
            if is_valid(v) then
                if i == 1 then dump_class_info("ForceLowReadyVolume", v) end
                pcall(function() v:SetActorEnableCollision(false) end)
                pcall(function() v:K2_DestroyActor() end)
            end
        end
    else
        log("ForceLowReadyVolume: keine Instanzen per FindAllOf")
    end

    -- 2. LobbyFiringRangeArea auf die gesamte Station vergrößern + Overlap neu triggern
    local ok_lfr, lfr_list = pcall(function() return FindAllOf("LobbyFiringRangeArea") end)
    if ok_lfr and type(lfr_list) == "table" then
        log("LobbyFiringRangeArea gefunden: " .. tostring(#lfr_list))
        for i, area in ipairs(lfr_list) do
            if is_valid(area) then
                if i == 1 then dump_class_info("LobbyFiringRangeArea", area) end
                pcall(function()
                    if area.BrushComponent and is_valid(area.BrushComponent) then
                        area.BrushComponent.Mobility = 2
                    end
                end)
                pcall(function()
                    if area.RootComponent and is_valid(area.RootComponent) then
                        area.RootComponent.Mobility = 2
                    end
                end)
                pcall(function() area:SetActorEnableCollision(false) end)
                pcall(function() area:SetActorScale3D({ X = 500.0, Y = 500.0, Z = 500.0 }) end)
                pcall(function() area:SetActorEnableCollision(true) end)
            end
        end
    else
        log("LobbyFiringRangeArea: keine Instanzen per FindAllOf")
    end
end

local function refresh_cache()
    InHQ = check_hq_map()
    CachedPC = UEHelpers.GetPlayerController()
    CachedPawn = is_valid(CachedPC) and CachedPC.Pawn or nil
    local world = UEHelpers.GetWorld()
    CachedGS = is_valid(world) and world.GameState or nil
end

local function unlock_tick()
    if not Enabled or not InHQ then return end

    if not is_valid(CachedPawn) then
        refresh_cache()
        if not is_valid(CachedPawn) then return end
    end

    clear_bool_if_true(CachedPawn, "bForceLowReady")
    clear_bool_if_true(CachedPawn, "bUserLowReady")
    clear_bool_if_true(CachedPawn, "bLowReadyPointDown")
    clear_bool_if_true(CachedPawn, "bLowReadyPointUp")
    clear_bool_if_true(CachedPawn, "bWeaponDown3P")
    clear_bool_if_true(CachedPawn, "bAimLocked")
    clear_bool_if_true(CachedPawn, "bActionsLocked")
    clear_bool_if_true(CachedPawn, "bItemSelectionLocked")
    clear_bool_if_true(CachedPawn, "bItemMenuLocked")
    clear_bool_if_true(CachedPawn, "bWeaponAttachmentsLocked")
    clear_bool_if_true(CachedPawn, "bStunAimLocked")

    -- Aktive Waffe / Item ebenfalls freischalten
    pcall(function()
        local w = CachedPC:GetEquippedWeapon()
        if is_valid(w) then
            set_bool_if_false(w, "bCanShoot")
            set_bool_if_false(w, "bCanUseNow")
            clear_bool_if_true(w, "bHolsterWeapon")
            clear_bool_if_true(w, "bWeaponDown")
        end
    end)

    if is_valid(CachedGS) then
        clear_bool_if_true(CachedGS, "bDisableEquipment")
    end
end

local function ensure_tick_hook()
    if TickHooked then return end

    local ok_bp, _ = pcall(function()
        RegisterHook("/Game/Blueprints/Characters/BasePlayer.BasePlayer_C:ReceiveTick", function()
            unlock_tick()
        end)
    end)

    local ok_ctrl, _ = pcall(function()
        RegisterHook("/Game/Blueprints/Controllers/BP_BaseController.BP_BaseController_C:ReceiveTick", function()
            unlock_tick()
        end)
    end)

    if ok_bp or ok_ctrl then
        TickHooked = true
        log("ReceiveTick-Hooks aktiv (BasePlayer=" .. tostring(ok_bp) .. ", Controller=" .. tostring(ok_ctrl) .. ")")
    end
end

RegisterHook("/Script/Engine.PlayerController:ClientRestart", function()
    VolumesProcessed = false
    refresh_cache()
    if InHQ then
        log("HQ erkannt: " .. safe_fullname(UEHelpers.GetWorld()))
        ensure_tick_hook()
        patch_station_volumes()
        unlock_tick()
    end
end)

RegisterKeyBind(Key.F5, function()
    Enabled = not Enabled
    log("HQ Waffen-Entsperrung: " .. (Enabled and "AKTIV" or "DEAKTIVIERT"))
    if Enabled then
        ExecuteInGameThread(function()
            VolumesProcessed = false
            refresh_cache()
            ensure_tick_hook()
            patch_station_volumes()
            unlock_tick()
        end)
    end
end)

RegisterKeyBind(Key.F4, function()
    ExecuteInGameThread(function()
        refresh_cache()
        log("=== HQWeaponsUnlocked v5 Status ===")
        log("Enabled=" .. tostring(Enabled) .. ", InHQ=" .. tostring(InHQ) .. ", TickHooked=" .. tostring(TickHooked))
        if is_valid(CachedPawn) then
            pcall(function()
                local inv = CachedPawn.InventoryComp
                log("InventoryComp: " .. safe_fullname(inv))
                if is_valid(inv) then dump_class_info("InventoryComp", inv) end
            end)
        end
        if is_valid(CachedPC) then
            pcall(function()
                local w = CachedPC:GetEquippedWeapon()
                log("EquippedWeapon: " .. safe_fullname(w))
                if is_valid(w) then dump_class_info("EquippedWeapon", w) end
            end)
        end
        log("=== Ende Status ===")
    end)
end)

log("Geladen (v5)! Automatisch im HQ aktiv | F5 = An/Aus | F4 = Status-Log")
