-- =========================================================================
-- BANANA CAT HUB - LOADER (BLOX FRUITS SEAS 1, 2 E 3)
-- =========================================================================
local MAIN_URL = "https://raw.githubusercontent.com/SEU_USUARIO/SEU_REPOSITORIO/main/main.lua" -- <<< COLE SEU LINK RAW AQUI

local SEAS = { [2753915549] = true, [4442272183] = true, [7449423635] = true }
local StarterGui = game:GetService("StarterGui")
local env = (typeof(getgenv) == "function" and getgenv()) or _G

local function notify(msg)
	pcall(function()
		StarterGui:SetCore("SendNotification", { Title = "Banana Cat Hub", Text = msg, Duration = 4 })
	end)
end

if not SEAS[game.PlaceId] then
	notify("Entre no Blox Fruits (Sea 1, 2 ou 3) para usar.")
	return
end

if env.BananaCatLoaded then
	notify("O Banana Cat Hub ja esta aberto!")
	return
end

env.BananaCatLoaded = true
notify("Carregando Banana Cat Hub...")

local ok, err = pcall(function()
	local src = game:HttpGet(MAIN_URL)
	local fn = loadstring(src)
	if type(fn) ~= "function" then
		error("Falha ao compilar main.lua")
	end
	fn()
end)

if not ok then
	env.BananaCatLoaded = false
	warn("[Banana Cat Hub Loader Error]: " .. tostring(err))
	notify("Erro de conexao ou falha ao baixar o script do GitHub.")
end
