-- LocalScript (StarterGui или StarterPlayerScripts)

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local currentSpeed = 16

-- Тексты для языков
local texts = {
	ru = {
		title = "Скорость",
		speedLabel = "Текущая скорость:",
		placeholder = "Введите скорость",
		minimize = "—",
		maximizeHint = "□",
		settings = "⚙",
		settingsTitle = "Настройки",
		languageLabel = "Язык:",
		bgColorLabel = "Цвет фона:",
		fieldColorLabel = "Цвет поля:",
		langRu = "Русский",
		langEn = "English",
		closeSettings = "✕"
	},
	en = {
		title = "Speed",
		speedLabel = "Current speed:",
		placeholder = "Enter speed",
		minimize = "—",
		maximizeHint = "□",
		settings = "⚙",
		settingsTitle = "Settings",
		languageLabel = "Language:",
		bgColorLabel = "Background:",
		fieldColorLabel = "Field color:",
		langRu = "Russian",
		langEn = "English",
		closeSettings = "✕"
	}
}

local currentLang = "en"   -- <-- изменено на "en"

-- Главный GUI
local gui = Instance.new("ScreenGui")
gui.Name = "SpeedControlGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Основная панель
local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0, 220, 0, 90)
frame.Position = UDim2.new(0.5, -110, 0.5, -45)  -- центр экрана
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
frame.BackgroundTransparency = 0.2
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui

local dragDetector = Instance.new("UIDragDetector")
dragDetector.Parent = frame

-- Верхняя панель с кнопками
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, -10, 0, 24)
topBar.Position = UDim2.new(0, 5, 0, 2)
topBar.BackgroundTransparency = 1
topBar.Parent = frame

-- Заголовок
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(1, -60, 1, 0)  -- чуть меньше, так как нет кнопки закрыть
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = texts[currentLang].title
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 16
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = topBar

-- Кнопка "Настройки"
local settingsBtn = Instance.new("TextButton")
settingsBtn.Name = "SettingsBtn"
settingsBtn.Size = UDim2.new(0, 24, 1, 0)
settingsBtn.Position = UDim2.new(1, -56, 0, 0)  -- сдвинута, так как нет closeBtn
settingsBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
settingsBtn.Text = texts[currentLang].settings
settingsBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
settingsBtn.TextSize = 16
settingsBtn.Font = Enum.Font.SourceSansBold
settingsBtn.BorderSizePixel = 0
settingsBtn.Parent = topBar

-- Кнопка "Свернуть/Развернуть"
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Name = "MinimizeBtn"
minimizeBtn.Size = UDim2.new(0, 24, 1, 0)
minimizeBtn.Position = UDim2.new(1, -28, 0, 0)  -- сразу перед настройками
minimizeBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
minimizeBtn.Text = texts[currentLang].minimize
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextSize = 16
minimizeBtn.Font = Enum.Font.SourceSansBold
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Parent = topBar

-- Контейнер содержимого
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -10, 1, -30)
content.Position = UDim2.new(0, 5, 0, 28)
content.BackgroundTransparency = 1
content.Parent = frame

-- Метка "Текущая скорость:"
local label = Instance.new("TextLabel")
label.Name = "SpeedLabel"
label.Size = UDim2.new(1, 0, 0, 20)
label.Position = UDim2.new(0, 0, 0, 0)
label.BackgroundTransparency = 1
label.Text = texts[currentLang].speedLabel
label.TextColor3 = Color3.fromRGB(200, 200, 200)
label.TextSize = 14
label.Font = Enum.Font.SourceSans
label.Parent = content

-- Поле ввода скорости
local textBox = Instance.new("TextBox")
textBox.Name = "SpeedInput"
textBox.Size = UDim2.new(1, 0, 0, 30)
textBox.Position = UDim2.new(0, 0, 0, 24)
textBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
textBox.TextColor3 = Color3.fromRGB(0, 0, 0)
textBox.Text = tostring(currentSpeed)
textBox.Font = Enum.Font.SourceSans
textBox.TextSize = 18
textBox.PlaceholderText = texts[currentLang].placeholder
textBox.Parent = content

-- Окно настроек
local settingsFrame = Instance.new("Frame")
settingsFrame.Name = "SettingsFrame"
settingsFrame.Size = UDim2.new(0, 200, 0, 160)
settingsFrame.Position = UDim2.new(0.5, -100, 0.5, -80)
settingsFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
settingsFrame.BackgroundTransparency = 0.1
settingsFrame.BorderSizePixel = 0
settingsFrame.Visible = false
settingsFrame.Active = true
settingsFrame.Parent = gui

local settingsDragDetector = Instance.new("UIDragDetector")
settingsDragDetector.Parent = settingsFrame

-- Верхняя строка настроек
local settingsTopBar = Instance.new("Frame")
settingsTopBar.Size = UDim2.new(1, -10, 0, 24)
settingsTopBar.Position = UDim2.new(0, 5, 0, 2)
settingsTopBar.BackgroundTransparency = 1
settingsTopBar.Parent = settingsFrame

local settingsTitleLabel = Instance.new("TextLabel")
settingsTitleLabel.Size = UDim2.new(1, -30, 1, 0)
settingsTitleLabel.Position = UDim2.new(0, 0, 0, 0)
settingsTitleLabel.BackgroundTransparency = 1
settingsTitleLabel.Text = texts[currentLang].settingsTitle
settingsTitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
settingsTitleLabel.TextSize = 16
settingsTitleLabel.Font = Enum.Font.SourceSansBold
settingsTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
settingsTitleLabel.Parent = settingsTopBar

local closeSettingsBtn = Instance.new("TextButton")
closeSettingsBtn.Size = UDim2.new(0, 24, 1, 0)
closeSettingsBtn.Position = UDim2.new(1, -24, 0, 0)
closeSettingsBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
closeSettingsBtn.Text = texts[currentLang].closeSettings
closeSettingsBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeSettingsBtn.TextSize = 16
closeSettingsBtn.Font = Enum.Font.SourceSansBold
closeSettingsBtn.BorderSizePixel = 0
closeSettingsBtn.Parent = settingsTopBar

-- Секция языка
local langLabel = Instance.new("TextLabel")
langLabel.Name = "LangLabel"
langLabel.Size = UDim2.new(1, -10, 0, 20)
langLabel.Position = UDim2.new(0, 5, 0, 30)
langLabel.BackgroundTransparency = 1
langLabel.Text = texts[currentLang].languageLabel
langLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
langLabel.TextSize = 14
langLabel.Font = Enum.Font.SourceSans
langLabel.TextXAlignment = Enum.TextXAlignment.Left
langLabel.Parent = settingsFrame

local langRuBtn = Instance.new("TextButton")
langRuBtn.Size = UDim2.new(0, 80, 0, 24)
langRuBtn.Position = UDim2.new(0, 5, 0, 52)
langRuBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
langRuBtn.Text = texts[currentLang].langRu
langRuBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
langRuBtn.TextSize = 14
langRuBtn.Font = Enum.Font.SourceSans
langRuBtn.BorderSizePixel = 0
langRuBtn.Parent = settingsFrame

local langEnBtn = Instance.new("TextButton")
langEnBtn.Size = UDim2.new(0, 80, 0, 24)
langEnBtn.Position = UDim2.new(0, 90, 0, 52)
langEnBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
langEnBtn.Text = texts[currentLang].langEn
langEnBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
langEnBtn.TextSize = 14
langEnBtn.Font = Enum.Font.SourceSans
langEnBtn.BorderSizePixel = 0
langEnBtn.Parent = settingsFrame

-- Цвет фона панели
local bgLabel = Instance.new("TextLabel")
bgLabel.Name = "BgLabel"
bgLabel.Size = UDim2.new(1, -10, 0, 20)
bgLabel.Position = UDim2.new(0, 5, 0, 82)
bgLabel.BackgroundTransparency = 1
bgLabel.Text = texts[currentLang].bgColorLabel
bgLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
bgLabel.TextSize = 14
bgLabel.Font = Enum.Font.SourceSans
bgLabel.TextXAlignment = Enum.TextXAlignment.Left
bgLabel.Parent = settingsFrame

local bgColors = {
	Color3.fromRGB(40, 40, 40),
	Color3.fromRGB(20, 20, 20),
	Color3.fromRGB(70, 70, 70),
	Color3.fromRGB(20, 30, 50),
	Color3.fromRGB(50, 20, 50)
}
local bgColorButtons = {}
for i, color in ipairs(bgColors) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 24, 0, 24)
	btn.Position = UDim2.new(0, 5 + (i-1)*28, 0, 104)
	btn.BackgroundColor3 = color
	btn.Text = ""
	btn.BorderSizePixel = 0
	btn.Parent = settingsFrame
	table.insert(bgColorButtons, btn)
end

-- Цвет поля ввода
local fieldLabel = Instance.new("TextLabel")
fieldLabel.Name = "FieldLabel"
fieldLabel.Size = UDim2.new(1, -10, 0, 20)
fieldLabel.Position = UDim2.new(0, 5, 0, 132)
fieldLabel.BackgroundTransparency = 1
fieldLabel.Text = texts[currentLang].fieldColorLabel
fieldLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
fieldLabel.TextSize = 14
fieldLabel.Font = Enum.Font.SourceSans
fieldLabel.TextXAlignment = Enum.TextXAlignment.Left
fieldLabel.Parent = settingsFrame

local fieldColors = {
	Color3.fromRGB(255, 255, 255),
	Color3.fromRGB(200, 200, 200),
	Color3.fromRGB(200, 220, 255),
	Color3.fromRGB(200, 255, 200)
}
local fieldColorButtons = {}
for i, color in ipairs(fieldColors) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 24, 0, 24)
	btn.Position = UDim2.new(0, 5 + (i-1)*28, 0, 154)
	btn.BackgroundColor3 = color
	btn.Text = ""
	btn.BorderSizePixel = 0
	btn.Parent = settingsFrame
	table.insert(fieldColorButtons, btn)
end

-- Функция обновления языка
local function updateLanguage(lang)
	currentLang = lang
	titleLabel.Text = texts[lang].title
	label.Text = texts[lang].speedLabel
	textBox.PlaceholderText = texts[lang].placeholder
	minimizeBtn.Text = content.Visible and texts[lang].minimize or texts[lang].maximizeHint
	settingsBtn.Text = texts[lang].settings
	settingsTitleLabel.Text = texts[lang].settingsTitle
	langLabel.Text = texts[lang].languageLabel
	bgLabel.Text = texts[lang].bgColorLabel
	fieldLabel.Text = texts[lang].fieldColorLabel
	langRuBtn.Text = texts[lang].langRu
	langEnBtn.Text = texts[lang].langEn
	closeSettingsBtn.Text = texts[lang].closeSettings
end

-- Применение скорости к персонажу
local function setCharacterSpeed(character, speed)
	if character and character:IsA("Model") then
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			humanoid.WalkSpeed = speed
		end
	end
end

-- Управление свёртыванием
local function maximize()
	frame.Size = UDim2.new(0, 220, 0, 90)
	content.Visible = true
	minimizeBtn.Text = texts[currentLang].minimize
end

local function minimize()
	frame.Size = UDim2.new(0, 220, 0, 28)
	content.Visible = false
	minimizeBtn.Text = texts[currentLang].maximizeHint
end

-- Обработчики кнопок
minimizeBtn.Activated:Connect(function()
	if content.Visible then
		minimize()
	else
		maximize()
	end
end)

settingsBtn.Activated:Connect(function()
	settingsFrame.Visible = true
end)

closeSettingsBtn.Activated:Connect(function()
	settingsFrame.Visible = false
end)

langRuBtn.Activated:Connect(function()
	updateLanguage("ru")
end)

langEnBtn.Activated:Connect(function()
	updateLanguage("en")
end)

-- Смена цвета фона основной панели
for _, btn in ipairs(bgColorButtons) do
	btn.Activated:Connect(function()
		frame.BackgroundColor3 = btn.BackgroundColor3
		-- так как openBtn удалена, убираем её обновление
	end)
end

-- Смена цвета фона поля ввода
for _, btn in ipairs(fieldColorButtons) do
	btn.Activated:Connect(function()
		textBox.BackgroundColor3 = btn.BackgroundColor3
	end)
end

-- Ввод скорости
textBox.FocusLost:Connect(function(enterPressed)
	local num = tonumber(textBox.Text)
	if num then
		num = math.max(0, num)
		currentSpeed = num
		if player.Character then
			setCharacterSpeed(player.Character, currentSpeed)
		end
	else
		textBox.Text = tostring(currentSpeed)
	end
end)

-- Восстановление скорости при возрождении
player.CharacterAdded:Connect(function(character)
	setCharacterSpeed(character, currentSpeed)
	local humanoid = character:WaitForChild("Humanoid", 10)
	if humanoid then
		humanoid.WalkSpeed = currentSpeed
	end
end)

if player.Character then
	setCharacterSpeed(player.Character, currentSpeed)
end
