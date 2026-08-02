CJSNonDebugLuaConsole = CJSNonDebugLuaConsole or {}

local Mod = CJSNonDebugLuaConsole
Mod.id = "cjsNonDebugLuaConsole"
Mod.version = "1.0.0"
Mod.isMonitoringConsole = false

local monitorConsole

local function getBoundToggleKeys()
	local core = getCore()
	return core:getKey("ToggleLuaConsole"), core:getAltKey("ToggleLuaConsole")
end

local function getRawToggleKeyDown()
	local primaryKey, alternateKey = getBoundToggleKeys()
	if primaryKey and primaryKey > 0 and GameKeyboard.isKeyDownRaw(primaryKey) then
		return primaryKey
	end
	if alternateKey and alternateKey > 0 and GameKeyboard.isKeyDownRaw(alternateKey) then
		return alternateKey
	end
	return nil
end

local function stopMonitoringConsole()
	if not Mod.isMonitoringConsole then
		return
	end
	Events.OnRenderTick.Remove(monitorConsole)
	Mod.isMonitoringConsole = false
end

local function closeConsole(console, consumedKey)
	if consumedKey then
		GameKeyboard.eatKeyPress(consumedKey)
	end
	if console.commandLine then
		console.commandLine:unfocus()
	end
	console:setVisible(false)
	stopMonitoringConsole()
end

monitorConsole = function()
	local console = UIManager.getDebugConsole()
	if not console or not console:isVisible() then
		if console and console.commandLine and console.commandLine:isDoingTextEntry() then
			console.commandLine:unfocus()
		end
		stopMonitoringConsole()
		return
	end

	local toggleKey = getRawToggleKeyDown()
	if toggleKey then
		closeConsole(console, toggleKey)
	end
end

local function openConsole(console)
	console:setVisible(true)
	if console.commandLine then
		console.commandLine:focus()
	end
	if not Mod.isMonitoringConsole then
		Events.OnRenderTick.Add(monitorConsole)
		Mod.isMonitoringConsole = true
	end
end

function Mod.toggle()
	if getDebug() then
		return
	end

	local console = UIManager.getDebugConsole()
	if not console then
		return
	end

	if console:isVisible() then
		closeConsole(console)
	else
		openConsole(console)
	end
end

local function onKeyPressed(key)
	if getDebug() then
		return
	end

	local primaryKey, alternateKey = getBoundToggleKeys()
	if key == primaryKey or key == alternateKey then
		Mod.toggle()
	end
end

Events.OnKeyPressed.Add(onKeyPressed)

print("[" .. Mod.id .. "] Loaded " .. Mod.version .. ".")
