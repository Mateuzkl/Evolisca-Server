local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)
local talkState = {}
 
function onCreatureAppear(cid)		npcHandler:onCreatureAppear(cid)		end
function onCreatureDisappear(cid)	npcHandler:onCreatureDisappear(cid)		end
function onCreatureSay(cid, type, msg)	npcHandler:onCreatureSay(cid, type, msg)	end
function onThink()			npcHandler:onThink()				end
function onPlayerEndTrade(cid)		npcHandler:onPlayerEndTrade(cid)		end
function onPlayerCloseChannel(cid)	npcHandler:onPlayerCloseChannel(cid)		end

function creatureSayCallback(cid, class, msg)
	if(not npcHandler:isFocused(cid)) then
		return false
	end

	local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or cid
	if(talkState[talkUser] == nil) then
		talkState[talkUser] = 0
	end


	if isInArray({"outfits"}, msg:lower()) then
    if (exhaustion.check(cid, 17106)) then
        return true
    end
    exhaustion.set(cid, 17106, 2)

   local playerOutfitsTable = {}

    local opcode = 122

    for k, data in ipairs(outfitTableNpc.outfits) do
        local outfit_id = GetOutfitId(data.name)
        if not canPlayerWearOutfitId(cid, outfit_id, 3) then
            table.insert(playerOutfitsTable, data)
            
        end
    end

    if #playerOutfitsTable > 0 then
    doSendPlayerExtendedOpcode(cid,122, json.encode({action = "OpenOutfitWindow", data = playerOutfitsTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all outfits was available for now.")
end
elseif isInArray({"mounts"}, msg:lower()) then
	if (exhaustion.check(cid, 17106)) then
        return true
    end
    exhaustion.set(cid, 17106, 2)
	
	local playerMountsTable = {}
    local opcode = 122
    for k, data in ipairs(mountTableNpc.mounts) do
        local mount_id = GetMountId(data.name)
        if not canPlayerRideMount(cid, mount_id) then

            -- Insert outfit data with modified requiredItems into playerMountsTable
            table.insert(playerMountsTable, {
                name = data.name,
                id = data.id
            })
        end
    end

-- print(#playerMountsTable)
    if #playerMountsTable > 0 then
    doSendPlayerExtendedOpcode(cid,opcode, json.encode({action = "OpenMountWindow", data = playerMountsTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all mounts was available for now.")
end
elseif isInArray({"wings"}, msg:lower()) then
	if (exhaustion.check(cid, 17106)) then
        return true
    end
    exhaustion.set(cid, 17106, 2)
	
	local playerWingssTable = {}
    local opcode = 122
    for k, data in ipairs(wingsTableNpc) do
        local wings_id = GetWingsId(data.name)
        if not canPlayerWearWing(cid, wings_id) then

            -- Insert outfit data with modified requiredItems into playerWingssTable
            table.insert(playerWingssTable, {
                name = data.name,
                id = data.id
            })
        end
    end

-- print(#playerWingssTable)
    if #playerWingssTable > 0 then
    doSendPlayerExtendedOpcode(cid,opcode, json.encode({action = "OpenWingsWindow", data = playerWingssTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all wings was available for now.")
end
elseif isInArray({"auras"}, msg:lower()) then
	if (exhaustion.check(cid, 17106)) then
        return true
    end
    exhaustion.set(cid, 17106, 2)
	
	local playerAurasTable = {}
    local opcode = 122
    for k, data in ipairs(auraTableNpc) do
        local auras_id = GetAurasId(data.name)
        if not canPlayerWearAura(cid, auras_id) then

            -- Insert outfit data with modified requiredItems into playerAurasTable
            table.insert(playerAurasTable, {
                name = data.name,
                id = data.id
            })
        end
    end

-- print(#playerAurasTable)
    if #playerAurasTable > 0 then
    doSendPlayerExtendedOpcode(cid,opcode, json.encode({action = "OpenAuraWindow", data = playerAurasTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all aura was available for now.")
end
elseif isInArray({"shaders"}, msg:lower()) then
	if (exhaustion.check(cid, 17106)) then
        return true
    end
    exhaustion.set(cid, 17106, 2)
	
	local playershaderTable = {}
    local opcode = 122
    for k, data in ipairs(shaderTableNpc) do
        local shader_id = GetShaderId(data.name)
        if not canPlayerWearShader(cid, shader_id) then

            -- Insert outfit data with modified requiredItems into playershaderTable
            table.insert(playershaderTable, {
                name = data.name,
                id = data.id
            })
        end
    end

-- print(#playershaderTable)
    if #playershaderTable > 0 then
    doSendPlayerExtendedOpcode(cid,opcode, json.encode({action = "OpenShaderWindow", data = playershaderTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all shaders was available for now.")
end
elseif isInArray({"birds"}, msg:lower()) then
	if (exhaustion.check(cid, 17106)) then
        return true
    end
    exhaustion.set(cid, 17106, 2)

    local playerbirdsTable = {}
    local opcode = 122
    for k, data in ipairs(birdsTableNpc) do
        local birds_id = GetbirdsId(data.name)
        if not canPlayerWearBirds(cid, birds_id) then
 
            -- Insert outfit data with modified requiredItems into playerbirdsTable
            table.insert(playerbirdsTable, {
                name = data.name,
                id = data.id,
                outfitId = data.outfitId
            })
        end
    end

-- print(#playerbirdsTable)
    if #playerbirdsTable > 0 then
    doSendPlayerExtendedOpcode(cid,opcode, json.encode({action = "OpenBirdsWindow", data = playerbirdsTable}))
else
doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have all birdss was available for now.")
end
end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())
