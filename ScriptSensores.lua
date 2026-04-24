local sensor = script.Parent
local valorOcupado = sensor:WaitForChild("Ocupado")


local partesDentro = 0

sensor.Touched:Connect(function(hit)
	-- Verificamos si es un vehículo
	if hit.Parent:FindFirstChild("DriveSeat") or hit.Parent:FindFirstChild("VehicleSeat") then
		partesDentro = partesDentro + 1

		if valorOcupado.Value == false then
			valorOcupado.Value = true
			print("Estacionamiento Ocupado")
			
		end
	end
end)

sensor.TouchEnded:Connect(function(hit)
	if hit.Parent:FindFirstChild("DriveSeat") or hit.Parent:FindFirstChild("VehicleSeat") then
		partesDentro = partesDentro - 1

		
		task.wait(1) 

		if partesDentro <= 0 then
			partesDentro = 0 
			valorOcupado.Value = false
			print("Estacionamiento Libre")
			e
		end
	end
end)