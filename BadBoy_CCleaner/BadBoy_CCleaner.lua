
local function removeIconTag(tag)
	if ICON_TAG_LIST[utf8.lower(tag:sub(2, -2))] then return "" end
end
local replace = string.gsub
local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(frame, evt, addon)
	if addon ~= "BadBoy_CCleaner" then return end
	if type(BADBOY_CCLEANER) ~= "table" then
		BADBOY_CCLEANER = {
			"rape",
			"anal",
			"murloc",
		}
	end
	for i = #BADBOY_CCLEANER, 1, -1 do
		local word = BADBOY_CCLEANER[i]
		if type(word) == "string" and word:find("%S") then
			BADBOY_CCLEANER[i] = utf8.lower(word)
		else
			tremove(BADBOY_CCLEANER, i)
		end
	end
	BadBoyCCleanerEditBox:SetText(table.concat(BADBOY_CCLEANER, "\n"))
	BadBoyCCleanerNoIconButton:SetChecked(BADBOY_NOICONS)

	--main filtering function
	ChatFrame_AddMessageEventFilter("CHAT_MSG_CHANNEL", function(_,_,msg,player,...)
		local chanid = select(5, ...)
		if chanid == 0 then return end
		local lowered = utf8.lower(msg)
		for i=1, #BADBOY_CCLEANER do
			if lowered:find(BADBOY_CCLEANER[i], 1, true) then
				return true --found a trigger, filter
			end
		end
		if BADBOY_NOICONS then
			local stripped = replace(msg, "%b{}", removeIconTag)
			if stripped ~= msg then --only modify message if we removed an icon
				return false, stripped, player, ...
			end
		end
	end)

	frame:SetScript("OnEvent", nil)
	frame:UnregisterEvent("ADDON_LOADED")
end)

