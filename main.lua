local player = game.Players.LocalPlayer
local button = script.Parent

-- Configuración del salto
local saltoNormal = 50
local superSalto = 150 -- Cambia este número para saltar más alto

button.MouseButton1Click:Connect(function()
    local character = player.Character
    if character and character:FindFirstChild("Humanoid") then
        -- Cambiamos la propiedad JumpPower
        character.Humanoid.UseJumpPower = true
        character.Humanoid.JumpPower = superSalto
        
        button.Text = "¡Súper Salto Activo!"
        button.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- Verde
        
        -- Esperar 5 segundos y volver a la normalidad
        task.wait(5)
        
        character.Humanoid.JumpPower = saltoNormal
        button.Text = "Saltar Mucho"
        button.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- Blanco
    end
end)
