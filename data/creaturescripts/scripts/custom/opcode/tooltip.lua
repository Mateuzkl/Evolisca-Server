function onExtendedOpcode(cid, opcode, buffer)

 if opcode == 5 then
       local json_status, json_data =
    pcall(
    function()
      return json.decode(buffer)
    end
  )
  if not json_status then
    print("SHOP json error: " .. json_data)
    return false
  end

  local action = json_data["action"]
  local data = json_data["data"]
  if not action or not data then
    return false
  end


local pos = Position(data[1], data[2], data[3], data[4])

if action == "check" then

end
end
 return true
end