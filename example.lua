--[[
    Contoh penggunaan MenuLib v2.0 dengan semua komponen baru:
    - Paragraph, ColorPicker, MultiDropdown, Dropdown (Search + Scroll)
    - Keybind (Backspace / Escape untuk reset ke None)
    - Live Style / Accent switcher, Watermark, Config Save/Load
]]

-- Saat sudah di-upload ke GitHub, ganti baris ini dengan:
-- local MenuLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/USERNAME/REPO/main/MenuLib.lua"))()
local MenuLib = require(script.Parent.MenuLib)

local Window = MenuLib:CreateWindow({
    Title = "My Script Hub",
    Subtitle = "v2.0",
    Style = "Minimalist", -- "Minimalist" | "Cyber" | "Mobile" | "Dashboard"
    ConfigFolder = "MyHubConfigs",
    ToggleKey = Enum.KeyCode.RightControl,
    AutoScale = true,
    Resizable = true,
    Watermark = true,
})

-- Tab 1: Main
local MainTab = Window:CreateTab("Main")

local Left = MainTab:AddCard("Kontrol Utama", 1)
Left:AddParagraph("Selamat Datang", "Semua callback sudah dibungkus pcall agar aman kalau ada error.")

Left:AddButton("Tes Notifikasi", function()
    Window:Notify({
        Title = "MenuLib v2.0",
        Content = "Semua komponen aktif dan berjalan normal.",
        Duration = 3,
    })
end)

Left:AddToggle("Aktifkan Fitur", false, function(state)
    print("Toggle status:", state)
end, "main_feature")

Left:AddSlider("Kecepatan", 16, 120, 16, function(val)
    print("Slider value:", val)
end, "walk_speed")

local Right = MainTab:AddCard("Pilihan & Input", 2)
Right:AddDropdown("Mode", { "Normal", "Cepat", "Otomatis", "Ringan", "Agresif" }, "Normal", function(choice)
    print("Mode dipilih:", choice)
end, "mode_select")

Right:AddMultiDropdown("Filter", { "Player", "NPC", "Item", "Chest", "Boss" }, { "NPC" }, function(selectedList)
    print("Filter aktif:", table.concat(selectedList, ", "))
end, "target_filter")

Right:AddInput("Target / Nama", "Ketik di sini...", function(text, enterPressed)
    print("Input:", text, "Enter:", enterPressed)
end, "target_name")

Right:AddKeybind("Hotkey Aksi", Enum.KeyCode.F, function(key)
    print("Keybind ditekan:", key.Name)
end, "action_key")

-- Tab 2: Theme & Config
local SettingsTab = Window:CreateTab("Settings")

local ThemeCard = SettingsTab:AddCard("Tampilan & Tema", 1)
ThemeCard:AddDropdown("Style Preset", { "Minimalist", "Cyber", "Mobile", "Dashboard" }, "Minimalist", function(style)
    Window:SetStyle(style)
end)

ThemeCard:AddColorPicker("Warna Aksen", Color3.fromRGB(88, 101, 242), function(color)
    Window:SetAccent(color)
end, "accent_color")

ThemeCard:AddToggle("Tampilkan Watermark", true, function(on)
    Window:SetWatermark(on)
end, "show_watermark")

local ConfigCard = SettingsTab:AddCard("Config (JSON)", 2)
local cfgInput = ConfigCard:AddInput("Nama Config", "default")
ConfigCard:AddButton("Save Config", function()
    Window:SaveConfig(cfgInput:Get() ~= "" and cfgInput:Get() or "default")
end)
ConfigCard:AddButton("Load Config", function()
    Window:LoadConfig(cfgInput:Get() ~= "" and cfgInput:Get() or "default")
end)
ConfigCard:AddButton("Hapus UI", function()
    Window:Destroy()
end)
