local _911Cds = {}
local _311Cds = {}

function RegisterCommands()
	plsr.Chat:RegisterCommand("911", function(source, args, rawCommand)
		if #rawCommand:sub(4) > 0 then
			local char = plsr.Fetch:CharacterSource(source)
			if
				not plsr.State:Player(source).isCuffed
				and not plsr.State:Player(source).isDead
				and hasValue(char:GetData("States"), "PHONE")
			then
				if _911Cds[source] == nil or os.time() >= _911Cds[source] then
					plsr.Chat.Send.Services:Emergency(source, rawCommand:sub(4))
					_911Cds[source] = os.time() + (60 * 1)
					TriggerClientEvent("Animations:Client:DoPDCallEmote", source)
				else
					plsr.Chat.Send.System:Single(source, "You've Called 911 Recently")
				end
			else
				plsr.Chat.Send.System:Single(source, "You Find It Difficult To Call 911")
			end
		end
	end, {
		help = "Make 911 Call",
		params = {
			{
				name = "Message",
				help = "The Message You Want To Send To 911",
			},
		},
	}, -1)

	plsr.Chat:RegisterCommand("911a", function(source, args, rawCommand)
		if #rawCommand:sub(5) > 0 then
			local char = plsr.Fetch:CharacterSource(source)
			if
				not plsr.State:Player(source).isCuffed
				and not plsr.State:Player(source).isDead
				and hasValue(char:GetData("States"), "PHONE")
			then
				if _911Cds[source] == nil or os.time() >= _911Cds[source] then
					plsr.Chat.Send.Services:EmergencyAnonymous(source, rawCommand:sub(5))
					_911Cds[source] = os.time() + (60 * 1)
					TriggerClientEvent("Animations:Client:DoPDCallEmote", source)
				else
					plsr.Chat.Send.System:Single(source, "You've Called 911 Recently")
				end
			else
				plsr.Chat.Send.System:Single(source, "You Find It Difficult To Call 911")
			end
		end
	end, {
		help = "Make Anonymous 911 Call",
		params = {
			{
				name = "Message",
				help = "The Message You Want To Send To 911",
			},
		},
	}, -1)

	plsr.Chat:RegisterCommand(
		"911r",
		function(source, args, rawCommand)
			if tonumber(args[1]) then
				local target = plsr.Fetch:SID(tonumber(args[1]))
				local char = plsr.Fetch:CharacterSource(source)
				if not hasValue(char:GetData("States"), "PHONE") then
					plsr.Chat.Send.System:Single(source, "You Find It Difficult Replying to 911")
					return
				end
				if target ~= nil then
					plsr.Chat.Send.Services:EmergencyRespond(source, target:GetData("Source"), args[2])
				else
					plsr.Chat.Send.System:Single(source, "Invalid Target 2")
				end
			else
				plsr.Chat.Send.System:Single(source, "Invalid Target 1")
			end
		end,
		{
			help = "Respond To 911 Caller",
			params = {
				{
					name = "Target",
					help = "State ID of the person you want to reply to",
				},
				{
					name = "Message",
					help = "[WRAP IN QUOTES] Message you want to send",
				},
			},
		},
		2,
		{
			{
				Id = "police",
			},
			{
				Id = "ems",
			},
		}
	)

	plsr.Chat:RegisterCommand("311", function(source, args, rawCommand)
		if #rawCommand:sub(4) > 0 then
			local char = plsr.Fetch:CharacterSource(source)
			if
				not plsr.State:Player(source).isCuffed
				and not plsr.State:Player(source).isDead
				and hasValue(char:GetData("States"), "PHONE")
			then
				if _311Cds[source] == nil or os.time() >= _311Cds[source] then
					plsr.Chat.Send.Services:NonEmergency(source, rawCommand:sub(4))
					_311Cds[source] = os.time() + (60 * 1)
					TriggerClientEvent("Animations:Client:DoPDCallEmote", source)
				else
					plsr.Chat.Send.System:Single(source, "You've Called 311 Recently")
				end
			else
				plsr.Chat.Send.System:Single(source, "You Find It Difficult To Call 311")
			end
		end
	end, {
		help = "Make 311 Call",
		params = {
			{
				name = "Message",
				help = "The Message You Want To Send To 311",
			},
		},
	}, -1)

	plsr.Chat:RegisterCommand("311a", function(source, args, rawCommand)
		if #rawCommand:sub(5) > 0 then
			local char = plsr.Fetch:CharacterSource(source)
			if
				not plsr.State:Player(source).isCuffed
				and not plsr.State:Player(source).isDead
				and hasValue(char:GetData("States"), "PHONE")
			then
				if _311Cds[source] == nil or os.time() >= _311Cds[source] then
					plsr.Chat.Send.Services:NonEmergencyAnonymous(source, rawCommand:sub(5))
					_311Cds[source] = os.time() + (60 * 1)
					TriggerClientEvent("Animations:Client:DoPDCallEmote", source)
				else
					plsr.Chat.Send.System:Single(source, "You've Called 311 Recently")
				end
			else
				plsr.Chat.Send.System:Single(source, "You Find It Difficult To Call 311")
			end
		end
	end, {
		help = "Make Anonymous 311 Call",
		params = {
			{
				name = "Message",
				help = "The Message You Want To Send To 311",
			},
		},
	}, -1)

	plsr.Chat:RegisterAdminCommand("testanim", function(source, args, rawCommand)
		TriggerClientEvent("Test:Animation", source, args[1], args[2])
	end, {
		help = "Test",
		params = {
			{
				name = "Dictionary",
				help = "Animation Dictionary",
			},
			{
				name = "Animation",
				help = "Animation",
			},
		},
	}, 2)

	plsr.Chat:RegisterAdminCommand("tems", function(source, args, rawCommand)
		TriggerClientEvent("EMS:Client:Test", source, source)
	end, {
		help = "Test",
	}, -1)

	plsr.Chat:RegisterCommand(
		"311r",
		function(source, args, rawCommand)
			if tonumber(args[1]) then
				local target = plsr.Fetch:SID(tonumber(args[1]))
				local char = plsr.Fetch:CharacterSource(source)
				if not hasValue(char:GetData("States"), "PHONE") then
					plsr.Chat.Send.System:Single(source, "You Find It Difficult Replying to 311")
					return
				end
				if target ~= nil then
					plsr.Chat.Send.Services:NonEmergencyRespond(source, target:GetData("Source"), args[2])
				else
					plsr.Chat.Send.System:Single(source, "Invalid Target 2")
				end
			else
				plsr.Chat.Send.System:Single(source, "Invalid Target 1")
			end
		end,
		{
			help = "Respond To 311 Caller",
			params = {
				{
					name = "Target",
					help = "State ID of the person you want to reply to",
				},
				{
					name = "Message",
					help = "[WRAP IN QUOTES] Message you want to send",
				},
			},
		},
		2,
		{
			{
				Id = "police",
			},
			{
				Id = "ems",
			},
			{
				Id = "prison",
			},
		}
	)

	plsr.Chat:RegisterCommand(
		"rto",
		function(source, args, rawCommand)
			local message = rawCommand:sub(5):gsub("^%s+", "")
			if #message <= 0 then
				plsr.Chat.Send.System:Single(source, "You must provide a message to send")
				return
			end

			local char = plsr.Fetch:CharacterSource(source)
			if char == nil then
				return
			end

			plsr.Chat.Send.Services:RTO(source, message)

			local callsign = char:GetData("Callsign")
			local label = string.format("%s %s | %s", char:GetData("First"), char:GetData("Last"), char:GetData("SID"))
			if callsign ~= nil and tostring(callsign) ~= "" then
				label = string.format("(%s) %s", callsign, label)
			end
			local description = string.format("%s - %s", label, message)

			local coords = GetEntityCoords(GetPlayerPed(source))
			local tpCoords = plsr.State:Player(source).tpLocation
			if tpCoords ~= nil then
				coords = vector3(tpCoords.x, tpCoords.y, tpCoords.z)
			end

			plsr.Callbacks:ClientCallback(source, "EmergencyAlerts:GetStreetName", coords, function(location)
				plsr.EmergencyAlerts:Create(
					"RTO",
					"RTO Broadcast",
					{ "police_alerts", "ems_alerts" },
					location or false,
					description,
					false,
					{
						icon = 162,
						size = 0.9,
						color = 3,
						duration = (60 * 5),
					},
					1
				)
			end)
		end,
		{
			help = "Radio Text (Police / EMS / DOC)",
			params = {
				{
					name = "Message",
					help = "Message you want to send",
				},
			},
		},
		-1,
		{
			{
				Id = "police",
			},
			{
				Id = "ems",
			},
			{
				Id = "prison",
			},
		}
	)
end
