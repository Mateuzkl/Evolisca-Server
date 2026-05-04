Market = {}
Market.items = {}
Market.positions = {}
MarketPlayerBase = {}
local backpacks = {42146,37455,36460,35056,33318,29080,27063,27061,26181,24740,23782,23666,23663,22696,21475,18394,18393,16007,15646,15645,11263,11244,11243,11242,11241,11119,10522,10521,10520,10519,10518,10070,9775,9774,9077,9075,7343,7342,5950,5949,5927,5926,5801,3960,3940,3939,2365,2004,2003,2002,2001,2000,1999,1998,1997,1996,1995,1994,1993,1992,1991,1997,1988,1987}
local ammunitions = {2352,2543,2544,2545,2546,2547,6529,7363,7364,7365,7838,7839,7840,15648,15649,18303,18304,18435,18436,18437,29057,29058,40736,40737,40683,40684,40359,40397}
local boots = {2195,2238,2358,2640,2641,2643,2645,2646,3982,5462,6132,7457,7886,7891,7893,9817,9818,9819,9932,9933,9934,10021,10022,11117,11118,11240,12646,12660,18406,23787,24742,25429,25430,26132,26133,35229,36452,37454,40354,40355,42151,42145,42139,42155}

Market.config = {
  attribute = "market",
  opcode = 107,
  maxperpacket = 7, -- Quantidade que envia por opcode, pra evitar sobrecarga.
  maxperpage = 35, -- Quantidade de items a venda que será mostrado por página
  maxprice = 2000000000, -- Preço máximo para venda.
  minprice = 1000000
}
Market.time = {
  {value = 60 * 60 * 4, name = "4 hours"},
  {value = 60 * 60 * 8, name = "8 hours"},
  {value = 60 * 60 * 12, name = "12 hours"},
  {value = 60 * 60 * 24, name = "1 day"},
  {value = 60 * 60 * 24 * 2, name = "2 days"},
}

local currencyNames = {
[1] = "gold coin",
[2] = "premium point",
[3] = "star coin",
}

local attributes = {
  "attack",
  "defense",
  "armor",
  "criticalhitdamage",
  "criticalhitchance",
  "damageincrease",
  "damagereduction",
  "dodge",
  "moreweaponattack",
  "damagepenetration",
  "rarity",
  "supg",
  "nupg",
  "lifeleech",
  "manaleech",
}

Market.order = {
  timedesc = 1,
  timeasc = 2,
  itemdesc = 3,
  itemasc = 4,
  namedesc = 3,
  nameasc = 4,
  sellerdesc = 5,
  sellerasc = 6,
  amountdesc = 7,
  amountasc = 8,
  pricedesc = 9,
  priceasc = 10,
  currencydesc = 11,
  currencyasc = 12,
}
Market.category = {
  all = 1,
  equipments = 2,
  weapons = 3,
  shields = 4,
  ammunitions = 5,
  backpacks = 6,
  boots = 7,
}

function isAmmunition(itemId) return isInArray(ammunitions, itemId) end
function isBackpacks(itemId) return isInArray(backpacks, itemId) end
function isBoots(itemId) return isInArray(boots, itemId) end


function loadMarket()
  Market.items = {}
  local query = "SELECT * FROM `market_items`"
  local resultId = db.storeQuery(query)
  local tmpResultId = resultId
  while(tmpResultId ~= false) do
    local market_item = {
      itemid      = result.getDataInt(resultId, "itemid"),
      item_code = result.getDataString(resultId, "item_code"),
      seller_id   = result.getDataInt(resultId, "seller_id"),
      seller_name = result.getDataString(resultId, "seller_name"),
      count       = result.getDataInt(resultId, "count"),
      price       = result.getDataInt(resultId, "price"),
      maxtime     = math.max(1, result.getDataInt(resultId, "maxtime")),
      bid         = result.getDataInt(resultId, "bid"),
      bidder_id   = result.getDataInt(resultId, "bidder_id"),
      bidder_name = result.getDataString(resultId, "bidder_name"),
      attributes = result.getDataString(resultId, "attributes"),
      currency = result.getDataInt(resultId, "currency"),
      description = result.getDataString(resultId, "description"),
    }
    local it = getItemInfo(market_item.itemid)
    market_item.clientId = it.clientId
    market_item.item_name = it.name
    local item = doCreateItemEx(market_item.itemid, market_item.count)

    if item then
    if count == 1 then
    loadItemAttributes(item, json.decode(market_item.attributes))
    else
    market_item.attributes = json.encode({nil})
    end
     -- market_item.description = buildMarketItemTooltip(item)
  end
    Market.items[market_item.item_code] = market_item
    tmpResultId = result.next(resultId)
  end
  if resultId ~= false then
    result.free(resultId)
  end
end

function updateMarketItems()
loadMarket()
  for item_code, market_item in pairs(Market.items) do
    if market_item.item_code + Market.time[market_item.maxtime].value < os.time() then
      if market_item.bid > 0 and market_item.bidder_id > 0 then
        addMarketItem(market_item, {name = market_item.bidder_name, player_id = market_item.bidder_id})
        addMarketMoney(market_item.bid, market_item.seller_name, market_item.currency)
        addMarketHistoric(market_item.bidder_id, "You won the auction of "..market_item.count.." "..market_item.item_name..".")
        addMarketHistoric(market_item.seller_id, "You sold through auction "..market_item.count.." "..market_item.item_name..".")
      else
        addMarketItem(market_item, {name = market_item.seller_name, player_id = market_item.seller_id})
        addMarketHistoric(market_item.seller_id, "You auction ended without purchase on "..market_item.count.." "..market_item.item_name..".")
      end
      db.query("DELETE FROM `market_items` WHERE `item_code` = "..market_item.item_code)
      Market.items[item_code] = nil
    end
  end
end

function buildMarketItemTooltip(item)
  return getItemAttribute(item, "description")
end

function getMarketHistoric(cid)
  local historic = {}
  local pid = getPlayerGUID(cid)
  local resultId = db.getResult("SELECT * FROM `market_historic` WHERE `player_id` = "..pid)
  local tmpResultId = resultId
  while(tmpResultId ~= false) do
    local h = {
      time = result.getDataInt(resultId, "time"),
      negotiation = result.getDataString(resultId, "negotiation"),
    }
    table.insert(historic, h)
    tmpResultId = result.next(resultId)
  end
  if resultId ~= false then
    result.free(resultId)
  end
  if #historic >= 2 then table.sort(historic, function(a,b) return a.time < b.time end) end
  return historic
end

function addMarketHistoric(guid, negotiation)
  negotiation = os.date('*t').day.."/"..os.date('*t').month.."/"..os.date('*t').year.." - "..negotiation
  db.query("INSERT INTO `market_historic` (`player_id`, `negotiation`, `time`) VALUES ("..guid..", "..db.escapeString(json.encode(negotiation))..", "..os.time()..")")
end

function doPlayerSendMarketHistoric(cid)
  if (exhaustion.check(cid, 17099)) then
		return true,  doPlayerPopupFYI(cid, "You will be able to use market again in  "..exhaustion.get(cid, 17099).." seconds.")
   end
   exhaustion.set(cid, 17099, 1)
  local historic = getMarketHistoric(cid)
  local params = {protocol = "historic", first = true, historic = {}}
  for _, h in ipairs(historic) do
    table.insert(params.historic, h)
    if #params.historic > 20 then
      doSendPlayerExtendedOpcode(cid, Market.config.opcode, json.encode(params))
      params.first = false
      params.historic = {}
    end
  end
  if #params.historic > 0 then
    doSendPlayerExtendedOpcode(cid, Market.config.opcode, json.encode(params))
  end
end

function doPlayerSendMarketClose(cid)
  doSendPlayerExtendedOpcode(cid, Market.config.opcode, json.encode({protocol = "close"}))
end

function doPlayerSendMarketBuyItems(cid, category, page, order, search_string)
  updateMarketItems()
  local send_market_items, first = {}, true
  for item_code, market_item in pairs(Market.items) do
    if category == Market.category.all or getMarketItemCategory(market_item.itemid) == category then
      if not search_string or (string.find(market_item.item_name:lower(), search_string:lower()) or string.find(market_item.seller_name:lower(), search_string:lower())) then
        market_item.timeleft = (market_item.item_code + Market.time[market_item.maxtime].value) - os.time()
        table.insert(send_market_items, market_item)
      end
    end
  end
  if not order then
		order = Market.order.itemasc
  else 
	  if order == Market.order.itemasc then
		table.sort(send_market_items, function(a,b) return a.item_name > b.item_name end)
	  elseif order == Market.order.itemdesc then
		table.sort(send_market_items, function(a,b) return a.item_name < b.item_name end)
	  elseif order == Market.order.sellerasc then
		table.sort(send_market_items, function(a,b) return a.seller_name > b.seller_name end)
	  elseif order == Market.order.sellerdesc then
		table.sort(send_market_items, function(a,b) return a.seller_name < b.seller_name end)
	  elseif order == Market.order.amountasc then
		table.sort(send_market_items, function(a,b) return a.count > b.count end)
	  elseif order == Market.order.amountdesc then
		table.sort(send_market_items, function(a,b) return a.count < b.count end)
	  elseif order == Market.order.priceasc then
		table.sort(send_market_items, function(a,b) return a.price > b.price end)
	  elseif order == Market.order.pricedesc then
		table.sort(send_market_items, function(a,b) return a.price < b.price end)
		elseif order == Market.order.currencyasc then
		table.sort(send_market_items, function(a,b) return a.currency > b.currency end)
	  elseif order == Market.order.currencydesc then
		table.sort(send_market_items, function(a,b) return a.currency < b.currency end)
	  else
		table.sort(send_market_items, function(a,b) return tonumber(a.item_code) < tonumber(b.item_code) end)
	  end
	 end
  local max_page = math.ceil(#send_market_items / Market.config.maxperpage)
  local max_send = 0
  local resend_page = page
  if not page then
	page = 1
  end
  if page > 1 then
    if #send_market_items < page*Market.config.maxperpage then
      max_send = page*Market.config.maxperpage - (page*Market.config.maxperpage - #send_market_items)
    else
      max_send = page*Market.config.maxperpage
    end
    --page = (page-1)*Market.config.maxperpage+1
  else
    if #send_market_items < Market.config.maxperpage then
      max_send = #send_market_items
    else
      max_send = Market.config.maxperpage
    end 
  end
  local buffer = {
    protocol = "buy_items",
    market_items = {},
    first = true,
    category = category,
    order = order,
    page = page,
    max_page = max_page,
    search_string = search_string,
  }
	for index = (page - 1) * Market.config.maxperpage + 1, math.min(page * Market.config.maxperpage, #send_market_items) do
		table.insert(buffer.market_items, send_market_items[index])
		if #buffer.market_items == Market.config.maxperpacket then
			doSendPlayerExtendedOpcode(cid, Market.config.opcode, json.encode(buffer))
			buffer.first = false
			buffer.market_items = {}
		end
	end
  doSendPlayerExtendedOpcode(cid, Market.config.opcode, json.encode(buffer))
 --self:setMovementBlocked(true)
end

function doPlayerSendMarketSellItems(cid)
  if (exhaustion.check(cid, 17099)) then
		return true,  doPlayerPopupFYI(cid, "You will be able to use market again in  "..exhaustion.get(cid, 17099).." seconds.")
   end
   exhaustion.set(cid, 17099, 1)
  updateMarketItems()
  local buffer = {
    protocol = "sell_items",
    market_items = {},
    first = true,
  }
  for item_code, market_item in pairs(Market.items) do
    if market_item.seller_id == getPlayerGUID(cid) then
      market_item.timeleft = (market_item.item_code + Market.time[market_item.maxtime].value) - os.time()
      table.insert(buffer.market_items, market_item)
      if #buffer.market_items == Market.config.maxperpacket then
        doSendPlayerExtendedOpcode(cid, Market.config.opcode, json.encode(buffer))
        buffer.first = false
        buffer.market_items = {}
      end
    end
  end
  doSendPlayerExtendedOpcode(cid, Market.config.opcode, json.encode(buffer))
end

function canPlayerSellMarket(cid, params)
  local item = nil
  if params.pos.y >= CONST_SLOT_FIRST and params.pos.y <= CONST_SLOT_LAST then
    item = getPlayerSlotItem(cid, params.pos.y)
  elseif params.pos.y >= 64 and params.pos.y <= 80 then
    item = doPlayerGetItem(cid, params.pos)
  else
       doPlayerPopupFYI(cid, 'You can only select items from your inventory slots.')
   return
  end
  if isContainer(item.uid) then
      doPlayerPopupFYI(cid, 'This is a not valid item to place on market (containers cannot be added).')
    return
  end
  if not item then
    doPlayerPopupFYI(cid, 'This is a not valid item to place on market.')
  return
  -- elseif 
  -- Verificar conteiners, dinheiros, itens não moveis
  end
local item_code = os.time()
if not isItemStackable(item) then
 doItemSetAttribute(item.uid, Market.config.attribute, tostring(item_code))
end
MarketPlayerBase[cid] = params.pos
local buffer = {
  protocol = "item_to_sell",
  item_code = item_code,
  item_name = getItemInfo(item.itemid).name,
  count = params.count,
  itemid = item.itemid,
  clientId = getItemInfo(item.itemid).clientId,
  description = params.description,
}
doSendPlayerExtendedOpcode(cid, Market.config.opcode, json.encode(buffer))
end

function getMarketItem(cid, item_code_received)
  for item_code, market_item in pairs(Market.items) do
    if market_item.item_code == item_code_received then
      return market_item
    end
  end
end

function loadItemAttributes(item, attributesz)
  for key, value in pairs(attributesz) do
  if value ~= 0 then
     doItemSetAttribute(item, key, value)
  end
 end
end

function getAllItemsattr(item)
  local data = {}
 attributes = {
  "attack",
  "defense",
  "armor",
  "criticalhitdamage",
  "criticalhitchance",
  "damageincrease",
  "damagereduction",
  "dodge",
  "moreweaponattack",
  "damagepenetration",
  "rarity",
  "supg",
  "nupg",
  "description",
  "lifeleech",
  "manaleech",
}
  for _, key in ipairs(attributes) do
    local value = getItemAttribute(item.uid, key)
    local itemInfo = getItemInfo(item.itemid)
    local itemValue = itemInfo and itemInfo[key]
    if value ~= nil then
      data[key] = value
    elseif itemValue ~= nil then
      data[key] = itemValue
    end
  end
  return data
end

function doPlayerSellMarketItem(cid, params)
  local item = nil
  local item_code = params.item_code
  local it = params.itemid
  local pos = MarketPlayerBase[cid]
  local cnt = params.count
  local stackable = false
  if not it then
    doPlayerPopupFYI(cid, 'Item not found [1].')
    return
  end
  if params.itemid then
    if not it then return end
  if pos and not isItemStackable(it) then
    item = doPlayerGetItem(cid, pos)
  else
    if isItemStackable(it) then
      stackable = true
      item = getPlayerItemById(cid, true, params.itemid)
    end
  end
  if not item then
    doPlayerPopupFYI(cid, 'Item not found [2].')
  end
  end
  if not item then
    doPlayerPopupFYI(cid, 'Item not found [3].')
    return
  end
  if item.itemid ~= it then
	doPlayerPopupFYI(cid, 'Item not found [4].')
	return
  end
  if item.uid then
  if isContainer(item.uid) then
      doPlayerPopupFYI(cid, 'This is a not valid item to place on market (containers cannot be added).')
    return
  end
  end
  if type(params.maxtime) ~= "number" or not Market.time[params.maxtime] then
    doPlayerPopupFYI(cid, 'Period not valid for an auction.')
    return
  end
  if type(params.price) ~= "number" then
    doPlayerPopupFYI(cid, 'Invalid price for your item.')
    return
  end
  
	if params.price <= 0 or params.price > Market.config.maxprice or (params.price < Market.config.minprice and params.currency == 1) then
		doPlayerPopupFYI(cid, 'Invalid price for your item.')
		return
	end
  if not params.count then params.count = 1 end
  if getPlayerItemCount(cid, params.itemid) < params.count then
    doPlayerPopupFYI(cid, 'You dont have all these items.')
    return
  end

  if type(params.bid) ~= "number" then params.bid = 0 end
  params.bid = math.max(0, params.bid)
  if params.bid > 0 then
    if params.count > 1 then
      doPlayerPopupFYI(cid, 'You cannot start an auction with stackable items.')
      return
    end
    if params.bid >= params.price then
      doPlayerPopupFYI(cid, 'You cannot set a minimum auction price equal to or greater than the total value of the item.')
      return
    end
  end
  local fee = 0
  if params.currency == 1 then
    if getPlayerBalance(cid) < fee then
    doPlayerPopupFYI(cid, 'You dont have money for the fees.')
    return
    end
    doPlayerSetBalance(cid,getPlayerBalance(cid) - fee)
  elseif params.currency == 2 then
  if getPlayerPoints(cid) < fee then
    doPlayerPopupFYI(cid, 'You dont have premium points for the fees.')
    return
    end
    removePlayerPoints(cid, fee)
  elseif params.currency == 3 then
    if getPlayerStarBalance(cid) < fee then
    doPlayerPopupFYI(cid, 'You dont have star coins in bank for the fees.')
    return
    end
    removePlayerStarFromBalance(cid, fee)
  end
  local market_item = {
    item_code   = os.time(),
    item_name   = getItemInfo(item.itemid).name,
    seller_id   = getPlayerGUID(cid),
    seller_name = getCreatureName(cid),
    itemid      = it,
    clientId    = getItemInfo(it).clientId,
    count       = params.count,
    price       = params.price,
    maxtime     = params.maxtime,
    bid         = params.bid,
    bidder_id   = 0,
    attributes  = isItemStackable(it) and {} or json.encode(getAllItemsattr(item)),
    currency  = params.currency,
    description = params.description
  }
  --print(market_item.currency)
  local query = "INSERT INTO `market_items` (`item_code`, `seller_id`, `seller_name`, `itemid`, `count`, `price`, `bid`, `bidder_id`, `maxtime`, `attributes`, `description`, `currency`) VALUES ("
  query = query..db.escapeString(market_item.item_code)..","
  query = query..market_item.seller_id..","
  query = query..db.escapeString(market_item.seller_name)..","
  query = query..market_item.itemid..","
  query = query..market_item.count..","
  query = query..market_item.price..","
  query = query..market_item.bid..","
  query = query..market_item.bidder_id..","
  query = query..market_item.maxtime..","
  query = query..db.escapeString(market_item.attributes)..","
  query = query..db.escapeString(market_item.description)..","
  query = query..market_item.currency..")"
  if stackable then
  if doPlayerRemoveItem(cid, item.itemid, params.count) == false then
    doPlayerPopupFYI(cid, 'Something went wrong, contact administrator[1].')
	return
  end
  else
  if doRemoveItem(item.uid and item.uid or market_item.itemid, params.count) == false then
    doPlayerPopupFYI(cid, 'Something went wrong, contact administartor.')
  return
  end
  end
  db.query(query)
  Market.items[market_item.item_code] = market_item
  doPlayerSendMarketSellItems(cid)
end

function doPlayerbuyMarketItem(cid, params)
  local x = getAllContainerFree(cid)
  if x < 1 then
   doPlayerPopupFYI(cid, 'You have not enough space.')
   return 
 end
 if not params.item_code then 
   doPlayerPopupFYI(cid, 'Invalid market item[code].')
 return
 end
 if not params.buy_count then 
   doPlayerPopupFYI(cid, 'Invalid market item[count].')
 return 
 end
 local market_item = Market.items[params.item_code]
 if not market_item then
  doPlayerPopupFYI(cid, 'Invalid market item[id].')
  return
elseif market_item.seller_id == getPlayerGUID(cid) then
  doPlayerPopupFYI(cid, 'You cannot buy your own item.')
  return
elseif params.buy_count > market_item.count then
  doPlayerPopupFYI(cid, 'Invalid market item[quantidade]')
  return
elseif market_item.item_code + Market.time[market_item.maxtime].value < os.time() then
  doPlayerPopupFYI(cid, 'Time of this auction is expired.')
  doPlayerSendMarketBuyItems(cid,Market.category.all, params.page, params.order)
  return
elseif params.buy_count <= 0 then
  doPlayerPopupFYI(cid, 'Invalid amount.')
  return
elseif getPlayerBalance(cid) < (params.buy_count * market_item.price) and market_item.currency == 1 then
  doPlayerPopupFYI(cid, 'Not enough money.')
  return
  elseif getPlayerPoints(cid) < (params.buy_count * market_item.price) and market_item.currency == 2 then
  doPlayerPopupFYI(cid, 'Not enough premium points.')
  return
  elseif getPlayerStarBalance(cid) < (params.buy_count * market_item.price) and market_item.currency == 3 then
	doPlayerPopupFYI(cid, 'Not enough star coins in bank.')
	return
end
  local iWeight = getItemInfo(market_item.itemid).weight * math.max(1, params.buy_count)
  local freeCap = getPlayerFreeCap(cid)
  --print(iWeight, freeCap)
  if iWeight >= freeCap then
  doPlayerPopupFYI(cid, "You don't have enough capacity to buy this item")
  return
  end
 if doPlayeraddMarketItem(cid,market_item, params.buy_count) ~= 0 then
	doPlayerPopupFYI(cid, 'cannot add the item to player make sure you have space.')
  return
end
if market_item.bid > 0 and market_item.bidder_id > 0 then
  addMarketMoney(market_item.bid, market_item.bidder_name, market_item.currency)
end
if market_item.currency == 1 then
doPlayerSetBalance(cid,getPlayerBalance(cid) - params.buy_count * market_item.price)
elseif market_item.currency == 2 then
removePlayerPoints(cid, params.buy_count * market_item.price)
elseif market_item.currency == 3 then
removePlayerStarFromBalance(cid, params.buy_count * market_item.price)
end
if getPlayerByName(market_item.seller_name) then  
  doPlayerSendTextMessage(getPlayerByName(market_item.seller_name), MESSAGE_STATUS_CONSOLE_ORANGE, "You have sold x".. market_item.count .." + ' ' + ".. market_item.item_name .." for ".. market_item.price .." + ".. currencyNames[market_item.currency].."(s) in the market!")
end
addMarketMoney(params.buy_count * market_item.price, market_item.seller_name, market_item.currency)
local query = ""
if params.buy_count == market_item.count then
  query = "DELETE FROM `market_items` WHERE `item_code` = "..market_item.item_code
else
  query = "UPDATE `market_items` SET `count` = `count` - "..params.buy_count.." WHERE `item_code` = "..market_item.item_code..""
end
db.query(query)
addMarketHistoric(getPlayerGUID(cid), "You bought "..params.buy_count.." "..market_item.item_name..".")
addMarketHistoric(market_item.seller_id, "You sold "..params.buy_count.." "..market_item.item_name..".")
Market.items[params.item_code] = nil
doPlayerSendMarketBuyItems(cid, Market.category.all, params.page, params.order)
end

function doPlayerbidMarketItem(cid, params)
  if not params.item_code then return end
  local market_item = Market.items[params.item_code]
  if not market_item then
	doPlayerPopupFYI(cid, 'Invalid market item (could not be found in market with item_code)')
    return
  elseif market_item.seller_id == getPlayerGUID(cid) then
    doPlayerPopupFYI(cid, 'You cannot bid on your own item.')
    return
  elseif market_item.item_code + Market.time[market_item.maxtime].value < os.time() then
    doPlayerPopupFYI(cid, 'Time of this auction is expired.')
    doPlayerSendMarketBuyItems(cid,Market.category.all, params.page, params.order)
    return
  elseif type(params.bid) ~= "number" or params.bid <= 0 or params.bid > market_item.price or not market_item.currency then
    doPlayerPopupFYI(cid, 'Invalid bid.')
    return
  elseif market_item.currency > 0 then
	  if market_item.currency == 1 and getPlayerBalance(cid) < params.bid then
		doPlayerPopupFYI(cid, 'You dont have enough gold in bank.')
		return 
	elseif market_item.currency == 2 and getPlayerPoints(cid) < params.bid then
		doPlayerPopupFYI(cid, 'You dont have enough points.')
		return
	elseif market_item.currency == 3 and getPlayerStarBalance(cid) < params.bid then
		doPlayerPopupFYI(cid, 'You dont have enough star coins in bank.')
	else
		doPlayerPopupFYI(cid, "Unknown Currency.")
		return
	  end
  elseif market_item.bid >= params.bid then
    doPlayerPopupFYI(cid, 'You cannot send a bid with price lower than current.')
    return
  end
  if market_item.bid > 0 and market_item.bidder_id > 0 then
    addMarketMoney(market_item.bid, market_item.bidder_name, market_item.currency)
  end
  local bidder = {
    id = getPlayerGUID(cid),
    name = getPlayerName(cid),
    bid = params.bid
  }
  local query = "UPDATE `market_items` SET "
  query = query.."`bidder_id` = "..bidder.id..","
  query = query.."`bidder_name` = "..db.escapeString(bidder.name)..","
  query = query.."`bid` = "..bidder.bid
  query = query.." WHERE `item_code` = "..db.escapeString(market_item.item_code)
  db.query(query)
  if market_item.currency == 1 then
  doPlayerSetBalance(cid,getPlayerBalance(cid) - bidder.bid)
  elseif market_item.currency == 2 then
  removePlayerPoints(cid, bidder.bid)
  elseif market_item.currency == 3 then
  removePlayerStarFromBalance(cid, bidder.bid)
  end
  market_item.bidder_id = bidder.id
  market_item.bidder_name = bidder.name
  market_item.bid = bidder.bid
  doPlayerSendMarketBuyItems(cid,Market.category.all, params.page, params.order)
end

function doPlayerRemoveMarketSellItem(cid, item_code)
  if not item_code then return end
  local market_item = Market.items[item_code]
  if not market_item then
	doPlayerPopupFYI(cid, 'invalid market item (not found in market by item_code)')
    return
  elseif market_item.seller_id ~= getPlayerGUID(cid) then
    doPlayerPopupFYI(cid,'This item does not belong to you')
    return
  end
 
  local iWeight = getItemInfo(market_item.itemid).weight * math.max(1, market_item.count)
  local freeCap = getPlayerFreeCap(cid)
  --print(iWeight, freeCap)
  if iWeight >= freeCap then
  doPlayerPopupFYI(cid, "You don't have enough capacity to buy this item")
  return
  end

local query = "SELECT `itemid` FROM `market_items` WHERE `item_code` = " .. market_item.item_code
local resultId = db.storeQuery(query)
local checkId = 0
local checkConfirm = false
if resultId ~= false then
    checkId = result.getDataInt(resultId, "itemid")
    result.free(resultId)
    
    if checkId ~= market_item.itemid then
        doPlayerPopupFYI(cid, "Contact Administrator to remove this item.")
        return
	else
		checkConfirm = true
    end
else
    doPlayerPopupFYI(cid, "Contact Administrator to remove this item. [2]")
    return
end
 if doPlayeraddMarketItem(cid,market_item, market_item.count) ~= 0 or not checkConfirm then
	doPlayerPopupFYI(cid, 'cannot add the item to player make sure you have space.')
    return
	else
        db.query("DELETE FROM `market_items` WHERE `item_code` = " .. market_item.item_code)
  end
  addMarketHistoric(market_item.seller_id, "You removed "..market_item.count.." "..market_item.item_name.." from market.")
  if market_item.bid > 0 and market_item.bidder_id > 0 then
    addMarketMoney(market_item.bid, market_item.bidder_name, market_item.currency)
  end
  Market.items[item_code] = nil
  doPlayerSendMarketSellItems(cid)
end

--

function getMarketFee(price)
  return 0
end
  
function doPlayeraddMarketItem(cid, market_item, count)
  local item = doCreateItemEx(market_item.itemid, count)
  if not item then
	return false
  end
  local query = ("SELECT `attributes` FROM `market_items` WHERE `item_code` = '"..market_item.item_code.."' AND `seller_id`  = "..market_item.seller_id)
  local resultId = db.storeQuery(query)
  if (resultId ~= false) then
	local attributes = result.getDataString(resultId, "attributes")
	if attributes ~= "" then
		local attributesDec = json.decode(attributes)
		if item then
			loadItemAttributes(item, attributesDec)
		end
		result.free(resultId)
	end
  end
  return doPlayerAddItemEx(cid, item)
end

function addMarketItem(market_item, params)
  local item = doCreateItemEx(market_item.itemid, market_item.count)
  if not item then
	return false
  end
  local query = ("SELECT `attributes` FROM `market_items` WHERE `item_code` = '"..market_item.item_code.."' AND `seller_id`  = "..market_item.seller_id)
  local resultId = db.storeQuery(query)
  if (resultId ~= false) then
	local attributes = result.getDataString(resultId, "attributes")
	if attributes ~= "" then
		local attributesDec = json.decode(attributes)
		loadItemAttributes(item, attributesDec)
		result.free(resultId)
	end
  end
  return doPlayerSendMailByName(params.name, item, 1)
end

function addMarketMoney(amount, name, currId)
  local targetPlayer = getPlayerByName(name)
  if currId == 1 then
    if (targetPlayer) then
    doPlayerSetBalance(targetPlayer, getPlayerBalance(targetPlayer) + amount)
    else
    db.query("UPDATE `players` SET `balance` = `balance` + '" .. amount .. "' WHERE `name` = " .. db.escapeString(name))
    end
  elseif currId == 2 then
    if (targetPlayer) then
      addPlayerPoints(targetPlayer, amount)
    else
      local guid = getPlayerGUIDByName(name)
      local aid = getAccountId(guid)
      db.query("UPDATE `accounts` SET `premium_points` = `premium_points` + '" .. amount .. "' WHERE `id` = " .. aid ..";")
    end
  elseif currId == 3 then
    if (targetPlayer) then
      addPlayerStarToBalance(targetPlayer, amount)
    else
      local guid = getPlayerGUIDByName(name)
	db.executeQuery("UPDATE `player_storage` SET `value` = `value` + '" .. amount .. "' WHERE `player_id` = ".. guid .." AND `key` = '" .. PlayerStorageKeys.starBalance .. "'")    end
  end
end

function getAccountId(guid)
    local info = db.getResult("SELECT `account_id` FROM `players` WHERE `id` = " .. guid .. " LIMIT 1")
        if info:getID() ~= LUA_ERROR then
        local aid = info:getDataInt("account_id")
        info:free()
        return aid
    end
     return LUA_ERROR
end

function doPlayertransferMoneyTo(cid, target, amount)
  local balance =  getPlayerBalance(cid)
  if (amount > balance) then
    return false
  end
  
  if (isPlayer(target)) then
    doPlayerSetBalance(target,getPlayerBalance(target) + amount)
  else
    if not playerExists(target) then
      return false
    end
    db.query("UPDATE `players` SET `balance` = `balance` + '" .. amount .. "' WHERE `name` = " .. db.escapeString(target))
  end
  
  doPlayerSetBalance(cid,getPlayerBalance(cid) - amount)
  return true
end

function isArmor(uid) -- Function by Mock the bear.
if(getItemInfo(uid.itemid).armor ~= 0) and (getItemWeaponType(uid.uid) == 0) then
  return true
end
return false
end

function getMarketItemCategory(item)
  local ret = 0

  if(getItemInfo(item).armor ~= 0) then
    ret = Market.category.equipments
    
  elseif (getItemInfo(item).attack ~= 0) then
    ret = Market.category.weapons
    
  --elseif isShield(item) then
    --ret = Market.category.shields
    
  elseif isAmmunition(item) then
    ret = Market.category.ammunitions
    
  elseif isBackpacks(item) then
    ret = Market.category.backpacks
    
  elseif isBoots(item) then
    ret = Market.category.boots
    
  end
  
  return ret
    
  end