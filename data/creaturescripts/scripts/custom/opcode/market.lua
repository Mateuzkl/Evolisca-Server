dofile(getDataDir() .. 'lib/market_functions.lua')
function onExtendedOpcode(cid, opcode, buffer)
  if opcode == Market.config.opcode then
    local receive = json.decode(buffer)
    if type(receive) ~= "table" then return end
    if type(receive.protocol) ~= "string" then return end
    if receive.protocol == "buy_items" then
      doPlayerSendMarketBuyItems(cid, receive.category, receive.page, receive.order, receive.search_string)
    elseif receive.protocol == "sell_items" then
      doPlayerSendMarketSellItems(cid)
    elseif receive.protocol == "sell_item" then
      doPlayerSellMarketItem(cid, receive)
    elseif receive.protocol == "buy_item" then
      doPlayerbuyMarketItem(cid, receive)
    elseif receive.protocol == "bid_item" then
      doPlayerbidMarketItem(cid,receive)
    elseif receive.protocol == "selectItemToSell" then
      canPlayerSellMarket(cid,receive)
    elseif receive.protocol == "cancelsell_item" then
      doPlayerRemoveMarketSellItem(cid, receive.item_code)
    elseif receive.protocol == "historic" then
      doPlayerSendMarketHistoric(cid)
    end
  end
end