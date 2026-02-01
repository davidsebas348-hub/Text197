-- ===============================
-- AUTO CLICK IZQUIERDO SOLO SI NO TENEMOS KNIFE
-- ===============================

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- Función para saber si tenemos una Tool que NO sea Knife
local function TieneOtraTool()
	for _, tool in ipairs(character:GetChildren()) do
		if tool:IsA("Tool") and tool.Name ~= "Knife" then
			return true
		end
	end
	return false
end

-- Simular click izquierdo
local function ClickIzquierdo()
	VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
	task.wait(0.05)
	VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
end

-- Actualizar character al respawnear
player.CharacterAdded:Connect(function(char)
	character = char
end)

-- Loop principal
while true do
	task.wait(0.2)

	if TieneOtraTool() then
		ClickIzquierdo()
	end
end
