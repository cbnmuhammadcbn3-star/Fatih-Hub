--[[
    ⚡ RAYFIELD SCRIPT - 5 Fitur Lengkap ⚡
    Fitur: Freezer, Lompat Tinggi, Lari Cepat, Noclip
    Dengan Drag & Minimize (otomatis dari Rayfield)
    Shortcut: F, X, Z, V
--]]

-- Load Rayfield Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Buat Window
local Window = Rayfield:CreateWindow({
    Name = "⚡ SUPER SCRIPT ⚡",
    Icon = 0,
    LoadingTitle = "Loading Script...",
    LoadingSubtitle = "by Creator",
    Theme = "Default",
    ToggleUIKeybind = "K",  -- Tekan K buat hide/show GUI
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "SuperScript",
        FileName = "Config"
    },
    KeySystem = false  -- Ganti ke true kalo mau pake key system
})

--==================== VARIABEL GLOBAL ====================--
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Default values
local DEFAULT_WALKSPEED = 16
local DEFAULT_JUMPPOWER = 50

-- Fitur state
local features = {
    frozen = false,
    speed = false,
    highJump = false,
    noclip = false
}

-- Simpan nilai asli
local originalWalkSpeed = DEFAULT_WALKSPEED
local originalJumpPower = DEFAULT_JUMPPOWER

--==================== FUNGSI UPDATE KARAKTER ====================--
local function updateCharacter()
    character = player.Character or player.CharacterAdded:Wait()
    humanoid = character:WaitForChild("Humanoid")
    
    -- Terapkan ulang fitur yang aktif
    if features.frozen then
        humanoid.WalkSpeed = 0
    end
    if features.highJump then
        humanoid.JumpPower = 100
    end
    if features.speed then
        humanoid.WalkSpeed = 50
    end
end

player.CharacterAdded:Connect(updateCharacter)

--==================== FUNGSI TOGGLE FITUR ====================--
local function toggleFreezer()
    features.frozen = not features.frozen
    
    if features.frozen then
        originalWalkSpeed = humanoid.WalkSpeed
        humanoid.WalkSpeed = 0
        Rayfield:Notify({
            Title = "❄️ Freezer",
            Content = "Fitur diaktifkan!",
            Duration = 2
        })
    else
        humanoid.WalkSpeed = originalWalkSpeed
        Rayfield:Notify({
            Title = "❄️ Freezer",
            Content = "Fitur dinonaktifkan!",
            Duration = 2
        })
    end
end

local function toggleSpeed()
    features.speed = not features.speed
    
    if features.speed then
        originalWalkSpeed = humanoid.WalkSpeed
        humanoid.WalkSpeed = 50
        Rayfield:Notify({
            Title = "🦘 Lari Cepat",
            Content = "Fitur diaktifkan! (Speed: 50)",
            Duration = 2
        })
    else
        humanoid.WalkSpeed = originalWalkSpeed
        Rayfield:Notify({
            Title = "🦘 Lari Cepat",
            Content = "Fitur dinonaktifkan!",
            Duration = 2
        })
    end
end

local function toggleHighJump()
    features.highJump = not features.highJump
    
    if features.highJump then
        originalJumpPower = humanoid.JumpPower
        humanoid.JumpPower = 100
        Rayfield:Notify({
            Title = "⬆️ Lompat Tinggi",
            Content = "Fitur diaktifkan! (Jump: 100)",
            Duration = 2
        })
    else
        humanoid.JumpPower = originalJumpPower
        Rayfield:Notify({
            Title = "⬆️ Lompat Tinggi",
            Content = "Fitur dinonaktifkan!",
            Duration = 2
        })
    end
end

local function toggleNoclip()
    features.noclip = not features.noclip
    
    if features.noclip then
        Rayfield:Notify({
            Title = "👻 Noclip",
            Content = "Fitur diaktifkan!",
            Duration = 2
        })
    else
        -- Restore collision
        if character then
            for _, part in ipairs(character:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    part.CanCollide = true
                end
            end
        end
        Rayfield:Notify({
            Title = "👻 Noclip",
            Content = "Fitur dinonaktifkan!",
            Duration = 2
        })
    end
end

--==================== NOCLIP LOOP ====================--
RunService.Stepped:Connect(function()
    if features.noclip and character then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

--==================== KEYBOARD SHORTCUTS ====================--
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    local key = input.KeyCode
    
    if key == Enum.KeyCode.F then
        toggleFreezer()
    elseif key == Enum.KeyCode.X then
        toggleSpeed()
    elseif key == Enum.KeyCode.Z then
        toggleHighJump()
    elseif key == Enum.KeyCode.V then
        toggleNoclip()
    end
end)

--==================== BUAT TAB & SECTION ====================--
local MainTab = Window:CreateTab("⚡ Main", nil)
local MainSection = MainTab:CreateSection("Movement Mods")

-- Tombol Freezer
MainTab:CreateButton({
    Name = "❄️ Freezer",
    Callback = toggleFreezer
})

-- Tombol Lari Cepat
MainTab:CreateButton({
    Name = "🦘 Lari Cepat",
    Callback = toggleSpeed
})

-- Tombol Lompat Tinggi
MainTab:CreateButton({
    Name = "⬆️ Lompat Tinggi",
    Callback = toggleHighJump
})

-- Tombol Noclip
MainTab:CreateButton({
    Name = "👻 Tembus Objek (Noclip)",
    Callback = toggleNoclip
})

--==================== TAB SETTINGS (Opsional) ====================--
local SettingsTab = Window:CreateTab("⚙️ Settings", nil)
local SettingsSection = SettingsTab:CreateSection("Info")

SettingsTab:CreateLabel("Shortcut Keys:")
SettingsTab:CreateLabel("   F = Freezer")
SettingsTab:CreateLabel("   X = Lari Cepat")
SettingsTab:CreateLabel("   Z = Lompat Tinggi")
SettingsTab:CreateLabel("   V = Noclip")
SettingsTab:CreateLabel("   K = Hide/Show GUI")

SettingsTab:CreateButton({
    Name = "Destroy GUI",
    Callback = function()
        Rayfield:Destroy()
    end
})

-- Notifikasi selesai
Rayfield:Notify({
    Title = "✅ Script Loaded!",
    Content = "Tekan K untuk toggle GUI",
    Duration = 3
})

print("✅ Super Script Rayfield loaded!")
