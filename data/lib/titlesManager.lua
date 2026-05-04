-- Titles manager LIB file tfs 0.4
-- Credits to : Cblade
-- System is officially created for evolisca-server
local modalIdTitles = 1040
config = {
	titles = {
		[1] = {name = "Admin", color = "#fc1303"},
		[2] = {name = "Community Manager", color = "#fc1303"},
		[3] = {name = "Gamemaster", color = "#fc1303"},
		[4] = {name = "Dungeon Master", color = "#fc1303"},
		[5] = {name = "Bosses Slayer", color = "#fc1303"},
		[6] = {name = "Grinding Machine", color = "#fc1303"},
		[7] = {name = "Talents Keeper", color = "#fc1303"},
		[8] = {name = "Wiki Legend", color = "#fc1303"},
		[9] = {name = "Legendary", color = "#fc1303"},
		[10] = {name = "Dark Master", color = "#fc1303"},
		[11] = {name = "Light Master", color = "#fc1303"},
		
	},
	opcodeId = 118,
	ownshipStorage = 879450, -- don't use 20 storage id after it from 879450 -> 879470
	usedStorage = 879471
}

function getPlayertitles(cid)
local titles = {}
	for i, j in pairs(config.titles) do
		local k = 1
		if getStorage(cid, config.ownshipStorage + i) then
			table.insert(titles, j)
		end
	end
	return titles
end

function removePlayerTitle(cid) -- if titleString == "" then break end (ClientSide TIP)
	doPlayerSendExtendedOpcode(cid, config.opcodeId, json.encode({action = "wear", data = {titleString = ""}}))
	doSetStorage(config.usedStorage, 0)
	return true
end

function onLoginTitles(cid)
	local usedStorageLogin = getStorage(cid, config.usedStorage)
	if not usedStorageLogin then
		usedStorageLogin = 0
		return true
	end
	if usedStorageLogin > 0 then 
		addPlayerTitle(cid, usedStorageLogin)
	end
end
function addPlayerTitle(cid, titleId)
	if not getStorage(cid, config.ownshipStorage + titleId) then
		doPlayerSendCancel(cid, "You have to own the title to use it")
		return false
	end
	doSetStorage(config.usedStorage, titleId)
	doPlayerSendExtendedOpcode(cid, config.opcodeId, json.encode({action = "wear", data = {titleString = config.titles[titleId].name, color = config.titles[titleId].color}}))
	return true
end

function sendTitlesWindow(cid)
modalWindowCreate(modalIdTitles, 'Titles Manager', 'Choose your title.')
modalWindowAddButton(modalIdTitles, 1, 'Exit')
modalWindowAddButton(modalIdTitles, 2, 'Choose')
setDefaultEnterButton(modalIdTitles, 2)
setDefaultEscapeButton(modalIdTitles, 1)
	local titlesOwned = getPlayertitles(cid)
	for i = 1, #titlesOwned do
		 addChoice(modalIdTitles, i, titlesOwned[i])
	end
	sendToPlayer(cid, modalIdTitles)
return true
end