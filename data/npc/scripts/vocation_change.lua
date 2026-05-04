local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

local talkState = {}

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then
        return false
    end

    if msg:lower():find("vocation") or msg:lower():find("change") then
        if exhaustion.check(cid, PlayerStorageKeys.module_exhausted) then
            npcHandler:say("You're exhausted. Please wait a few seconds.", cid)
            npcHandler:releaseFocus(cid)
            return true
        end

        exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 5)

        local premiumPoints = getPlayerPoints(cid)
        if premiumPoints < 3000 then
            npcHandler:say("You need at least 3000 premium points to change vocation.", cid)
            npcHandler:releaseFocus(cid)
            return true
        end

        registerCreatureEvent(cid, "vocation_scroll")
        onVocationScrollUse(cid)

        npcHandler:say("Vocation change window has been openned.", cid)
        npcHandler:releaseFocus(cid)
        return true
    end

    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
