local carpetaSensores = workspace:WaitForChild("Sensores")
local pantallaPart = carpetaSensores:WaitForChild("Contador")
local label = pantallaPart.SurfaceGui:WaitForChild("TextoLibre")

-- Colores Neón (Valores RGB brillantes)
local VERDE_NEON = Color3.fromRGB(57, 255, 20)
local ROJO_NEON = Color3.fromRGB(255, 7, 58)

local function actualizarConteo()
	local totalCajones = 74 
	local ocupados = 0

	for _, objeto in pairs(carpetaSensores:GetDescendants()) do
		if objeto:IsA("BoolValue") and objeto.Name == "Ocupado" then
			if objeto.Value == true then
				ocupados = ocupados + 1
			end
		end
	end

	local libres = totalCajones - ocupados

	-- Formato de texto con RichText para colores individuales
	label.RichText = true -- ACTIVAR ESTO ES IMPORTANTE

	label.Text = string.format(
		'<font color="rgb(57,255,20)">TOTAL: %d</font>\n' ..
			'<font color="rgb(255,7,58)">OCUPADOS: %d</font>\n' ..
			'<font color="rgb(57,255,20)">LIBRES: %d</font>',
		totalCajones, ocupados, libres
	)
end

-- Conectar los eventos
for _, v in pairs(carpetaSensores:GetDescendants()) do
	if v:IsA("BoolValue") and v.Name == "Ocupado" then
		v.Changed:Connect(actualizarConteo)
	end
end

carpetaSensores.DescendantAdded:Connect(function(new)
	if new:IsA("BoolValue") and new.Name == "Ocupado" then
		new.Changed:Connect(actualizarConteo)
	end
end)

actualizarConteo()