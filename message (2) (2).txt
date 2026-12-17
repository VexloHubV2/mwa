--[[ Made by Stizzyyy · https://rscripts.net/@Stizzyyy
     My scripts are ALWAYS free and keyless.
     If you find my features or code behind a key system, it's a stolen re-upload, not mine. ]]
local CHANGELOG = {
	{"2026-12-09", "Extras: automatic reconnect after connection loss or timeout, with saved settings and five delayed retries."}, -- newest first; add a line for every change, it shows in the menu under Extras > Changelog
	{"2026-12-08", "Reloading after a teleport now always picks up the newest version (it could reuse an older cached copy)."},
	{"2026-12-06", "Released."},
}
local function set3d(on) -- 3D off: Roblox shows white behind the menu, so lay a black screen under it
	local RunS3 = game:GetService("RunService") pcall(RunS3.Set3dRenderingEnabled, RunS3, on)
	local G = getgenv and getgenv() or _G
	if on then if G.StizzyyyBlack then pcall(G.StizzyyyBlack.Destroy, G.StizzyyyBlack) G.StizzyyyBlack = nil end return end
	if G.StizzyyyBlack and G.StizzyyyBlack.Parent then return end
	pcall(function()
		local ok, root = pcall(function() return gethui and gethui() end)
		local sg = Instance.new("ScreenGui") sg.Name = "StizzyyyBlack" sg.IgnoreGuiInset = true sg.ResetOnSpawn = false sg.DisplayOrder = -1
		local f = Instance.new("Frame") f.Size = UDim2.fromScale(1, 1) f.BackgroundColor3 = Color3.new(0, 0, 0) f.BorderSizePixel = 0 f.Parent = sg
		sg.Parent = ok and root or game:GetService("CoreGui") G.StizzyyyBlack = sg
	end)
end
-- Stizzyyy Discord card: the hub loads once the player picks Copy invite / No thanks / X (never breaks the hub)
do
	local done = true
	pcall(function()
		local G = getgenv and getgenv() or _G
		if G.StizzyyyPromoShown then return end
		G.StizzyyyPromoShown = true
		local FILE = "StizzyyyDiscord.txt" -- asked recently? skip, so server hops and auto-reloads don't stop on it
		local okr, last = pcall(function() return isfile(FILE) and tonumber(readfile(FILE)) end)
		if okr and last and os.time() - last < 6 * 3600 then return end
		local INVITE = "https://discord.gg/X79eN3ekY8"
		local TS = game:GetService("TweenService")
		local ok, root = pcall(function() return gethui and gethui() end)
		if not (ok and root) then root = game:GetService("CoreGui") end
		local function new(c, p, par) local i = Instance.new(c) for k, v in pairs(p) do i[k] = v end i.Parent = par return i end
		local function tw(o, t, p, s) local x = TS:Create(o, TweenInfo.new(t, s or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), p) x:Play() return x end
		local BLURPLE = Color3.fromRGB(88, 101, 242)
		local sg = new("ScreenGui", {Name = "StizzyyyDiscord", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1e4, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, root)
		local card = new("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(380, 122), BackgroundColor3 = Color3.fromRGB(18, 18, 24), BackgroundTransparency = 0.12, ClipsDescendants = true}, sg)
		new("UICorner", {CornerRadius = UDim.new(0, 14)}, card)
		local scale = new("UIScale", {Scale = 0}, card)
		local stroke = new("UIStroke", {Thickness = 1.5, Color = Color3.new(1, 1, 1), Transparency = 0.2}, card)
		local sgrad = new("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, BLURPLE), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(235, 69, 158)), ColorSequenceKeypoint.new(1, BLURPLE)})}, stroke)
		local shine = new("Frame", {Size = UDim2.new(0, 60, 2, 0), Position = UDim2.new(0, -80, -0.5, 0), Rotation = 20, BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.88, BorderSizePixel = 0, ZIndex = 5}, card)
		local icon = new("Frame", {Position = UDim2.fromOffset(16, 18), Size = UDim2.fromOffset(52, 52), BackgroundColor3 = BLURPLE}, card)
		new("UICorner", {CornerRadius = UDim.new(0, 14)}, icon)
		new("TextLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "💬", TextSize = 26, Font = Enum.Font.GothamBold, TextColor3 = Color3.new(1, 1, 1)}, icon)
		new("TextLabel", {Position = UDim2.fromOffset(82, 14), Size = UDim2.new(1, -120, 0, 22), BackgroundTransparency = 1, Text = "Join Stizzyyy's Discord", TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = Color3.new(1, 1, 1)}, card)
		new("TextLabel", {Position = UDim2.fromOffset(82, 36), Size = UDim2.new(1, -96, 0, 18), BackgroundTransparency = 1, Text = "Quicker and early access to my scripts", TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = Color3.fromRGB(190, 190, 205)}, card)
		new("TextLabel", {Position = UDim2.fromOffset(82, 54), Size = UDim2.new(1, -96, 0, 16), BackgroundTransparency = 1, Text = "discord.gg/X79eN3ekY8", TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = Color3.fromRGB(150, 150, 170)}, card)
		local yes = new("TextButton", {Position = UDim2.fromOffset(82, 82), Size = UDim2.fromOffset(130, 28), BackgroundColor3 = BLURPLE, Text = "Copy invite", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1)}, card)
		new("UICorner", {CornerRadius = UDim.new(1, 0)}, yes)
		local no = new("TextButton", {Position = UDim2.fromOffset(222, 82), Size = UDim2.fromOffset(100, 28), BackgroundColor3 = Color3.fromRGB(45, 45, 56), Text = "No thanks", Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.fromRGB(200, 200, 212)}, card)
		new("UICorner", {CornerRadius = UDim.new(1, 0)}, no)
		local close = new("TextButton", {Position = UDim2.new(1, -30, 0, 8), Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1, Text = "✕", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.fromRGB(160, 160, 175)}, card)
		local alive = true
		local function finish()
			if not alive then return end alive = false
			pcall(writefile, FILE, tostring(os.time()))
			tw(scale, 0.35, {Scale = 0}, Enum.EasingStyle.Back).Completed:Wait()
			sg:Destroy() done = true
		end
		yes.MouseButton1Click:Connect(function()
			if not alive then return end
			local copied = pcall(function() (setclipboard or toclipboard)(INVITE) end)
			yes.Text = copied and "Copied! ✓" or "Link above ↑"
			tw(yes, 0.15, {Size = UDim2.fromOffset(138, 30)}) task.wait(0.15) tw(yes, 0.2, {Size = UDim2.fromOffset(130, 28)})
			task.wait(0.9) finish()
		end)
		no.MouseButton1Click:Connect(function() task.spawn(finish) end)
		close.MouseButton1Click:Connect(function() task.spawn(finish) end)
		done = false -- only now (everything is built and wired), so a broken card can never hold the hub
		tw(scale, 0.6, {Scale = 1}, Enum.EasingStyle.Back) -- pop in, centre of the screen
		task.spawn(function() -- moving gradient border, shine sweep, breathing button
			local t0 = os.clock()
			while alive and sg.Parent do
				local t = os.clock() - t0
				sgrad.Rotation = (t * 90) % 360
				shine.Position = UDim2.new(0, -80 + ((t * 260) % 620), -0.5, 0)
				icon.Rotation = math.sin(t * 3) * 6
				yes.BackgroundColor3 = BLURPLE:Lerp(Color3.fromRGB(120, 132, 255), (math.sin(t * 4) + 1) / 2)
				task.wait()
			end
		end)
	end)
	while not done do task.wait(0.1) end
end
--[[ Anime Pixel Legends Hub — PC + mobile
     RightShift = show/hide menu · F6 = pause everything
     Mode queue (story, raid, boss rush, elemental rush, world boss, guild boss, secret boss, arena, dungeon),
     auto summon with gem protection, best team, levels, awakening, gear, crests, pets, ramen, guild, tavern, rewards, Extras. ]]

if game.GameId ~= 10774764208 then return end -- Anime Pixel Legends only
if not game:IsLoaded() then game.Loaded:Wait() end
local G = getgenv()
if G.HAPL and G.HAPL.Unload then pcall(G.HAPL.Unload) end
local H = {conns = {}, insts = {}, alive = true, paused = false, queued = false}
G.HAPL = H
print("[Anime Pixel Legends Hub] by Stizzyyy · always free & keyless · rscripts.net/@Stizzyyy | Release stz-6e7dae4d513f095d | Author stz-auth-v1")
function H.Unload() H.alive = false for _, c in ipairs(H.conns) do pcall(c.Disconnect, c) end for _, i in ipairs(H.insts) do pcall(i.Destroy, i) end end -- replaced once fully loaded

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Http = game:GetService("HttpService")
local RS = game:GetService("ReplicatedStorage")
local RunS = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
while not Players.LocalPlayer do task.wait() end
local LP = Players.LocalPlayer
local okHui, HUI = pcall(function() return gethui and gethui() end)
if not (okHui and HUI) then HUI = game:GetService("CoreGui") end

local function conn(sig, f) local c = sig:Connect(function(...) pcall(f, ...) end) H.conns[#H.conns + 1] = c return c end
local function inst(cls, p, parent) local i = Instance.new(cls) for k, v in pairs(p or {}) do i[k] = v end if parent then i.Parent = parent end return i end
local function loop(dt, f) task.spawn(function() while H.alive do if not H.paused then pcall(f) end task.wait(type(dt) == "function" and dt() or dt) end end) end

----------------------------------------------------------------- settings (auto-saved)
local S = {
	-- play
	AutoSpecials = false, SpeedPick = "Fastest unlocked", WaveReset = 0, LowFx = false, GearAb = false,
	Queue = false, Order = "WorldBoss,GuildBoss,BossRush,Raid,ElemRush,Arena,Dungeon,Story",
	Story = "Off", StoryDiff = "Auto", StoryStage = 1, PowerGate = 80,
	Retry = true, RestAfter = 3, RestMins = 10,
	Revive = false, ReviveKeep = 0, ReviveMax = 5,
	-- bosses
	Raid = false, RaidBoss = "First unlocked", RaidDiff = "NORMAL",
	Rush = false, RushPick = "First", RushBank = 0,
	Elem = false, ElemBoss = "Any",
	WB = false, GBoss = false, SecretFight = false, SecretPower = true,
	Arena = false, ArenaMax = 110,
	Dungeon = false, DungeonDiff = 1,
	-- summon
	Summon = false, Banner = "Standard", Tier = "Normal", Batch = 10, GemReserve = 5000, SummonMax = 0, StopMythic = true, Want = "",
	FreeSummon = false, SkipAnim = false, GemCap = 0,
	-- heroes
	BestTeam = false, TeamMode = "Meta (2 front, healer, damage)", SwapLevel = 0,
	AutoLevel = false, LevelWho = "Team", TargetLevel = 0, LevelOrder = "Lowest first",
	Awaken = false, Dupes = false, Medals = false, Bond = false, Skill = false, SkillPath = "Branch 1 first",
	ScrollKeep = 0,
	-- gear
	EquipGear = false, UpgradeGear = false, UpgradeMin = 1, Reforge = false, ReforgeTier = 3, Salvage = false, SalvageMax = 1, OreKeep = 0,
	Crests = false, CrestRarity = 3, CrestKeep = 0,
	-- pets
	Hatch = false, EggKeep = 0, HatchBatch = 1, Beast = false, EquipPet = false, Fuse = false, SellPets = false, KeepPets = 2, KeepShiny = true,
	-- ramen
	Cook = false, Meal = "", MealKeep = 1, Eat = false,
	-- guild + tavern
	GuildDaily = false, Donate = 0, GuildClaims = false, GuildShop = false, GuildShopItems = "ekey,scroll,ore,crest,egg", TokenKeep = 0,
	JoinGuild = false, GuildId = "", Tavern = false, TavernMax = 24, ProtectTeam = true,
	-- rewards
	Claims = false, LootBags = false, Codes = "", ArenaShop = false, ArenaShopItems = "gems,scroll,crest,egg,mtoken", Gifts = false, Tutorial = false,
	-- extras
	Panel = true, Notify = true, AntiAFK = true, ReloadTP = true, No3D = false,
}
local CFG = "AnimePixelLegendsHub.json"
pcall(function() local t = Http:JSONDecode(readfile(CFG)) for k, v in pairs(t) do if S[k] ~= nil and type(v) == type(S[k]) then S[k] = v end end end)
H.S = S
local function save() pcall(function() writefile(CFG, Http:JSONEncode(S)) end) end
local function side(fn, ...) -- game module calls run in a throwaway thread: they can strip executor capabilities from the caller
	local res
	task.spawn(function(...) res = table.pack(pcall(fn, ...)) end, ...)
	local t0 = os.clock()
	while not res do if os.clock() - t0 > 10 then return nil end task.wait() end
	if not res[1] then return nil end
	return table.unpack(res, 2, res.n)
end

----------------------------------------------------------------- UI library (glass) · themes are shared by every Stizzyyy hub
-- dark glassmorphism window + soft glass cards + liquid glass pills
-- C keeps the same keys the hubs already use (clay = primary accent); C.accent2 = secondary accent
local C = {}
local PRESETS = {
	{name = "Claude Glass",   bg = "141311", side = "1E1C1A", card = "2A2724", stroke = "4A453F", text = "F2EEE6", muted = "9A948A", primary = "D97757", secondary = "F2B880"},
	{name = "ChatGPT / Codex", bg = "0D0D0D", side = "171717", card = "212121", stroke = "3A3A3A", text = "ECECEC", muted = "8E8EA0", primary = "10A37F", secondary = "74AA9C"},
	{name = "Solara",         bg = "0E0B16", side = "161224", card = "201A33", stroke = "3B3157", text = "F1EEFA", muted = "A39BBF", primary = "9D5CFF", secondary = "5B8CFF"},
	{name = "Discord",        bg = "1E1F22", side = "2B2D31", card = "313338", stroke = "45474E", text = "F2F3F5", muted = "B5BAC1", primary = "5865F2", secondary = "EB459E"},
	{name = "Netflix",        bg = "0B0B0B", side = "141414", card = "1F1F1F", stroke = "363636", text = "FFFFFF", muted = "B3B3B3", primary = "E50914", secondary = "B81D24"},
	{name = "Grok",           bg = "000000", side = "0A0A0A", card = "151515", stroke = "2F2F2F", text = "FFFFFF", muted = "8B8B8B", primary = "E7E9EA", secondary = "6E6E6E"},
}
local THEME_FILE = "StizzyyyUI.json"
local TH = {preset = "Claude Glass", glass = 20}
pcall(function() local t = Http:JSONDecode(readfile(THEME_FILE)) for k, v in pairs(t) do TH[k] = v end end)
TH.glass = math.clamp(tonumber(TH.glass) or 20, 20, 45) -- below 20% the glass loses its depth
local function presetOf(n) for _, p in ipairs(PRESETS) do if p.name == n then return p end end return PRESETS[1] end
local function hex(h) local ok, c = pcall(Color3.fromHex, tostring(h or "")) return ok and c or nil end
local function loadTheme()
	local p = presetOf(TH.preset)
	for _, k in ipairs({"bg", "side", "card", "stroke", "text", "muted"}) do C[k] = hex(p[k]) end
	C.clay = hex(TH.primary) or hex(p.primary)
	C.accent2 = hex(TH.secondary) or hex(p.secondary)
	C.primary, C.secondary = C.clay, C.accent2
end
loadTheme()
local WHITE = Color3.new(1, 1, 1)
local function face(w) return Font.new("rbxasset://fonts/families/Montserrat.json", w or Enum.FontWeight.Regular) end
local MED, SEMI, BOLD = Enum.FontWeight.Medium, Enum.FontWeight.SemiBold, Enum.FontWeight.Bold

-- every themed property is registered, so switching theme recolours the whole menu live
local themed, painters = {}, {}
local function th(i, prop, role) themed[#themed + 1] = {i, prop, role} i[prop] = C[role] return i end
local function painter(f) painters[#painters + 1] = f f() return f end
local grads = {}
local function accentGrad(parent, rot)
	local g = inst("UIGradient", {Rotation = rot or 0, Color = ColorSequence.new(C.clay, C.accent2)}, parent)
	grads[#grads + 1] = g
	return g
end
local glassParts = {} -- {instance, extra transparency}
local function glassy(i, extra) glassParts[#glassParts + 1] = {i, extra or 0} i.BackgroundTransparency = math.clamp(TH.glass / 100 + (extra or 0), 0, 0.95) return i end

local Gui = inst("ScreenGui", {Name = "HPUI" .. math.random(1e5, 1e6), ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 50}, HUI)
H.insts[#H.insts + 1] = Gui
local function corner(p, r) inst("UICorner", {CornerRadius = r == "pill" and UDim.new(1, 0) or UDim.new(0, r or 8)}, p) end
local function stroke(p, c)
	local s = inst("UIStroke", {Color = c or C.stroke, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0.25}, p)
	if not c then themed[#themed + 1] = {s, "Color", "stroke"} end
	return s
end
-- dark glass edge: one thin, even, light outline
local function rim(p, t)
	return inst("UIStroke", {Color = WHITE, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = t or 0.8}, p)
end
-- liquid glass: clear pill, light gathering at both rounded ends, and a crisp highlight line along the inside top edge
local function liquid(p, strong)
	p.BackgroundColor3 = WHITE
	glassy(p, strong and 0.74 or 0.82)
	local s = inst("UIStroke", {Color = WHITE, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Transparency = 0}, p)
	inst("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.2, 0.72), NumberSequenceKeypoint.new(0.5, 0.86),
		NumberSequenceKeypoint.new(0.8, 0.72), NumberSequenceKeypoint.new(1, 0.3)})}, s)
	-- a soft vertical sheen: the top of the glass catches more light than the bottom
	local sheen = inst("UIGradient", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.45)})}, p)
	local shine = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.new(1, -18, 0, 1), BackgroundTransparency = 0.45, ZIndex = p.ZIndex}, p)
	inst("UIGradient", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.3), NumberSequenceKeypoint.new(0.7, 0.3), NumberSequenceKeypoint.new(1, 1)})}, shine)
	return s, shine, sheen
end
-- motion helpers
local function tween(i, t, props, style, dir) local tw = TS:Create(i, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props) tw:Play() return tw end
local function pressable(b)
	local sc = inst("UIScale", {}, b)
	b.MouseButton1Down:Connect(function() tween(sc, 0.08, {Scale = 0.96}) end)
	b.MouseButton1Up:Connect(function() tween(sc, 0.25, {Scale = 1}, Enum.EasingStyle.Back) end)
	b.MouseLeave:Connect(function() tween(sc, 0.2, {Scale = 1}) end)
end
-- thin line that fades out at both ends (the dividers in the dark glass panel)
local function divider(parent, pos, size, vertical)
	local d = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = pos, Size = size, BackgroundTransparency = 0.55}, parent)
	inst("UIGradient", {Rotation = vertical and 90 or 0, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.35), NumberSequenceKeypoint.new(1, 1)})}, d)
	return d
end
local function dragify(handle, frame)
	local drag, start, pos
	handle.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag, start, pos = true, i.Position, frame.Position end
	end)
	conn(UIS.InputChanged, function(i)
		if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - start
			frame.Position = UDim2.new(pos.X.Scale, pos.X.Offset + d.X, pos.Y.Scale, pos.Y.Offset + d.Y)
		end
	end)
	conn(UIS.InputEnded, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
end

----------------------------------------------------------------- window (dark glassmorphism)
local Win = inst("Frame", {Size = UDim2.fromOffset(620, 430), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BorderSizePixel = 0, Active = true, BackgroundColor3 = WHITE}, Gui)
glassy(Win)
corner(Win, 12) rim(Win, 0.72)
-- smoked glass: a lighter grey at the top fading to near black at the bottom
local winGrad = inst("UIGradient", {Rotation = 90}, Win)
painter(function() winGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, C.bg:Lerp(WHITE, 0.2)), ColorSequenceKeypoint.new(0.45, C.bg:Lerp(WHITE, 0.07)), ColorSequenceKeypoint.new(1, C.bg)}) end)
-- soft drop shadow so the panel floats (a sibling behind the window that follows it)
local Shadow = inst("ImageLabel", {Image = "rbxassetid://6015897843", ImageColor3 = Color3.new(0, 0, 0), ImageTransparency = 0.78, BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Slice,
	SliceCenter = Rect.new(49, 49, 450, 450), ZIndex = 0}, Gui)
do
local function syncShadow()
	Shadow.Visible = Win.Visible
	Shadow.Position = UDim2.fromOffset(Win.AbsolutePosition.X - 22, Win.AbsolutePosition.Y - 14)
	Shadow.Size = UDim2.fromOffset(Win.AbsoluteSize.X + 44, Win.AbsoluteSize.Y + 44)
end
for _, p in ipairs({"AbsolutePosition", "AbsoluteSize", "Visible"}) do conn(Win:GetPropertyChangedSignal(p), syncShadow) end
task.defer(syncShadow)
end

local Top = inst("Frame", {Size = UDim2.new(1, 0, 0, 70), BackgroundTransparency = 1}, Win)
th(inst("TextLabel", {Text = "Anime Pixel Legends Hub", FontFace = face(BOLD), TextSize = 19, BackgroundTransparency = 1,
	Position = UDim2.fromOffset(20, 30), Size = UDim2.new(0, 360, 0, 26), TextXAlignment = Enum.TextXAlignment.Left}, Top), "TextColor3", "text")
th(inst("TextLabel", {Text = UIS.KeyboardEnabled and "RightShift to hide · F6 pauses" or "", FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -20, 0, 30), Size = UDim2.new(0, 240, 0, 26), TextXAlignment = Enum.TextXAlignment.Right}, Top), "TextColor3", "muted")
-- window state: body parts (hidden while minimised), sizes, mode, scale target
local WS = {parts = {}, sizes = {normal = Vector2.new(620, 430), big = Vector2.new(780, 540)}, mode = "normal", min = false, fit = 1, anim = false}
WS.parts[1] = divider(Win, UDim2.fromOffset(20, 66), UDim2.new(1, -40, 0, 1))
-- shrink to fit small windows
local fit = inst("UIScale", {}, Win)
local function refit()
	local v = workspace.CurrentCamera.ViewportSize
	local sz = WS.sizes[WS.mode]
	WS.fit = math.clamp(math.min((v.Y - 80) / sz.Y, (v.X - 20) / sz.X), 0.45, 1)
	if not WS.anim then fit.Scale = WS.fit end
end
refit() conn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), refit)
dragify(Top, Win)
-- window buttons, like a Mac window: red hides the menu, yellow folds it down to the title bar, green makes it bigger
do
	-- short legend for the three buttons, on the same row as them
	th(inst("TextLabel", {RichText = true, FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0),
		Text = '<font color="#FF5F57">●</font> hide   <font color="#FEBC2E">●</font> fold   <font color="#28C840">●</font> bigger',
		Position = UDim2.new(1, -20, 0, 8), Size = UDim2.new(0, 240, 0, 22), TextXAlignment = Enum.TextXAlignment.Right}, Top), "TextColor3", "muted")
	local dots, marks = {}, {}
	for i, col in ipairs({Color3.fromRGB(255, 95, 87), Color3.fromRGB(254, 188, 46), Color3.fromRGB(40, 200, 64)}) do
		local d = inst("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = col, BorderSizePixel = 0, Position = UDim2.fromOffset(16 + (i - 1) * 18, 14), Size = UDim2.fromOffset(12, 12)}, Top)
		corner(d, "pill")
		marks[i] = inst("TextLabel", {Text = ({"×", "–", "+"})[i], FontFace = face(BOLD), TextSize = 11, TextColor3 = Color3.new(0, 0, 0), TextTransparency = 1,
			BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Position = UDim2.fromOffset(0, -1)}, d)
		pressable(d)
		dots[i] = d
	end
	-- the symbols show while the mouse is over the buttons
	local over = 0
	local function showMarks(on) for _, m in ipairs(marks) do tween(m, 0.15, {TextTransparency = on and 0.45 or 1}) end end
	for _, d in ipairs(dots) do
		d.MouseEnter:Connect(function() over += 1 showMarks(true) end)
		d.MouseLeave:Connect(function() over = math.max(0, over - 1) task.delay(0.05, function() if over == 0 then showMarks(false) end end) end)
	end
	local function setParts(on) for _, o in ipairs(WS.parts) do o.Visible = on end end
	-- resize around the top edge, so the title bar stays where it is
	local function resizeTo(size, keepTop)
		local old = Win.AbsoluteSize / math.max(fit.Scale, 0.01)
		local shift = keepTop and (size.Y - old.Y) / 2 * fit.Scale or 0
		tween(Win, 0.35, {Size = UDim2.fromOffset(size.X, size.Y), Position = Win.Position + UDim2.fromOffset(0, shift)})
	end
	dots[1].Activated:Connect(function() Win.Visible = false end)
	dots[2].Activated:Connect(function()
		WS.min = not WS.min
		local full = WS.sizes[WS.mode]
		if WS.min then
			setParts(false)
			resizeTo(Vector2.new(full.X, 64), true)
		else
			resizeTo(full, true)
			task.delay(0.22, function() if not WS.min then setParts(true) end end)
		end
	end)
	dots[3].Activated:Connect(function()
		WS.mode = WS.mode == "normal" and "big" or "normal"
		refit()
		if WS.min then WS.min = false task.delay(0.22, function() if not WS.min then setParts(true) end end) end
		resizeTo(WS.sizes[WS.mode], false)
		tween(fit, 0.35, {Scale = WS.fit})
	end)
end
-- open / close motion: the panel eases in from slightly smaller and lower, and eases out the same way
-- (hubs just set Win.Visible, so this watches that property)
do
local function openAnim()
	local pos = Win.Position
	WS.anim = true
	fit.Scale = WS.fit * 0.92
	Win.Position = pos + UDim2.fromOffset(0, 14)
	tween(fit, 0.32, {Scale = WS.fit}, Enum.EasingStyle.Back)
	tween(Win, 0.32, {Position = pos}).Completed:Connect(function() WS.anim = false end)
end
-- our own Visible changes are skipped (signals can arrive late, so count them instead of using a flag)
local ignoreVis = 0
local function setVis(v) if Win.Visible ~= v then ignoreVis += 1 Win.Visible = v end end
conn(Win:GetPropertyChangedSignal("Visible"), function()
	if ignoreVis > 0 then ignoreVis -= 1 return end
	if WS.anim then return end
	if Win.Visible then openAnim() return end
	WS.anim = true
	setVis(true)
	local pos = Win.Position
	tween(fit, 0.16, {Scale = WS.fit * 0.92}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	tween(Win, 0.16, {Position = pos + UDim2.fromOffset(0, 14)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Connect(function()
		setVis(false)
		Win.Position, fit.Scale = pos, WS.fit
		WS.anim = false
	end)
end)
task.defer(openAnim)end


-- floating liquid glass button to bring the menu back on phones (no RightShift there)
-- phones/tablets only: a round glass button with a menu icon; tap = show/hide, drag = move it
local Tog = th(inst("TextButton", {Text = "≡", FontFace = face(SEMI), TextSize = 28, AutoButtonColor = false,
	Position = UDim2.new(0, 14, 0.5, -26), Size = UDim2.fromOffset(52, 52), Visible = UIS.TouchEnabled and not UIS.KeyboardEnabled}, Gui), "TextColor3", "text")
corner(Tog, "pill") liquid(Tog, true) pressable(Tog)
-- it glows in the theme colour while the menu is hidden, so it's easy to spot
local togGlow = inst("UIStroke", {Color = C.clay, Thickness = 2, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, Tog)
themed[#themed + 1] = {togGlow, "Color", "clay"}
conn(Win:GetPropertyChangedSignal("Visible"), function() tween(togGlow, 0.3, {Transparency = Win.Visible and 1 or 0.3}) end)
dragify(Tog, Tog)
local togAt
Tog.InputBegan:Connect(function() togAt = Tog.AbsolutePosition end)
Tog.Activated:Connect(function() if togAt and (Tog.AbsolutePosition - togAt).Magnitude > 6 then return end Win.Visible = not Win.Visible end)
H.Tog = Tog

-- sidebar: "MENU" list straight on the glass, active item marked by an accent bar on the window edge
-- it scrolls (clipped above the account card) once a hub has more tabs than fit
local Side = inst("ScrollingFrame", {Position = UDim2.fromOffset(0, 76), Size = UDim2.new(0, 164, 1, -150), BackgroundTransparency = 1, BorderSizePixel = 0,
	ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y}, Win)
th(Side, "ScrollBarImageColor3", "stroke")
inst("UIListLayout", {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder}, Side)
inst("UIPadding", {PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6)}, Side)
th(inst("TextLabel", {Text = "MENU", FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = -1,
	TextXAlignment = Enum.TextXAlignment.Left}, Side), "TextColor3", "muted").TextTransparency = 0.1
WS.parts[#WS.parts + 1] = Side
WS.parts[#WS.parts + 1] = divider(Win, UDim2.fromOffset(170, 80), UDim2.new(0, 1, 1, -96), true)
WS.parts[#WS.parts + 1] = divider(Win, UDim2.new(0, 20, 1, -70), UDim2.fromOffset(130, 1))
-- account card at the bottom, like the profile row in the glass sidebar
do
local Acc = inst("Frame", {Position = UDim2.new(0, 16, 1, -62), Size = UDim2.fromOffset(150, 48), BackgroundTransparency = 1}, Win)
WS.parts[#WS.parts + 1] = Acc
local av = inst("ImageLabel", {BackgroundColor3 = WHITE, BackgroundTransparency = 0.92, Size = UDim2.fromOffset(38, 38), Position = UDim2.fromOffset(0, 5),
	Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(game:GetService("Players").LocalPlayer.UserId) .. "&w=48&h=48"}, Acc)
corner(av, "pill") rim(av, 0.35)
th(inst("TextLabel", {Text = game:GetService("Players").LocalPlayer.DisplayName, FontFace = face(SEMI), TextSize = 13, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
	Position = UDim2.fromOffset(48, 7), Size = UDim2.new(1, -50, 0, 18), TextXAlignment = Enum.TextXAlignment.Left}, Acc), "TextColor3", "text")
th(inst("TextLabel", {Text = "@" .. game:GetService("Players").LocalPlayer.Name, FontFace = face(), TextSize = 10, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
	Position = UDim2.fromOffset(48, 25), Size = UDim2.new(1, -50, 0, 14), TextXAlignment = Enum.TextXAlignment.Left}, Acc), "TextColor3", "muted")
end
local Pages = inst("Frame", {Position = UDim2.fromOffset(184, 80), Size = UDim2.new(1, -198, 1, -94), BackgroundTransparency = 1}, Win)
WS.parts[#WS.parts + 1] = Pages

local UI = {refresh = {}, el = {}, repaint = {}}
local tabs = {}
local function paintTabs()
	for _, o in ipairs(tabs) do
		local on = o.page.Visible
		o.btn.TextColor3 = on and C.text or C.muted
		o.btn.FontFace = face(on and SEMI or MED)
		o.bar.Visible = on
		o.chev.Visible = on
	end
end
function UI.tab(name, order)
	local btn = inst("TextButton", {Text = name, FontFace = face(MED), TextSize = 13, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34),
		AutoButtonColor = false, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = order or #tabs + 1}, Side)
	inst("UIPadding", {PaddingLeft = UDim.new(0, 8)}, btn)
	-- the accent bar sits on the window's left edge (inside the scroll area so it isn't clipped)
	local bar = inst("Frame", {BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -14, 0.5, 0), Size = UDim2.fromOffset(3, 22), Visible = false}, btn)
	accentGrad(bar, 90)
	local chev = th(inst("TextLabel", {Text = "›", FontFace = face(SEMI), TextSize = 18, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, -1),
		Size = UDim2.fromOffset(16, 20), Visible = false}, btn), "TextColor3", "text")
	local page = inst("ScrollingFrame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false}, Pages)
	th(page, "ScrollBarImageColor3", "stroke")
	inst("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, page)
	-- a little room on every side so the cards' outlines are never clipped by the scroll area
	inst("UIPadding", {PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 9), PaddingBottom = UDim.new(0, 8), PaddingTop = UDim.new(0, 3)}, page)
	local t = setmetatable({page = page, btn = btn, bar = bar, chev = chev, n = 0}, {__index = UI.el})
	local function select()
		if page.Visible then return end
		for _, o in ipairs(tabs) do o.page.Visible = false end
		page.Visible = true
		paintTabs()
		-- the new page glides up into place and the accent bar grows in
		page.Position = UDim2.fromOffset(0, 12)
		tween(page, 0.35, {Position = UDim2.new()})
		bar.Size = UDim2.fromOffset(3, 0)
		tween(bar, 0.3, {Size = UDim2.fromOffset(3, 22)}, Enum.EasingStyle.Back)
		chev.Position = UDim2.new(1, -8, 0.5, -1)
		tween(chev, 0.3, {Position = UDim2.new(1, 0, 0.5, -1)})
	end
	btn.MouseButton1Click:Connect(select)
	btn.MouseEnter:Connect(function() if not page.Visible then tween(btn, 0.15, {TextColor3 = C.text}) end end)
	btn.MouseLeave:Connect(function() if not page.Visible then tween(btn, 0.2, {TextColor3 = C.muted}) end end)
	tabs[#tabs + 1] = t
	if #tabs == 1 then select() else paintTabs() end
	return t
end

----------------------------------------------------------------- content (soft glassmorphism cards)
-- rounded translucent card with a soft tonal gradient, tinted by the ambient theme colour on the left
local function card(f)
	f.BackgroundColor3 = WHITE
	glassy(f, 0.22)
	corner(f, 14)
	rim(f, 0.9)
	local g = inst("UIGradient", {Rotation = 0}, f)
	painter(function() g.Color = ColorSequence.new(C.card:Lerp(C.clay, 0.16), C.card) end)
	-- the card brightens a touch under the mouse
	f.MouseEnter:Connect(function() tween(f, 0.18, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.14, 0, 0.95)}) end)
	f.MouseLeave:Connect(function() tween(f, 0.25, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.22, 0, 0.95)}) end)
	return f
end
local function row(t, h)
	t.n += 1
	return card(inst("Frame", {Size = UDim2.new(1, 0, 0, h or 40), BorderSizePixel = 0, LayoutOrder = t.n}, t.page))
end
local function lbl(parent, text, rightPad)
	return th(inst("TextLabel", {Text = text, FontFace = face(MED), TextSize = 13, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -(rightPad or 32), 1, 0), TextXAlignment = Enum.TextXAlignment.Left}, parent), "TextColor3", "text")
end
function UI.el:section(text)
	self.n += 1
	local l = th(inst("TextLabel", {Text = string.upper(text), FontFace = face(MED), TextSize = 11, BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 24), TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = self.n}, self.page), "TextColor3", "muted")
	inst("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingTop = UDim.new(0, 8)}, l)
end
-- grey second line under a control's name; the card grows with the text
local function desc(f, l, text, rightPad)
	if not text then return end
	l.Position, l.Size = UDim2.fromOffset(16, 7), UDim2.new(1, -rightPad, 0, 18)
	th(inst("TextLabel", {Text = text, FontFace = face(), TextSize = 11, BackgroundTransparency = 1, TextWrapped = true,
		Position = UDim2.fromOffset(16, 26), Size = UDim2.new(1, -rightPad, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top}, f), "TextColor3", "muted")
	f.AutomaticSize = Enum.AutomaticSize.Y
	inst("UIPadding", {PaddingBottom = UDim.new(0, 10)}, f)
end
-- liquid glass switch; when on it fills with the accent and glows
function UI.el:toggle(text, key, cb, d)
	local f = row(self, d and 58) desc(f, lbl(f, text, 78), d, 78)
	local sw = inst("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = UDim2.fromOffset(42, 24), BorderSizePixel = 0}, f)
	if d then sw.AnchorPoint, sw.Position = Vector2.new(1, 0), UDim2.new(1, -16, 0, 9) end
	corner(sw, "pill")
	local edge, shine, sheen = liquid(sw)
	local g = accentGrad(sw, 0)
	local glow = inst("UIStroke", {Color = C.clay, Thickness = 3, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, sw)
	themed[#themed + 1] = {glow, "Color", "clay"}
	local knob = inst("Frame", {AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(18, 18), Position = UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 2}, sw)
	corner(knob, "pill")
	local first = true
	local function paint()
		local on = S[key]
		sheen.Enabled, g.Enabled, edge.Enabled, shine.Visible = not on, on, not on, not on
		local t = first and 0 or 0.22
		tween(sw, t, {BackgroundTransparency = on and 0 or math.clamp(TH.glass / 100 + 0.82, 0, 0.95)})
		tween(glow, t + 0.1, {Transparency = on and 0.6 or 1})
		-- the knob stretches a little while it slides, like a drop of liquid
		if not first then
			tween(knob, 0.1, {Size = UDim2.fromOffset(24, 18)}).Completed:Connect(function() tween(knob, 0.18, {Size = UDim2.fromOffset(18, 18)}) end)
		end
		tween(knob, t + 0.06, {Position = on and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)})
		first = false
	end
	inst("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}, f).MouseButton1Click:Connect(function()
		S[key] = not S[key] paint() if cb then cb(S[key]) end
	end)
	paint()
	UI.refresh[#UI.refresh + 1] = function() paint() if cb then cb(S[key]) end end
	UI.repaint[#UI.repaint + 1] = paint
end
-- slim track with a glowing accent fill (like the progress ring in the soft glass widget)
function UI.el:slider(text, key, min, max, step, cb, d, store)
	store = store or S
	local dy = d and 26 or 0
	local f = row(self, 56 + dy)
	local l = lbl(f, text) l.Size = UDim2.new(1, -32, 0, 32)
	desc(f, l, d, 100)
	local val = th(inst("TextLabel", {FontFace = face(SEMI), TextSize = 13, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -16, 0, 0), Size = UDim2.fromOffset(80, 32), TextXAlignment = Enum.TextXAlignment.Right}, f), "TextColor3", "text")
	local bar = inst("Frame", {Position = UDim2.new(0, 16, 0, 38 + dy), Size = UDim2.new(1, -32, 0, 4), BackgroundColor3 = WHITE, BackgroundTransparency = 0.86, BorderSizePixel = 0}, f)
	corner(bar, "pill")
	local fill = inst("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0}, bar)
	corner(fill, "pill") accentGrad(fill, 0)
	local knob = inst("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = WHITE, BorderSizePixel = 0}, fill)
	corner(knob, "pill")
	themed[#themed + 1] = {inst("UIStroke", {Color = C.clay, Thickness = 3, Transparency = 0.55}, knob), "Color", "clay"}
	local hit = inst("TextButton", {Text = "", BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, 28 + dy), Size = UDim2.new(1, -16, 0, 22)}, f)
	local function paint() fill.Size = UDim2.fromScale(math.clamp((store[key] - min) / (max - min), 0, 1), 1) val.Text = tostring(store[key]) end
	local dragging = false
	local function set(x)
		local a = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
		local v = math.floor((min + (max - min) * a) / step + 0.5) * step
		if step < 1 then v = tonumber(string.format("%.2f", v)) end
		store[key] = v paint() if cb then cb(v) end
	end
	hit.MouseButton1Down:Connect(function(x) dragging = true set(x) end)
	conn(UIS.InputChanged, function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then set(i.Position.X) end end)
	conn(UIS.InputEnded, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
	paint()
	UI.refresh[#UI.refresh + 1] = paint
	return paint
end
-- liquid glass pill that cycles through the options
function UI.el:choice(text, key, opts, cb, d, store)
	store = store or S
	local f = row(self, d and 58)
	local name = lbl(f, text, 156)
	desc(f, name, d, 156)
	local b = th(inst("TextButton", {FontFace = face(MED), TextSize = 12, AnchorPoint = Vector2.new(1, 0.5), TextTruncate = Enum.TextTruncate.AtEnd,
		Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(132, 26), AutoButtonColor = false}, f), "TextColor3", "text")
	if d then b.AnchorPoint, b.Position = Vector2.new(1, 0), UDim2.new(1, -14, 0, 8) end
	inst("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)}, b)
	corner(b, "pill")
	local _, shine = liquid(b) pressable(b)
	shine.Size = UDim2.new(1, 2, 0, 1) -- full width again despite the side padding
	local TextS = game:GetService("TextService")
	local function fit()
		local ok, sz = pcall(TextS.GetTextSize, TextS, b.Text, 12, Enum.Font.GothamMedium, Vector2.new(2000, 26))
		local maxW = f.AbsoluteSize.X > 0 and math.floor(f.AbsoluteSize.X * 0.6) or 260
		local w = math.clamp((ok and sz.X or 110) + 28, 132, math.max(132, maxW))
		b.Size = UDim2.fromOffset(w, 26)
		name.Size = UDim2.new(1, -(w + 30), name.Size.Y.Scale, name.Size.Y.Offset)
	end
	f:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	local function paint() b.Text = tostring(store[key]) .. "  ›" fit() end
	b.MouseButton1Click:Connect(function()
		local i = table.find(opts, store[key]) or 0
		store[key] = opts[i % #opts + 1] paint() if cb then cb(store[key]) end
	end)
	paint()
	UI.refresh[#UI.refresh + 1] = paint
	return paint
end
-- full-width liquid glass pill button
function UI.el:button(text, fn, d)
	self.n += 1
	local b = th(inst("TextButton", {Text = d and (text .. "\n<font size=\"11\" transparency=\"0.4\">" .. d:gsub("<(%s)", "&lt;%1") .. "</font>") or text, RichText = true, FontFace = face(SEMI),
		TextSize = 13, Size = UDim2.new(1, 0, 0, d and 50 or 38), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, AutoButtonColor = false, LayoutOrder = self.n}, self.page), "TextColor3", "text")
	inst("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18)}, b)
	corner(b, "pill")
	local _, shine = liquid(b, true) pressable(b)
	-- the padding shifts children too: put the top shine back on the edge
	shine.Position, shine.Size = UDim2.new(0.5, 0, 0, -7), UDim2.new(1, 18, 0, 1)
	b.MouseEnter:Connect(function() tween(b, 0.18, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.62, 0, 0.95)}) end)
	b.MouseLeave:Connect(function() tween(b, 0.25, {BackgroundTransparency = math.clamp(TH.glass / 100 + 0.74, 0, 0.95)}) end)
	b.MouseButton1Click:Connect(function() task.spawn(fn) end)
	return b
end
function UI.el:input(text, placeholder, cb)
	local f = row(self) lbl(f, text)
	local box = th(th(inst("TextBox", {PlaceholderText = placeholder, Text = "", FontFace = face(MED), TextSize = 12,
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(170, 26), ClearTextOnFocus = false, TextTruncate = Enum.TextTruncate.AtEnd}, f), "TextColor3", "text"), "PlaceholderColor3", "muted")
	corner(box, "pill") liquid(box)
	box.FocusLost:Connect(function(enter) if cb then cb(box.Text, enter) end end)
	return box
end
function UI.el:label(text)
	self.n += 1
	local f = card(inst("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, LayoutOrder = self.n}, self.page))
	inst("UIPadding", {PaddingTop = UDim.new(0, 11), PaddingBottom = UDim.new(0, 11), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16)}, f)
	local l = th(inst("TextLabel", {Text = text, RichText = true, FontFace = face(), TextSize = 13, BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LineHeight = 1.2}, f), "TextColor3", "text")
	return function(s) l.Text = s end
end
function UI.el:list(h)
	local f = row(self, h)
	local sc = th(inst("ScrollingFrame", {Size = UDim2.new(1, -10, 1, -10), Position = UDim2.fromOffset(5, 5), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 2, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}, f), "ScrollBarImageColor3", "stroke")
	inst("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, sc)
	return sc
end
local function listItem(sc, text, btnText, fn, order)
	local f = inst("Frame", {Size = UDim2.new(1, -6, 0, 32), BorderSizePixel = 0, LayoutOrder = order or 0, BackgroundColor3 = WHITE, BackgroundTransparency = 0.94}, sc)
	corner(f, 12)
	th(inst("TextLabel", {Text = text, FontFace = face(), TextSize = 12, BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -100, 1, 0), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd}, f), "TextColor3", "text")
	if btnText then
		local b = th(inst("TextButton", {Text = btnText, FontFace = face(SEMI), TextSize = 12, BackgroundColor3 = WHITE, AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(80, 24), AutoButtonColor = true}, f), "TextColor3", "bg")
		corner(b, "pill") accentGrad(b, 0)
		b.MouseButton1Click:Connect(function() task.spawn(fn) end)
	end
	return f
end

----------------------------------------------------------------- notifications (soft glass cards)
local Toasts = inst("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 70), Size = UDim2.fromOffset(420, 500), BackgroundTransparency = 1}, Gui)
inst("UIListLayout", {Padding = UDim.new(0, 10), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}, Toasts)
local toastN = 0
-- one card for every notification: top centre, newest on top, colours + glass from the chosen preset
local function toastCard(title, text, col)
	toastN += 1
	local holder = inst("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = -toastN}, Toasts)
	local f = inst("Frame", {Size = UDim2.new(1, 0, 0, 0), Position = UDim2.fromOffset(0, -20), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0}, holder)
	corner(f, 18) local st = rim(f, 0.82)
	inst("UIGradient", {Rotation = 90, Color = ColorSequence.new(C.bg:Lerp(WHITE, 0.14), C.bg)}, f)
	inst("UIPadding", {PaddingTop = UDim.new(0, 13), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 44), PaddingRight = UDim.new(0, 18)}, f)
	-- the padding moves children too, so the dot sits at a negative x to land in the left margin, level with the title
	local dot = inst("Frame", {Size = UDim2.fromOffset(10, 10), Position = UDim2.fromOffset(-26, 5), BackgroundColor3 = col or C.clay, BorderSizePixel = 0}, f)
	corner(dot, "pill")
	inst("UIStroke", {Color = col or C.clay, Thickness = 3, Transparency = 0.6}, dot)
	local lbl = inst("TextLabel", {Text = "<b>" .. title .. "</b>\n" .. text, RichText = true, FontFace = face(), TextSize = 17, LineHeight = 1.1, TextColor3 = C.text, BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left}, f)
	tween(f, 0.4, {Position = UDim2.new(), BackgroundTransparency = math.clamp(TH.glass / 100, 0, 0.6)}, Enum.EasingStyle.Back)
	local closed = false
	local function close()
		if closed then return end closed = true
		tween(f, 0.3, {Position = UDim2.fromOffset(0, -20), BackgroundTransparency = 1}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		for _, x in ipairs(f:GetDescendants()) do
			if x:IsA("TextLabel") then tween(x, 0.25, {TextTransparency = 1}) elseif x:IsA("UIStroke") then tween(x, 0.25, {Transparency = 1}) elseif x:IsA("Frame") then tween(x, 0.25, {BackgroundTransparency = 1}) end
		end
		task.delay(0.35, function() if holder.Parent then holder:Destroy() end end)
	end
	return lbl, close, st
end
local function notify(title, text, col)
	if not S.Notify then return end
	local _, close = toastCard(title, text, col)
	task.delay(5, close)
end

----------------------------------------------------------------- trackers / panels the hub adds itself
-- anything a hub puts in the GUI (stat panels, timers, warnings) gets the same glass, outline, corners and font
do
local libOwn = {[Win] = true, [Shadow] = true, [Tog] = true, [Toasts] = true}
local MONT = "rbxasset://fonts/families/Montserrat.json"
local function glassify(o)
	if libOwn[o] or not o:IsA("GuiObject") or o:GetAttribute("NoGlass") or o:GetAttribute("Glassed") then return end
	o:SetAttribute("Glassed", true)
	local function refont(d)
		if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then pcall(function() d.FontFace = Font.new(MONT, d.FontFace.Weight, d.FontFace.Style) end) end
	end
	refont(o)
	for _, d in ipairs(o:GetDescendants()) do refont(d) end
	o.DescendantAdded:Connect(function(d) task.defer(refont, d) end)
	if o.BackgroundTransparency >= 0.95 then return end
	o.BackgroundColor3 = WHITE
	glassy(o, 0.04)
	if o:IsA("Frame") then
		-- smoked glass, lighter at the top
		local g = inst("UIGradient", {Rotation = 90}, o)
		painter(function() g.Color = ColorSequence.new(C.bg:Lerp(WHITE, 0.16), C.bg) end)
	else
		-- text panels: a gradient would also tint the text, so these get the flat glass tone
		painter(function() o.BackgroundColor3 = C.bg:Lerp(WHITE, 0.1) end)
	end
	local c = o:FindFirstChildOfClass("UICorner")
	if c then c.CornerRadius = UDim.new(0, 14) else corner(o, 14) end
	for _, s in ipairs(o:GetChildren()) do if s:IsA("UIStroke") then s:Destroy() end end
	rim(o, 0.8)
end
conn(Gui.ChildAdded, function(c) task.defer(glassify, c) end)
task.defer(function() for _, c in ipairs(Gui:GetChildren()) do glassify(c) end end)
end

----------------------------------------------------------------- theme tab (always the last tab)
local function applyTheme()
	loadTheme()
	for _, t in ipairs(themed) do pcall(function() t[1][t[2]] = C[t[3]] end) end
	for _, g in ipairs(grads) do g.Color = ColorSequence.new(C.clay, C.accent2) end
	for _, gp in ipairs(glassParts) do gp[1].BackgroundTransparency = math.clamp(TH.glass / 100 + gp[2], 0, 0.95) end
	for _, f in ipairs(painters) do pcall(f) end
	paintTabs()
	for _, f in ipairs(UI.repaint) do pcall(f) end
	pcall(function() writefile(THEME_FILE, Http:JSONEncode(TH)) end)
end
H.applyTheme = applyTheme
task.defer(function()
	local T = UI.tab("Theme", 999)
	T:section("Preset")
	local names = {} for _, p in ipairs(PRESETS) do names[#names + 1] = p.name end
	local repaintPickers = {}
	T:choice("Theme", "preset", names, function()
		TH.primary, TH.secondary = nil, nil -- a new preset brings its own accents
		applyTheme()
		for _, f in ipairs(repaintPickers) do f() end
	end, "Shared by all my hubs: pick it once and every hub uses it.", TH)
	T:slider("Glass (transparency %)", "glass", 20, 45, 1, function() applyTheme() end, nil, TH)
	-- colour pickers: hue / saturation / brightness sliders plus a hex box
	local function picker(label, key)
		T:section(label)
		local hsv = {}
		local function cur() return key == "primary" and C.clay or C.accent2 end
		local function readHSV() local h, s, v = cur():ToHSV() hsv.h, hsv.s, hsv.v = math.floor(h * 360 + 0.5), math.floor(s * 100 + 0.5), math.floor(v * 100 + 0.5) end
		readHSV()
		local f = row(T, 40)
		lbl(f, "Colour")
		local sw = inst("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(48, 24), BorderSizePixel = 0, BackgroundColor3 = cur()}, f)
		corner(sw, "pill") rim(sw, 0.55)
		local box = th(inst("TextBox", {Text = "", FontFace = face(MED), TextSize = 12, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -70, 0.5, 0),
			Size = UDim2.fromOffset(88, 24), ClearTextOnFocus = false}, f), "TextColor3", "text")
		corner(box, "pill") liquid(box)
		local paints = {}
		local function push(c)
			TH[key] = c:ToHex()
			applyTheme()
			sw.BackgroundColor3 = c
			box.Text = "#" .. c:ToHex():upper()
		end
		local function fromHSV() push(Color3.fromHSV(hsv.h / 360, hsv.s / 100, hsv.v / 100)) end
		paints[#paints + 1] = T:slider("Hue", "h", 0, 360, 1, fromHSV, nil, hsv)
		paints[#paints + 1] = T:slider("Saturation", "s", 0, 100, 1, fromHSV, nil, hsv)
		paints[#paints + 1] = T:slider("Brightness", "v", 0, 100, 1, fromHSV, nil, hsv)
		box.FocusLost:Connect(function() local c = hex((box.Text:gsub("#", ""))) if c then push(c) readHSV() for _, p in ipairs(paints) do p() end end end)
		local function repaint() readHSV() for _, p in ipairs(paints) do p() end sw.BackgroundColor3 = cur() box.Text = "#" .. cur():ToHex():upper() end
		repaint()
		repaintPickers[#repaintPickers + 1] = repaint
	end
	picker("Primary colour", "primary")
	picker("Secondary colour", "secondary")
	T:button("Reset to preset colours", function() TH.primary, TH.secondary = nil, nil applyTheme() for _, f in ipairs(repaintPickers) do f() end end)
	paintTabs()
end)
-- end of UI library
local function HubBody() -- own 200-local budget, apart from the menu library
----------------------------------------------------------------- game access
local R = RS:WaitForChild("Remotes", 30)
local function call(name, ...) -- the game's own request, same arguments its menus send
	if name:find("Admin") then return nil end -- never touch the admin remotes
	local r = R and R:FindFirstChild(name)
	if not (r and r:IsA("RemoteFunction")) then return nil end
	local ok, res = pcall(r.InvokeServer, r, ...)
	if ok and type(res) == "table" then return res end
	return nil
end
local function fire(name, ...) local r = R and R:FindFirstChild(name) if r and r:IsA("RemoteEvent") then pcall(r.FireServer, r, ...) end end
local function ok(res) return type(res) == "table" and res.ok ~= false end
local function mod(folder, n) local f = RS:FindFirstChild(folder) local m = f and f:FindFirstChild(n) return m and m:IsA("ModuleScript") and side(require, m) or nil end
local function M(t, fn, ...) local f = type(t) == "table" and t[fn] if type(f) ~= "function" then return nil end return side(f, ...) end
local GM = {}
for _, n in ipairs({"Story", "Defs", "Raid", "BossRush", "ElemRush", "WorldBoss", "Tavern", "Ramen", "Pets", "Meta", "Guild", "TokenShop", "SkillTree", "Balance", "Crests", "Equip", "Arena"}) do GM[n] = mod("Shared", n) end
GM.BannerUI = mod("Client", "BannerUI")
local function now() return math.floor(workspace:GetServerTimeNow()) end

-- the whole save arrives in one "Data" event; the game's own copy is read once at load
local D = {}
do
	local UIm = mod("Client", "UI")
	if UIm and getupvalues then
		pcall(function() for _, x in pairs(getupvalues(UIm.OnData)) do if type(x) == "table" and type(rawget(x, "gems")) == "number" and type(rawget(x, "owned")) == "table" then D = x end end end)
	end
	local ev = R:FindFirstChild("Data")
	if ev then conn(ev.OnClientEvent, function(p) if type(p) == "table" then D = p end end) end
end
local function owned() local t = {} for k in pairs(D.owned or {}) do t[#t + 1] = k end return t end
local function char(k) return GM.Defs and GM.Defs.Chars and GM.Defs.Chars[k] end
local function rarity(k) local c = char(k) return c and c.rarity or 0 end
local function power() return LP:GetAttribute("Power") or 0 end
local function nameOf(k) local c = char(k) return c and c.name or tostring(k) end

----------------------------------------------------------------- session log (every spend is counted)
local SES = {gems0 = nil, spent = 0, summons = 0, revives = 0, losses = 0, restUntil = 0, log = {}}
local function note(t) table.insert(SES.log, 1, os.date("%H:%M ") .. t) if #SES.log > 8 then table.remove(SES.log) end end
local function canSpend(cost) -- gem reserve + the shared cap for every auto-spender
	if (D.gems or 0) - cost < S.GemReserve then return false end
	if S.GemCap > 0 and SES.spent + cost > S.GemCap then return false end
	return true
end

----------------------------------------------------------------- battle state
local B = {mode = "infinite", st = nil, since = os.clock(), rushBosses = 0, busy = false, last = {}}
local MODE_KEYS = {"story", "raid", "gboss", "erush", "duel", "rush", "dg", "arena", "wb", "sb", "secret"}
local function modeOf(p)
	if type(p) ~= "table" then return "infinite" end
	for _, k in ipairs(MODE_KEYS) do if p[k] then return k end end
	return "infinite"
end
local LEAVE = {rushend = "BossRush", raidend = "Raid", erushend = "Elem", arenaend = "Arena", dgend = "Dungeon"}
local handlers = {}
do
	local ev = R:FindFirstChild("Battle")
	if ev then conn(ev.OnClientEvent, function(k, p)
		if k == "state" then
			local m = modeOf(p)
			if m ~= B.mode then B.since = os.clock() if m == "rush" then B.rushBosses = 0 end end
			B.mode, B.st = m, p
		elseif LEAVE[k] then
			local r = LEAVE[k] == "BossRush" and "Rush" or LEAVE[k]
			task.delay(2.5, function() call(r, "leave") end) -- skip the result screen
		end
		local h = handlers[k]
		if h then task.spawn(pcall, h, p) end
	end) end
end
local function idle() return B.mode == "infinite" and not B.busy end

----------------------------------------------------------------- game settings the hub can switch (same as the game's settings menu)
local function opt(key, val) fire("Setting", "opt", {key, val}) if type(D.opts) == "table" then D.opts[key] = val end end
local function speedOptions()
	local mx = tonumber(M(GM.Defs, "MaxSpeed", D)) or 1
	local t = {"Fastest unlocked"} for i = 1, math.max(1, math.floor(mx)) do t[#t + 1] = i .. "x" end
	return t
end
local function applySpeed()
	local mx = tonumber(M(GM.Defs, "MaxSpeed", D)) or 1
	local want = S.SpeedPick == "Fastest unlocked" and mx or (tonumber(S.SpeedPick:match("%d+")) or 1)
	want = math.clamp(want, 1, mx) -- never above what the account has unlocked
	if D.speed ~= want then fire("Setting", "speed", want) end
end

----------------------------------------------------------------- mode queue
local Q = {} -- name -> {ready = fn, start = fn}
local qNext = {} -- name -> earliest retry time after a refusal
local function refuse(n, secs) qNext[n] = os.clock() + (secs or 60) end
local function storyDiffOptions() local t = {"Auto"} for _, d in ipairs(GM.Story and GM.Story.Diffs or {}) do t[#t + 1] = d.name end return t end
local function diffIndex(name, list) for i, d in ipairs(list or {}) do if d.name == name then return i end end return 1 end

Q.Story = {
	on = function() return S.Story ~= "Off" end,
	ready = function()
		if os.clock() < SES.restUntil then return false end
		return true
	end,
	start = function()
		local St = GM.Story
		if not St then return false end
		local di, stage
		if S.Story == "Progress" then
			if S.StoryDiff == "Auto" then di, stage = M(St, "Continue", D)
			else di = diffIndex(S.StoryDiff, St.Diffs) stage = M(St, "Next", M(St, "Prog", D, di)) end
		else
			di = S.StoryDiff == "Auto" and 1 or diffIndex(S.StoryDiff, St.Diffs)
			stage = S.StoryStage
		end
		di, stage = tonumber(di) or 1, tonumber(stage) or 1
		local rec = tonumber(M(St, "RecPower", stage, di)) or 0
		if rec > 0 and power() < rec * S.PowerGate / 100 then refuse("Story", 120) B.last.Story = "power gate: need " .. math.floor(rec * S.PowerGate / 100) return false end
		local auto = S.Story == "Repeat" and "repeat" or true
		if D.storyAuto ~= auto then fire("Setting", "storyAuto", auto) D.storyAuto = auto end
		local id = St.Diffs and St.Diffs[di] and St.Diffs[di].id or di
		local res = call("Story", "start", stage, id)
		B.last.Story = (ok(res) and "started " or "refused ") .. "stage " .. stage .. ((res and res.msg) and (" · " .. tostring(res.msg)) or "")
		return ok(res)
	end,
}
Q.Raid = {
	on = function() return S.Raid end,
	ready = function() return true end,
	start = function()
		local Rd = GM.Raid
		if not Rd then return false end
		local boss = S.RaidBoss
		if boss == "First unlocked" or not (Rd.Bosses and Rd.Bosses[boss]) then boss = Rd.List and Rd.List[1] or Rd.BossKey end
		local di = diffIndex(S.RaidDiff, Rd.Diffs)
		local rec = Rd.Diffs and Rd.Diffs[di] and Rd.Diffs[di].rec or 0
		if rec > 0 and power() < rec * S.PowerGate / 100 then refuse("Raid", 300) B.last.Raid = "power gate" return false end
		local res = call("Raid", "create", di, boss)
		if ok(res) then task.wait(0.5) res = call("Raid", "start") end
		B.last.Raid = ok(res) and "started" or ("refused · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.BossRush = {
	on = function() return S.Rush end,
	ready = function() return (tonumber(M(GM.BossRush, "RestLeft", D.rushClearAt, now())) or 0) <= 0 end,
	start = function()
		local list = GM.BossRush and GM.BossRush.Rushes or {}
		local id = list[1] and list[1].id
		for _, r in ipairs(list) do if r.name == S.RushPick or r.id == S.RushPick then id = r.id end end
		if not id then return false end
		local res = call("Rush", "start", id)
		B.last.BossRush = ok(res) and "started" or ("refused · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.ElemRush = {
	on = function() return S.Elem end,
	ready = function() return true end,
	start = function()
		local E = GM.ElemRush
		if not E then return false end
		local key
		for k, b in pairs(E.Bosses or {}) do
			local bk = type(b) == "table" and (b.key or b.id) or k
			if S.ElemBoss == "Any" or S.ElemBoss == (type(b) == "table" and b.name) or S.ElemBoss == bk then key = key or bk end
		end
		if not key then return false end
		local res = call("Elem", "start", key)
		B.last.ElemRush = ok(res) and "started" or ("refused · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.WorldBoss = {
	on = function() return S.WB end,
	ready = function() return M(GM.WorldBoss, "Up", now()) == true end,
	start = function()
		local res = call("WorldBoss", "fight")
		B.last.WorldBoss = ok(res) and "joined" or ("refused · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.GuildBoss = {
	on = function() return S.GBoss end,
	ready = function() return type(D.guild) == "string" and D.guild ~= "" end,
	start = function()
		local res = call("Guild", "bossstart")
		B.last.GuildBoss = ok(res) and "started" or ("refused · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
Q.Arena = {
	on = function() return S.Arena end,
	ready = function() return true end,
	start = function()
		local res = call("Arena", "find")
		if not (ok(res) and type(res.list) == "table") then B.last.Arena = "no fights left" return false end
		if (tonumber(res.left) or 1) <= 0 then B.last.Arena = "no fights left" return false end
		local best, bp
		for _, o in ipairs(res.list) do
			local p = tonumber(o.power) or math.huge
			if p <= power() * S.ArenaMax / 100 and (not bp or p < bp) then best, bp = o, p end
		end
		if not best then B.last.Arena = "every opponent is too strong" return false end
		local r2 = call("Arena", "fight", best.userId)
		B.last.Arena = ok(r2) and ("fighting " .. tostring(best.name or best.userId)) or ("refused · " .. tostring(r2 and r2.msg or "?"))
		return ok(r2)
	end,
}
Q.Dungeon = {
	on = function() return S.Dungeon end,
	ready = function() return true end,
	start = function()
		local res = call("Dungeon", "solo", S.DungeonDiff)
		if ok(res) then task.wait(0.5) res = call("Dungeon", "begin", nil) end
		B.last.Dungeon = ok(res) and "started" or ("refused · " .. tostring(res and res.msg or "?"))
		return ok(res)
	end,
}
local function order() local t = {} for n in (S.Order .. ","):gmatch("%s*([^,]-)%s*,") do if Q[n] then t[#t + 1] = n end end return t end
loop(3, function()
	if not S.Queue or not idle() or not D.owned then return end
	if os.clock() - B.since < 4 then return end -- let the result screen settle first
	for _, n in ipairs(order()) do
		local q = Q[n]
		if q.on() and os.clock() >= (qNext[n] or 0) and q.ready() then
			B.busy = true
			local started = false
			pcall(function() started = q.start() end)
			B.busy = false
			if started then note(n .. " started") B.since = os.clock() refuse(n, 20) return end
			refuse(n, n == "WorldBoss" and 30 or 180) -- refused: try the next mode, come back later
		end
	end
end)

-- results and choices inside modes
handlers.rushwin = function() -- a boss down: keep going or bank the pile
	B.rushBosses = B.rushBosses + 1
	task.wait(1.2)
	if not S.Rush then return end
	if S.RushBank > 0 and B.rushBosses >= S.RushBank then call("Rush", "quit") note("Boss rush banked after " .. B.rushBosses)
	else call("Rush", "continue") end
end
handlers.storyend = function(p)
	local won = type(p) == "table" and (p.win or p.won or p.ok or p.cleared)
	if won then SES.losses = 0 return end
	SES.losses = SES.losses + 1
	if S.RestAfter > 0 and SES.losses >= S.RestAfter then
		SES.restUntil = os.clock() + S.RestMins * 60 SES.losses = 0
		note("Resting " .. S.RestMins .. " min after " .. S.RestAfter .. " losses")
		return
	end
	if S.Retry and S.Story ~= "Off" then task.wait(2) call("Story", "retry") end
end
handlers.defeat = handlers.storyend
handlers.dgchoice = function(p) -- floor reward: take the highest tier
	if not S.Dungeon or type(p) ~= "table" or type(p.options) ~= "table" then return end
	local bi, bt = 1, -1
	for i, o in ipairs(p.options) do local t = tonumber(o.tier) or 0 if t > bt then bi, bt = i, t end end
	task.wait(0.8) call("Dungeon", "pick", bi)
end
handlers.gbossend = function() if S.GBoss then task.wait(2) call("Guild", "bossclaim") end end
handlers.rvoffer = function() -- revive tokens: reserve + per-session limit
	if not S.Revive then return end
	if (D.reviveTokens or 0) <= S.ReviveKeep or SES.revives >= S.ReviveMax then return end
	task.wait(0.6)
	if ok(call("Revive", "token")) then SES.revives = SES.revives + 1 note("Used a revive token") end
end
handlers.gearready = function(p) if S.GearAb and type(p) == "table" and p.on then fire("GearAbility", p.id, p.item) end end
handlers.secret = function() -- a secret boss shows up
	if not S.SecretFight then return end
	if S.SecretPower then
		local rec = GM.Raid and GM.Raid.Secret and tonumber(GM.Raid.Secret.rec) or 0
		if rec > 0 and power() < rec then note("Secret boss skipped: power too low") return end
	end
	task.wait(1) if ok(call("Secret", "fight")) then note("Fighting the secret boss") end
end

----------------------------------------------------------------- summoning (gems only: paid summons are never touched)
local function bannerOptions()
	local t = {"Standard"}
	local t0 = now()
	for _, b in ipairs(GM.Defs and GM.Defs.Banners or {}) do if M(GM.Defs, "BannerLive", b, t0) then t[#t + 1] = b.name end end
	return t
end
local function tierOptions() local t = {"Normal"} for _, v in ipairs(GM.Defs and GM.Defs.SummonTiers or {}) do if v.cost then t[#t + 1] = v.name end end return t end
local function wantList() local t = {} for w in (S.Want .. ","):gmatch("%s*([^,]-)%s*,") do if w ~= "" then t[#t + 1] = w:lower() end end return t end
local function wantDone()
	local w = wantList()
	if #w == 0 then return false end
	for _, n in ipairs(w) do
		local have = false
		for k in pairs(D.owned or {}) do if k:lower() == n or nameOf(k):lower() == n then have = true end end
		if not have then return false end
	end
	return true
end
local function rollArgs()
	local bannerId, tier
	for _, b in ipairs(GM.Defs and GM.Defs.Banners or {}) do if b.name == S.Banner then bannerId = b.id end end
	for _, v in ipairs(GM.Defs and GM.Defs.SummonTiers or {}) do if v.name == S.Tier then tier = v end end
	local featured = not bannerId and M(GM.BannerUI, "FeaturedNow") or nil
	return bannerId, featured, tier
end
loop(2.5, function()
	if not D.owned then return end
	if S.FreeSummon and (tonumber(M(GM.Defs, "FreeLeft", D, now())) or 1) <= 0 then
		local bannerId, featured = rollArgs()
		if ok(call("Roll", 10, bannerId, "free", featured, nil)) then note("Free summon used") end
	end
	if not S.Summon then return end
	if S.SummonMax > 0 and SES.summons >= S.SummonMax then return end
	if wantDone() then return end
	local bannerId, featured, tier = rollArgs()
	local n = S.Batch
	local cost = tonumber(M(GM.Defs, "SummonCost", D, n, nil, tier)) or math.huge
	if not canSpend(cost) then return end
	local before = {} for k in pairs(D.owned or {}) do before[k] = true end
	local res = call("Roll", n, bannerId, nil, featured, tier and tier.id or nil)
	if not ok(res) then return end
	SES.spent, SES.summons = SES.spent + cost, SES.summons + n
	task.wait(1)
	for k in pairs(D.owned or {}) do
		if not before[k] then
			note("New: " .. nameOf(k))
			if S.StopMythic and rarity(k) >= 4 then S.Summon = false save() note("Stopped: new mythic " .. nameOf(k)) end
		end
	end
end)

----------------------------------------------------------------- heroes
local function heroPower(k)
	local lv = tonumber(D.lv and D.lv[k]) or 1
	local evo = D.evo and D.evo[k] == true
	local atk, hp = M(GM.Defs, "Stats", k, lv, evo)
	return (tonumber(atk) or 0) * 8 + (tonumber(hp) or 0) * 0.4
end
local function roleOf(k) return tostring(M(GM.Defs, "Role", k) or "balanced") end
local function bestTeam()
	local list = {}
	local cap = 0
	for _, k in ipairs(owned()) do
		local lv = tonumber(D.lv and D.lv[k]) or 1
		cap = math.max(cap, lv)
		list[#list + 1] = {k = k, p = heroPower(k), role = roleOf(k), lv = lv}
	end
	-- new pulls only join once they're levelled enough (0 = straight away)
	if S.SwapLevel > 0 then
		local keep = {}
		for _, e in ipairs(list) do if e.lv >= cap * S.SwapLevel / 100 or table.find(D.team or {}, e.k) then keep[#keep + 1] = e end end
		list = keep
	end
	table.sort(list, function(a, b) return a.p > b.p end)
	local team = {}
	local function take(pred, n) for _, e in ipairs(list) do if #team < 4 and n > 0 and not table.find(team, e.k) and pred(e) then team[#team + 1] = e.k n -= 1 end end end
	if S.TeamMode:find("Meta") then
		take(function(e) return e.role == "tank" or e.role == "balanced" end, 2)
		take(function(e) return e.role == "healer" or e.role == "support" end, 1)
		take(function(e) return e.role == "dps" end, 1)
	end
	take(function() return true end, 4)
	return team
end
local function sameTeam(a, b) if #a ~= #b then return false end for _, k in ipairs(a) do if not table.find(b, k) then return false end end return true end
loop(20, function()
	if not (S.BestTeam and D.owned) or not idle() then return end
	local t = bestTeam()
	if #t > 0 and not sameTeam(t, D.team or {}) then
		fire("SetTeam", t)
		note("Team: " .. table.concat((function() local n = {} for _, k in ipairs(t) do n[#n + 1] = nameOf(k) end return n end)(), ", "))
	end
end)
local function levelTargets()
	if S.LevelWho == "Team" then return table.clone(D.team or {}) end
	return owned()
end
loop(4, function()
	if not D.owned then return end
	-- awaken / medals / dupes
	for _, k in ipairs(levelTargets()) do
		if S.Awaken and M(GM.Defs, "CanAwaken", D, k) == true then
			local req = M(GM.Defs, "AwakenReq", k)
			local gems = type(req) == "table" and tonumber(req.gems) or 0
			if canSpend(gems) and ok(call("Evolve", k)) then SES.spent += gems note("Awakened " .. nameOf(k)) task.wait(1) end
		end
		if S.Medals and not (D.evo and D.evo[k]) then
			local req = M(GM.Defs, "AwakenReq", k)
			if type(req) == "table" and req.medal and (D.medals and D.medals[k] or 0) < req.medal then
				local cost = tonumber(M(GM.Defs, "MedalCraftCost", k)) or math.huge
				if (D.ore or 0) - cost >= S.OreKeep and ok(call("Evolve", k, "craftmedal")) then note("Crafted a medal for " .. nameOf(k)) task.wait(0.6) end
			end
		end
	end
	if S.Dupes then for k, n in pairs(D.dupes or {}) do if (tonumber(n) or 0) > 0 and ok(call("Level", "dupe", k)) then note("Applied a duplicate to " .. nameOf(k)) task.wait(0.6) end end end
	-- xp scrolls
	if not S.AutoLevel then return end
	local list = levelTargets()
	table.sort(list, function(a, b)
		local la, lb = tonumber(D.lv and D.lv[a]) or 1, tonumber(D.lv and D.lv[b]) or 1
		if S.LevelOrder == "Lowest first" then return la < lb end
		return la > lb
	end)
	for _, k in ipairs(list) do
		local lv, cap = M(GM.Defs, "LevelOf", D, k)
		lv, cap = tonumber(lv) or 1, tonumber(cap) or 60
		local goal = S.TargetLevel > 0 and math.min(S.TargetLevel, cap) or cap
		if lv < goal then
			for _, sid in ipairs({"s", "m", "l"}) do
				local have = tonumber(D.scrolls and D.scrolls[sid]) or 0
				if have > S.ScrollKeep then
					if ok(call("Level", "scroll", k, sid, 1)) then return end -- one scroll per tick: levels re-read before the next
				end
			end
		end
	end
end)
loop(15, function() -- bond focus + skill points
	if not D.owned then return end
	if S.Bond then
		local low, lk
		for _, k in ipairs(D.team or {}) do local b = tonumber(D.bond and D.bond[k]) or 0 if not low or b < low then low, lk = b, k end end
		if lk and D.bondFocus ~= lk then call("Bond", "focus", lk) D.bondFocus = lk end
	end
	if S.Skill and GM.SkillTree then
		for _, k in ipairs(D.team or {}) do
			if (tonumber(M(GM.SkillTree, "Free", D, k)) or 0) > 0 then
				local tree = M(GM.SkillTree, "TreeOf", k)
				if type(tree) == "table" then
					local mine = type(D.skill) == "table" and D.skill[k] or {}
					local order = {}
					for b = 1, #tree do order[#order + 1] = b end
					if S.SkillPath == "Balanced" then table.sort(order, function(a, b2) return (tonumber(mine[a]) or 0) < (tonumber(mine[b2]) or 0) end) end
					for _, b in ipairs(order) do
						local cur = tonumber(type(mine) == "table" and mine[b]) or 0
						local nodes = tree[b] and tree[b].nodes or {}
						if cur < #nodes and ok(call("Skill", "spend", k, b, {b = b, i = math.min(cur + 1, #nodes)})) then note("Skill point: " .. nameOf(k)) break end
					end
				end
			end
		end
	end
end)

----------------------------------------------------------------- gear + crests
local function gearList()
	local t = {}
	for id, g in pairs(D.gear or {}) do if type(g) == "table" then t[#t + 1] = {id = id, g = g, r = tonumber(g.r) or 1, l = tonumber(g.l) or 0, worn = M(GM.Meta, "Wearer", D, id)} end end
	return t
end
loop(8, function()
	if not D.owned then return end
	if S.EquipGear and idle() then -- best two pieces on the four fielded heroes only
		local free = {}
		for _, e in ipairs(gearList()) do if not e.worn or table.find(D.team or {}, e.worn) then free[#free + 1] = e end end
		table.sort(free, function(a, b) if a.r ~= b.r then return a.r > b.r end return a.l > b.l end)
		local used = {}
		for _, k in ipairs(D.team or {}) do
			local cur = D.equip and D.equip[k] or {}
			for slot = 1, (GM.Meta and GM.Meta.GearSlots or 2) do
				local pick
				for _, e in ipairs(free) do if not used[e.id] and (not e.worn or e.worn == k) then pick = e break end end
				if pick then
					used[pick.id] = true
					if cur[slot] ~= pick.id then call("Gear", "equip", k, slot, pick.id) task.wait(0.4) end
				end
			end
		end
	end
	if S.UpgradeGear then
		for _, e in ipairs(gearList()) do
			if e.worn and e.r >= S.UpgradeMin and e.l < (GM.Meta and GM.Meta.GearMaxLevel or 5) then
				local cost = tonumber(M(GM.Meta, "UpgradeCost", e.g)) or math.huge
				if (D.ore or 0) - cost >= S.OreKeep and ok(call("Gear", "upgrade", e.id)) then note("Upgraded gear") return end
			end
		end
	end
	if S.Reforge then
		for _, e in ipairs(gearList()) do
			if e.worn and (tonumber(e.g.q or e.g.grade or 0) or 0) < S.ReforgeTier then
				if ok(call("Gear", "autoreforge", {e.id, S.ReforgeTier})) then note("Reforging gear") return end
			end
		end
	end
	if S.Salvage then -- spare gear only: never worn, never above the rarity you set
		local ids = {}
		for _, e in ipairs(gearList()) do if not e.worn and e.r <= S.SalvageMax and e.l == 0 and not e.g.k then ids[#ids + 1] = e.id end end
		if #ids > 0 and ok(call("Gear", "salvagemany", ids)) then note("Salvaged " .. #ids .. " gear") end
	end
	if S.Crests and (D.crestTokens or 0) > S.CrestKeep then
		for _, k in ipairs(D.team or {}) do
			local c = type(D.crests) == "table" and D.crests[k]
			local r = type(c) == "table" and tonumber(c.r) or 0
			if r < S.CrestRarity then if ok(call("Crest", "auto", {k, S.CrestRarity})) then note("Rolling crests: " .. nameOf(k)) return end end
		end
	end
end)

----------------------------------------------------------------- pets
loop(6, function()
	if not D.owned then return end
	if S.Hatch and (D.petEggs or 0) > S.EggKeep then
		local n = math.min(S.HatchBatch, (D.petEggs or 0) - S.EggKeep)
		if n > 0 and ok(call("Pet", "hatch", n)) then note("Hatched " .. n .. " egg" .. (n > 1 and "s" or "")) task.wait(1) end
	end
	if S.Beast and (D.beastEggs or 0) > 0 then if ok(call("Pet", "beast", 1)) then note("Hatched a beast egg") task.wait(1) end end
	local bag = type(D.petBag) == "table" and D.petBag or {}
	if S.EquipPet and #bag > 0 then
		local list = {}
		for i, p in ipairs(bag) do list[#list + 1] = {id = p.id or i, key = p.k or p.key} end
		local best = M(GM.Pets, "Best", list)
		if best and D.petId ~= best then call("Pet", "equip", best) note("Equipped the best pet") end
	end
	if S.Fuse then -- feed spare copies of a species into its best copy (shiny copies kept)
		for i in ipairs(bag) do
			local fod = M(GM.Pets, "Fodder", D, i)
			if type(fod) == "table" then
				for _, j in ipairs(fod) do
					local p = bag[j]
					if p and not (S.KeepShiny and p.sh) and (p.id or j) ~= D.petId and ok(call("Pet", "fuse", i, j)) then note("Fused a pet") return end
				end
			end
		end
	end
	if S.SellPets then -- keep N copies per species, never the equipped or shiny ones
		local seen, sell = {}, {}
		local sorted = {}
		for i, p in ipairs(bag) do sorted[#sorted + 1] = {i = i, p = p} end
		table.sort(sorted, function(a, b) return (tonumber(a.p.st) or 0) > (tonumber(b.p.st) or 0) end)
		for _, e in ipairs(sorted) do
			local k = e.p.k or e.p.key
			seen[k] = (seen[k] or 0) + 1
			if seen[k] > S.KeepPets and not (S.KeepShiny and e.p.sh) and (e.p.id or e.i) ~= D.petId then sell[#sell + 1] = e.i end
		end
		if #sell > 0 and ok(call("Pet", "sellmany", sell)) then note("Sold " .. #sell .. " spare pets") end
	end
end)

----------------------------------------------------------------- ramen
local function mealOptions() local t = {} for _, m in ipairs(GM.Ramen and GM.Ramen.Meals or {}) do t[#t + 1] = m.name end if #t == 0 then t[1] = "(none yet)" end return t end
local function mealId() for _, m in ipairs(GM.Ramen and GM.Ramen.Meals or {}) do if m.name == S.Meal then return m.id end end end
loop(10, function()
	if not D.owned then return end
	local id = mealId()
	if not id then return end
	local have = tonumber(M(GM.Ramen, "Food", D, id)) or 0
	if S.Cook and have < S.MealKeep then
		local n = math.min(tonumber(M(GM.Ramen, "MaxCook", D, id)) or 0, S.MealKeep - have)
		if n > 0 and ok(call("Ramen", "cook", id, n)) then note("Cooked " .. n .. "× " .. S.Meal) end
	end
	if S.Eat and have > 0 and not M(GM.Ramen, "Meal", D, now()) then
		if ok(call("Ramen", "eat", id, false)) then note("Ate " .. S.Meal) end
	end
end)

----------------------------------------------------------------- guild + tavern
local function inGuild() return type(D.guild) == "string" and D.guild ~= "" end
local function csv(s) local t = {} for w in (s .. ","):gmatch("%s*([^,]-)%s*,") do if w ~= "" then t[w] = true end end return t end
local guildDay = -1
loop(30, function()
	if not D.owned then return end
	if S.JoinGuild and not inGuild() then
		if S.GuildId ~= "" then call("Guild", "join", S.GuildId)
		else
			local res = call("Guild", "browse")
			for _, g in ipairs(type(res) == "table" and (res.list or res.guilds) or {}) do
				if g.id and (g.open ~= false) and ok(call("Guild", "join", g.id)) then note("Joined a guild") break end
			end
		end
	end
	if not inGuild() then return end
	local today = now() // 86400
	if S.GuildDaily and guildDay ~= today then
		guildDay = today
		call("Guild", "checkin")
		if S.Donate > 0 and canSpend(S.Donate) and ok(call("Guild", "donate", S.Donate)) then SES.spent += S.Donate note("Donated " .. S.Donate .. " gems") end
	end
	if S.GuildClaims then
		call("Guild", "claim")
		for _, q in ipairs(GM.Guild and GM.Guild.Quests or {}) do call("Guild", "quest", q.id) end
		for _, m in ipairs(GM.Guild and GM.Guild.Milestones or {}) do call("Guild", "milestone", m.id) end
		call("Guild", "bossclaim")
	end
	if S.GuildShop and GM.TokenShop then
		local want = csv(S.GuildShopItems)
		local shop = GM.TokenShop.Shops and GM.TokenShop.Shops.guild
		for _, it in ipairs(shop and shop.items or {}) do
			if want[it.id] and (tonumber(M(GM.TokenShop, "Coins", D, "guild")) or 0) - (tonumber(it.price) or 0) >= S.TokenKeep then call("TokenShop", "buy", "guild", it.id) end
		end
	end
end)
loop(20, function() -- tavern: collect finished parties, send eligible ones
	if not (S.Tavern and D.owned and GM.Tavern) then return end
	local Tv = GM.Tavern
	local t0 = M(Tv, "Now") or now()
	for _, r in ipairs(M(Tv, "Runs", D, t0) or {}) do
		if type(r) == "table" and (tonumber(r.left) or 1) <= 0 then if ok(call("Tavern", "collect", r.slot)) then note("Tavern party back") end end
	end
	local day, re, done = M(Tv, "Today", D, t0)
	local board = M(Tv, "Board", LP.UserId, day, re)
	if type(board) ~= "table" then return end
	local busy = {}
	for _, k in ipairs(owned()) do if M(Tv, "IsAway", D, k, t0) then busy[k] = true end end
	if S.ProtectTeam then for _, k in ipairs(D.team or {}) do busy[k] = true end end
	for i, ms in ipairs(board) do
		local idx = ms.idx or i
		local sent = type(done) == "table" and table.find(done, idx)
		local hours = tonumber(ms.hours or ms.h) or 0
		if not sent and (hours == 0 or hours <= S.TavernMax) then
			local party = {}
			for _, rq in ipairs(ms.reqs or {}) do
				local need = tonumber(rq.n) or 1
				for _, k in ipairs(owned()) do
					if need > 0 and #party < (ms.size or 4) and not busy[k] and not table.find(party, k) and M(Tv, "Fits", rq, k) then party[#party + 1] = k need -= 1 end
				end
			end
			for _, k in ipairs(owned()) do if #party < (ms.size or 4) and not busy[k] and not table.find(party, k) then party[#party + 1] = k end end
			local met = M(Tv, "Met", D, ms, party)
			if type(met) == "table" and met.all and met.full then
				if ok(call("Tavern", "send", idx, party)) then note("Tavern party sent") for _, k in ipairs(party) do busy[k] = true end end
			end
		end
	end
end)

----------------------------------------------------------------- rewards
local codesDone = {}
loop(45, function()
	if not D.owned then return end
	if S.Claims then
		local cl = M(GM.Meta, "Claimable", D) or {}
		call("Claim", "all")
		if cl.daily ~= false then call("Claim", "daily") end
		call("Claim", "offline")
		call("Claim", "bonus")
		call("Claim", "group")
		for _, m in ipairs(type(cl.missions) == "table" and cl.missions or {}) do if type(m) == "table" and m.id then call("Claim", "mission", m.id) end end
		for _, m in ipairs(type(cl.milestones) == "table" and cl.milestones or {}) do if type(m) == "table" and m.id then call("Claim", "milestone", m.id) end end
	end
	if S.LootBags then
		if (D.lootBags or 0) > 0 then call("Guild", "openbag") end
		if (D.wbBags or 0) > 0 then call("WorldBoss", "openbag") end
	end
	for c in (S.Codes .. ","):gmatch("%s*([^,]-)%s*,") do
		if c ~= "" and not codesDone[c] then codesDone[c] = true local r = call("Code", c) note("Code " .. c .. ": " .. (ok(r) and "redeemed" or tostring(r and r.msg or "failed"))) end
	end
	if S.ArenaShop and GM.TokenShop then
		local want = csv(S.ArenaShopItems)
		local shop = GM.TokenShop.Shops and GM.TokenShop.Shops.arena
		for _, it in ipairs(shop and shop.items or {}) do if want[it.id] then call("TokenShop", "buy", "arena", it.id) end end
	end
	if S.Gifts then for _, gt in ipairs(type(D.giftTokens) == "table" and D.giftTokens or {}) do if type(gt) == "table" and gt.key then call("Gift", "voucher", gt.key) end end end
	if S.Tutorial and (tonumber(D.tut) or 2) < 2 then call("Tutorial", "done") end
end)

----------------------------------------------------------------- the game's own switches, kept in sync with the hub
local wrSet = false
loop(5, function()
	if not D.opts then return end
	if S.AutoSpecials and D.auto ~= true then fire("Setting", "auto", true) D.auto = true end
	if S.SpeedPick ~= "Off" then applySpeed() end
	local wr = math.floor(S.WaveReset)
	if (wr > 0 or wrSet) and (tonumber(D.opts.waveReset) or 0) ~= wr then opt("waveReset", wr) wrSet = wr > 0 end -- 0 leaves your own in-game setting alone
	if S.LowFx and (tonumber(D.opts.fx) or 2) ~= 0 then opt("fx", 0) end
	if S.SkipAnim and D.opts.skipSummon ~= true then opt("skipSummon", true) end
	if S.SecretFight and D.opts.sbAuto ~= true and not S.SecretPower then opt("sbAuto", true) end
	if S.Rush and S.RushBank == 0 and D.opts.rushAuto ~= true then opt("rushAuto", true) end
end)

----------------------------------------------------------------- menu
local hop
local T = UI.tab("Play")
T:section("Battle")
T:toggle("Auto specials​​", "AutoSpecials", save, "Turns on the game's own auto specials.")
T:choice("Battle speed", "SpeedPick", (function() local t = speedOptions() table.insert(t, "Off") return t end)(), save, "Never above what your account has unlocked.")
T:toggle("Auto gear abilities​​", "GearAb", save, "Taps gear abilities the moment they're ready.")
T:toggle("Reduce battle effects​​", "LowFx", save, "Sets the game's effects to the lowest level.")
T:slider("Wave reset farm (0 = off)", "WaveReset", 0, 500, 5, save, "The game's own wave reset: infinite mode goes back after this wave.")
T:section("Mode queue")
T:toggle("Run the mode queue​​", "Queue", save, "Starts every enabled mode below and on the Bosses tab, in the order you set, whenever you're idle in infinite.")
T:input("Order", S.Order, function(t, enter) if enter and #t > 2 then S.Order = t save() notify("Queue", "Order: " .. t) end end)
T:label("Names: WorldBoss, GuildBoss, BossRush, Raid, ElemRush, Arena, Dungeon, Story")
T:section("Story")
T:choice("Auto story", "Story", {"Off", "Progress", "Repeat"}, save, "Progress = next unbeaten stage, map after map. Repeat = farm one stage.")
T:choice("Difficulty", "StoryDiff", storyDiffOptions(), save, "Auto moves to the next difficulty once one is beaten.")
T:slider("Repeat stage", "StoryStage", 1, (GM.Story and GM.Story.Count) or 65, 1, save)
T:slider("Power gate (%)", "PowerGate", 0, 150, 5, save, "Only starts a stage, raid or boss once your power reaches this % of the recommended power.")
T:section("Defeats")
T:toggle("Retry on defeat​​", "Retry", save)
T:slider("Rest after losses in a row (0 = never)", "RestAfter", 0, 10, 1, save)
T:slider("Rest for (minutes)", "RestMins", 1, 60, 1, save)
T:toggle("Use revive tokens​​", "Revive", save, "Only when a revive is offered.")
T:slider("Keep revive tokens", "ReviveKeep", 0, 50, 1, save)
T:slider("Revives per session", "ReviveMax", 1, 50, 1, save)

T = UI.tab("Bosses")
T:section("Raid")
T:toggle("Auto solo raid​​", "Raid", save, "Needs the mode queue on.")
T:choice("Boss", "RaidBoss", (function() local t = {"First unlocked"} for _, k in ipairs(GM.Raid and GM.Raid.List or {}) do t[#t + 1] = k end return t end)(), save)
T:choice("Difficulty", "RaidDiff", (function() local t = {} for _, d in ipairs(GM.Raid and GM.Raid.Diffs or {}) do t[#t + 1] = d.name end if #t == 0 then t[1] = "NORMAL" end return t end)(), save)
T:section("Boss rush")
T:toggle("Auto boss rush​​", "Rush", save, "Joins as soon as the cooldown ends.")
T:choice("Rush", "RushPick", (function() local t = {"First"} for _, r in ipairs(GM.BossRush and GM.BossRush.Rushes or {}) do t[#t + 1] = r.name or r.id end return t end)(), save)
T:slider("Bank after boss (0 = never)", "RushBank", 0, 20, 1, save, "Takes the pile after this many bosses instead of risking it.")
T:section("Elemental rush")
T:toggle("Auto elemental rush​​", "Elem", save)
T:choice("Boss", "ElemBoss", (function() local t = {"Any"} for k, b in pairs(GM.ElemRush and GM.ElemRush.Bosses or {}) do t[#t + 1] = type(b) == "table" and b.name or tostring(k) end return t end)(), save)
T:section("Other bosses")
T:toggle("Auto world boss​​", "WB", save, "Fights it whenever it's up.")
T:toggle("Auto guild boss​​", "GBoss", save, "Uses your daily tries and claims the loot.")
T:toggle("Auto fight secret bosses​​", "SecretFight", save)
T:toggle("Secret boss power check​​", "SecretPower", save, "Skips a secret boss stronger than your team.")
T:section("PvP + dungeon")
T:toggle("Auto arena​​", "Arena", save, "Fights the weakest opponent offered.")
T:slider("Max opponent power (% of yours)", "ArenaMax", 50, 200, 5, save)
T:toggle("Auto dungeon (solo)​​", "Dungeon", save, "Starts a solo run and takes the best floor reward.")
T:slider("Dungeon difficulty", "DungeonDiff", 1, 5, 1, save)

T = UI.tab("Summon")
T:section("Auto summon")
T:toggle("Auto summon​​", "Summon", save, "Gems only. Paid summons are never used.")
T:choice("Banner", "Banner", bannerOptions(), save)
T:choice("Summon tier", "Tier", tierOptions(), save)
T:choice("Batch", "Batch", {1, 10, 50}, save)
T:slider("Keep at least (gems)", "GemReserve", 0, 1000000, 1000, save)
T:slider("Summons per session (0 = no limit)", "SummonMax", 0, 5000, 10, save)
T:toggle("Stop after a new mythic​​", "StopMythic", save)
T:input("Stop when I own", "names, comma separated", function(t, enter) if enter then S.Want = t save() notify("Summon", t ~= "" and ("Stops once you own: " .. t) or "No stop list") end end)
T:section("Other")
T:toggle("Auto free summon​​", "FreeSummon", save)
T:toggle("Skip summon animation​​", "SkipAnim", save)
T:slider("Gem cap for all auto-spenders (0 = none)", "GemCap", 0, 5000000, 5000, save, "Summons, awakening and guild donations all count towards it.")
local luckLabel = T:label("…")

T = UI.tab("Heroes")
T:section("Team")
T:toggle("Auto best team​​", "BestTeam", save)
T:choice("Team style", "TeamMode", {"Meta (2 front, healer, damage)", "Strongest now"}, save)
T:slider("New pulls join at level % (0 = straight away)", "SwapLevel", 0, 100, 5, save)
T:section("Levels")
T:toggle("Auto level with scrolls​​", "AutoLevel", save)
T:choice("Who", "LevelWho", {"Team", "All owned"}, save)
T:choice("Order", "LevelOrder", {"Lowest first", "Highest first"}, save)
T:slider("Target level (0 = max)", "TargetLevel", 0, 80, 1, save)
T:slider("Keep scrolls of each size", "ScrollKeep", 0, 100, 1, save)
T:section("Growth")
T:toggle("Auto awaken​​", "Awaken", save)
T:toggle("Auto craft medals​​", "Medals", save, "Spends ore on medals heroes need to awaken.")
T:toggle("Auto apply duplicates​​", "Dupes", save)
T:toggle("Auto bond focus​​", "Bond", save, "Focuses bond xp on the team member with the lowest bond.")
T:toggle("Auto skill points​​", "Skill", save)
T:choice("Skill path", "SkillPath", {"Branch 1 first", "Balanced"}, save)

T = UI.tab("Gear")
T:section("Equip + upgrade")
T:toggle("Auto equip best gear​​", "EquipGear", save, "Best two pieces on your four fielded heroes only.")
T:toggle("Auto upgrade worn gear​​", "UpgradeGear", save)
T:slider("Upgrade from rarity", "UpgradeMin", 1, 6, 1, save, "1 = common and up.")
T:toggle("Auto reforge worn gear​​", "Reforge", save, "Uses the game's auto reforge up to the grade you pick.")
T:slider("Reforge target grade", "ReforgeTier", 1, 6, 1, save)
T:slider("Keep ore", "OreKeep", 0, 100000, 100, save)
T:section("Spare gear")
T:toggle("Auto salvage spares​​", "Salvage", save, "Never touches worn, upgraded or locked gear.")
T:slider("Salvage up to rarity", "SalvageMax", 1, 6, 1, save, "1 = common only.")
T:section("Crests")
T:toggle("Auto roll crests​​", "Crests", save, "The game's auto roll on each team member until the rarity you pick.")
T:slider("Target crest rarity", "CrestRarity", 1, 6, 1, save)
T:slider("Keep crest tokens", "CrestKeep", 0, 10000, 10, save)

T = UI.tab("Pets")
T:section("Eggs")
T:toggle("Auto hatch eggs​​", "Hatch", save)
T:slider("Hatch per go", "HatchBatch", 1, 50, 1, save)
T:slider("Keep eggs", "EggKeep", 0, 500, 1, save)
T:toggle("Auto hatch beast eggs​​", "Beast", save)
T:section("Pets")
T:toggle("Auto equip best pet​​", "EquipPet", save)
T:toggle("Auto fuse spare copies​​", "Fuse", save)
T:toggle("Auto sell extra pets​​", "SellPets", save)
T:slider("Keep copies per species", "KeepPets", 1, 10, 1, save)
T:toggle("Protect shiny pets​​", "KeepShiny", save)
T:section("Ramen")
T:choice("Meal", "Meal", mealOptions(), save)
T:toggle("Auto cook​​", "Cook", save)
T:slider("Keep cooked", "MealKeep", 1, 20, 1, save)
T:toggle("Auto eat​​", "Eat", save, "Eats when no meal buff is running.")

T = UI.tab("Guild")
T:section("Guild")
T:toggle("Auto join a guild​​", "JoinGuild", save, "Joins your preferred guild, or the first open one.")
T:input("Preferred guild ID", "guild id + Enter", function(t, enter) if enter then S.GuildId = t save() end end)
T:toggle("Daily check-in + donation​​", "GuildDaily", save)
T:choice("Daily donation", "Donate", {0, 1000, 10000, 100000}, save)
T:toggle("Auto claim guild rewards​​", "GuildClaims", save, "Quests, milestones, the chest and boss loot.")
T:toggle("Auto guild shop​​", "GuildShop", save)
T:input("Guild shop items", S.GuildShopItems, function(t, enter) if enter then S.GuildShopItems = t save() end end)
T:slider("Keep guild tokens", "TokenKeep", 0, 10000, 10, save)
T:section("Tavern")
T:toggle("Auto tavern quests​​", "Tavern", save, "Sends eligible parties and collects them when they're back.")
T:slider("Longest quest (hours)", "TavernMax", 1, 48, 1, save)
T:toggle("Keep my team home​​", "ProtectTeam", save)

T = UI.tab("Rewards")
T:section("Claims")
T:toggle("Auto claim rewards​​", "Claims", save, "Daily, missions, milestones, index, offline, bonus and group rewards.")
T:toggle("Auto open loot bags​​", "LootBags", save)
T:toggle("Auto claim gifts​​", "Gifts", save)
T:toggle("Finish the tutorial​​", "Tutorial", save)
T:input("Codes", "code1, code2 + Enter", function(t, enter) if enter then S.Codes = t save() notify("Codes", "Redeeming…") end end)
T:section("Shops")
T:toggle("Auto arena shop​​", "ArenaShop", save)
T:input("Arena shop items", S.ArenaShopItems, function(t, enter) if enter then S.ArenaShopItems = t save() end end)
T:section("Session")
local sesLabel = T:label("…")

T = UI.tab("Extras")
T:section("General")
-- Stizzyyy auto reconnect v1
do
(function(ctx)
	local G = getgenv and getgenv() or _G
	if not ctx.isolated and G.StizzyyyAutoReconnect then G.StizzyyyAutoReconnect.stop() end
	local GS = game:GetService("GuiService")
	local TP = game:GetService("TeleportService")
	local HS = game:GetService("HttpService")
	local player = game:GetService("Players").LocalPlayer
	local R = {alive=true,enabled=true,attempts=0,pending=false,links={},nextAt=0,placeId=game.PlaceId}
	local clock = ctx.clock or os.clock
	local cfg = "StizzyyyAutoReconnect.json"
	local names = {DisconnectConnectionLost=true,DisconnectTimeout=true,DisconnectReceivePacketError=true,
		DisconnectReceivePacketStreamError=true,DisconnectSendPacketError=true,DisconnectRaknetErrors=true,
		DisconnectNoResponse=true,DisconnectTransportIoInternetError=true}
	local codes = {}
	pcall(function() for _,e in ipairs(Enum.ConnectionError:GetEnumItems()) do if names[e.Name] then codes[e.Value]=true end end end)
	function R.supported(code)
		if typeof(code)=="EnumItem" then return names[code.Name]==true end
		return codes[tonumber(code)]==true
	end
	local function say(msg)
		R.status=msg
		if ctx.notice then pcall(ctx.notice,msg) end
	end
	local function connect(signal,fn)
		R.links[#R.links+1]=signal:Connect(fn)
	end
	function R.stop()
		R.alive=false R.pending=false
		for _,c in ipairs(R.links) do c:Disconnect() end table.clear(R.links)
		if not ctx.isolated and G.StizzyyyAutoReconnect==R then G.StizzyyyAutoReconnect=nil end
	end
	if not ctx.isolated then G.StizzyyyAutoReconnect=R end
	pcall(function() local t=HS:JSONDecode(readfile(cfg)) if type(t.enabled)=="boolean" then R.enabled=t.enabled end end)
	function R.setEnabled(v)
		R.enabled=v==true R.pending=false R.attempts=0 R.exhausted=false
		if not ctx.isolated then
			local ok=pcall(function() writefile(cfg,HS:JSONEncode({enabled=R.enabled})) end)
			if not ok then say("Setting applies this session; the executor could not save it.") end
		end
	end
	local function getCode()
		if ctx.getCode then return ctx.getCode() end
		local ok,code=pcall(GS.GetErrorCode,GS)
		if ok and code and (typeof(code)~="EnumItem" or code.Value~=0) and code~=0 then return code end
		-- Fallback for executors that cannot read the engine error code. Never infer from kick text.
		local prompt=game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
		prompt=prompt and prompt:FindFirstChild("promptOverlay")
		prompt=prompt and prompt:FindFirstChild("ErrorPrompt")
		if prompt and prompt.Visible then
			for _,d in ipairs(prompt:GetDescendants()) do
				if d:IsA("TextLabel") then
					local n=d.Text:match("[Ee]rror [Cc]ode:%s*(%d+)")
					if n then return tonumber(n) end
				end
			end
		end
		return 0
	end
	R.readCode=getCode
	function R.tick()
		if not R.alive then return end
		if not ctx.gui.Parent then R.stop() return end
		if not R.enabled then return end
		local ok,code=pcall(getCode)
		if not ok then R.status="Disconnect detection unavailable on this executor" return end
		if not R.supported(code) then
			R.pending=false R.attempts=0 R.exhausted=false R.transferring=false return
		end
		if R.exhausted then return end
		local now=clock()
		if not R.pending then R.pending=true R.nextAt=now+5 say("Connection lost. Reconnect attempt in 5 seconds.") end
		if R.transferring and now-(R.transferAt or now)<45 then return end
		if now<R.nextAt then return end
		R.transferring=false R.attempts+=1
		say("Reconnecting ("..R.attempts.."/5). Your internet must be available.")
		R.nextAt=now+math.min(60,5*2^R.attempts)
		local good,err=pcall(function()
			if ctx.teleport then ctx.teleport(R.placeId) else TP:Teleport(R.placeId,player) end
		end)
		if not good then R.lastError=tostring(err) end
		if R.attempts>=5 then R.exhausted=true say("Reconnect attempts finished. Rejoin manually if the connection is still unavailable.") end
	end
	ctx.addToggle(R.enabled,R.setEnabled)
	connect(ctx.gui.AncestryChanged,function() if not ctx.gui.Parent then R.stop() end end)
	if not ctx.manual then
		pcall(function() connect(TP.TeleportInitFailed,function(p)
			if p==player and R.pending then R.transferring=false end
		end) end)
		pcall(function() connect(player.OnTeleport,function(state)
			if R.pending and (state==Enum.TeleportState.Started or state==Enum.TeleportState.InProgress) then
				R.transferring=true R.transferAt=clock()
			elseif state==Enum.TeleportState.Failed then R.transferring=false end
		end) end)
		-- Rejoin the experience entry place, not a reserved run instance. Public game metadata only.
		task.spawn(function()
			local ok,t=pcall(function() return HS:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games?universeIds="..game.GameId)) end)
			if ok and t.data and t.data[1] and t.data[1].id==game.GameId then
				local root=t.data[1].rootPlace
				if root and type(root.id)=="number" then R.placeId=root.id end
			end
		end)
		task.spawn(function() while R.alive do pcall(R.tick) task.wait(1) end end)
	end
	return R
end)({gui=Gui,addToggle=function(enabled,changed) S.X_AutoReconnect=enabled T:toggle("Auto reconnect\u{200B}\u{200B}","X_AutoReconnect",function() changed(S.X_AutoReconnect) end,"Retries five times after a connection loss or timeout, with increasing delays. May return to the lobby. Needs Roblox and the executor to stay running. Use Reload after teleports to restart the hub.") end})
end

T:toggle("Live panel​​", "Panel", save, "Small draggable panel: mode, power, wave, gems, spending, egg and claim counts.")
T:toggle("Anti-AFK​​", "AntiAFK", save, "Stops Roblox kicking you for idling.")
T:toggle("Notifications​​", "Notify", save)
T:toggle("Reload the hub after teleports​​", "ReloadTP", function() save() if S.ReloadTP then H.queueReload() elseif clear_teleport_queue then pcall(clear_teleport_queue) H.queued = false end end)
T:button("Stop every auto feature", function()
	for k, v in pairs(S) do if type(v) == "boolean" and not ({Panel = true, Notify = true, AntiAFK = true, ReloadTP = true, KeepShiny = true, ProtectTeam = true, StopMythic = true, SecretPower = true, Retry = true})[k] then S[k] = false end end
	S.Story = "Off" save() notify("Anime Pixel Legends Hub", "Every auto feature is off · reopen the menu to see it", C.clay)
end)
T:section("Performance")
T:toggle("Turn off 3D rendering​​", "No3D", save, "Black screen and much less GPU, for AFK time.")
T:section("Server")
T:button("Rejoin", function() hop("rejoin") end)
T:button("Server hop", function() hop("any") end)
T:button("Join a small server", function() hop("small") end)
T:button("Join a full server", function() hop("full") end, "A server with very limited spots left")
T:input("Join by server ID", "Job ID + Enter", function(t, enter) if enter and #t > 10 then pcall(game:GetService("TeleportService").TeleportToPlaceInstance, game:GetService("TeleportService"), game.PlaceId, t, LP) end end)
T:button("Copy this server's ID", function() if setclipboard then setclipboard(game.JobId) notify("Server", "Copied") end end)
T:button("Unload", function() H.Unload() end, "Stops everything and removes the menu")
T:section("Changelog")
T:label((function() local t = {} for _, e in ipairs(CHANGELOG) do t[#t + 1] = "<b>" .. e[1] .. "</b>  " .. e[2] end return #t > 0 and table.concat(t, string.char(10)) or "First version." end)())

----------------------------------------------------------------- extras backend
conn(LP.Idled, function()
	if not S.AntiAFK then return end
	fire("Afk")
	local VU = game:GetService("VirtualUser")
	VU:CaptureController() VU:ClickButton2(Vector2.new())
end)
conn(UIS.InputBegan, function(i, gp)
	if gp then return end
	if i.KeyCode == Enum.KeyCode.RightShift then Win.Visible = not Win.Visible
	elseif i.KeyCode == Enum.KeyCode.F6 then H.paused = not H.paused notify("Anime Pixel Legends Hub", H.paused and "Paused · F6 to resume" or "Resumed", C.clay) end
end)
local RELOAD = 'if not game:IsLoaded() then game.Loaded:Wait() end task.wait(3) loadstring(game:HttpGet("https://pastefy.app/1MvUMidY/raw?t=" .. os.time()))()'
local function queueReload() if queue_on_teleport and S.ReloadTP and not H.queued then H.queued = true pcall(queue_on_teleport, RELOAD) end end
queueReload()
if queue_on_teleport then conn(LP.OnTeleport, function(st) if st == Enum.TeleportState.Started then queueReload() end end) end
H.queueReload = queueReload
do local r3d loop(1, function() if S.No3D ~= r3d then r3d = S.No3D set3d(not r3d) end end) end
function hop(mode)
	local TPS = game:GetService("TeleportService")
	if mode == "rejoin" then notify("Server", "Rejoining…") pcall(TPS.TeleportToPlaceInstance, TPS, game.PlaceId, game.JobId, LP) return end
	local max = Players.MaxPlayers
	local lo = max <= 6 and 1 or 2
	local hi = math.min(5, math.max(lo, math.floor(max / 2)))
	local picks, cursor, reached = {}, nil, false
	for _ = 1, 3 do
		local okH, body = pcall(game.HttpGet, game, "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=" .. (mode == "small" and "Asc" or "Desc") .. "&excludeFullGames=true&limit=100" .. (cursor and ("&cursor=" .. cursor) or ""))
		local ok2, t = pcall(Http.JSONDecode, Http, okH and body or "")
		if not (ok2 and type(t) == "table") then break end
		reached = true
		for _, sv in ipairs(t.data or {}) do
			local free = (sv.maxPlayers or 0) - (sv.playing or 0)
			if sv.id ~= game.JobId and free > 0 and (mode ~= "full" or (free >= lo and free <= hi)) then picks[#picks + 1] = sv end
		end
		cursor = t.nextPageCursor
		if #picks > 0 or not cursor then break end
	end
	if not reached then notify("Server", "Couldn't look up servers on this executor.") if mode ~= "full" then pcall(TPS.Teleport, TPS, game.PlaceId, LP) end return end
	if #picks == 0 then notify("Server", mode == "full" and "No server with very limited spots right now. Try again in a bit." or "No other server found right now.") return end
	if mode == "small" then table.sort(picks, function(x, y) return (x.playing or 0) < (y.playing or 0) end) end
	local pick = mode == "small" and picks[1] or picks[math.random(#picks)]
	notify("Server", mode == "full" and "Joining a server with very limited spots…" or mode == "small" and "Joining a small server…" or "Joining another server…")
	if not pcall(TPS.TeleportToPlaceInstance, TPS, game.PlaceId, pick.id, LP) then notify("Server", "Couldn't join that server, try again.") end
end

----------------------------------------------------------------- live panel
local panel = inst("Frame", {Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, Position = UDim2.new(0, 16, 0.5, -60), BackgroundColor3 = C.bg, BackgroundTransparency = 0.15, BorderSizePixel = 0, Active = true}, Gui)
inst("UICorner", {CornerRadius = UDim.new(0, 12)}, panel)
inst("UIStroke", {Color = C.stroke, Transparency = 0.3}, panel)
inst("UIPadding", {PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}, panel)
local pl = inst("TextLabel", {Size = UDim2.fromOffset(250, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1, TextColor3 = C.text, RichText = true,
	TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, FontFace = Font.new("rbxasset://fonts/families/Montserrat.json"), TextSize = 13, LineHeight = 1.15}, panel)
do
	local drag, start, from
	conn(panel.InputBegan, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag, start, from = true, i.Position, panel.Position end end)
	conn(UIS.InputChanged, function(i) if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local d = i.Position - start panel.Position = UDim2.new(from.X.Scale, from.X.Offset + d.X, from.Y.Scale, from.Y.Offset + d.Y) end end)
	conn(UIS.InputEnded, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
end
local MODE_NAME = {infinite = "Infinite", story = "Story", raid = "Raid", gboss = "Guild boss", erush = "Elemental rush", duel = "Duel", rush = "Boss rush", dg = "Dungeon", arena = "Arena", wb = "World boss", sb = "Secret boss", secret = "Secret boss"}
local function fmt(n) n = tonumber(n) or 0 if n >= 1e6 then return string.format("%.1fM", n / 1e6) elseif n >= 1e3 then return string.format("%.1fK", n / 1e3) end return tostring(math.floor(n)) end
task.spawn(function()
	while H.alive do
		pcall(function()
			if SES.gems0 == nil and D.gems then SES.gems0 = D.gems end
			local hex = "#" .. C.clay:ToHex()
			local st = B.st or {}
			local wave = st.wave or st.w or st.stage
			local free = tonumber(M(GM.Defs, "FreeLeft", D, now())) or 0
			local lines = {
				string.format("<b>%s</b>%s · %s", MODE_NAME[B.mode] or B.mode, wave and (" · wave " .. tostring(wave)) or "", math.floor(os.clock() - B.since) .. "s"),
				"Power " .. fmt(power()) .. " · team " .. #(D.team or {}) .. " · heroes " .. #owned(),
				string.format("Gems %s (%s%s)", fmt(D.gems), (D.gems or 0) >= (SES.gems0 or 0) and "+" or "-", fmt(math.abs((D.gems or 0) - (SES.gems0 or 0)))),
				string.format("Spent %s · summons %d · revives %d", fmt(SES.spent), SES.summons, SES.revives),
				string.format("Eggs %d · bags %d · free summon %s", tonumber(D.petEggs) or 0, (tonumber(D.lootBags) or 0) + (tonumber(D.wbBags) or 0), free > 0 and "ready" or "used"),
			}
			if os.clock() < SES.restUntil then lines[#lines + 1] = "Resting " .. math.ceil(SES.restUntil - os.clock()) .. "s after losses" end
			for i = 1, math.min(3, #SES.log) do lines[#lines + 1] = "<font transparency=\"0.35\">" .. SES.log[i] .. "</font>" end
			panel.Visible = S.Panel
			panel.BackgroundColor3, pl.TextColor3 = C.bg, C.text
			pl.Text = string.format("<b><font color=\"%s\">Anime Pixel Legends Hub</font></b>%s\n", hex, H.paused and "  · <b>paused</b>" or "") .. table.concat(lines, "\n")
			luckLabel(string.format("Free summon: %s · this session: %d summons, %s gems spent", free > 0 and "ready" or "used", SES.summons, fmt(SES.spent)))
			local q = {} for n, v in pairs(B.last) do q[#q + 1] = "<b>" .. n .. "</b>  " .. tostring(v) end
			sesLabel((#SES.log > 0 and table.concat(SES.log, "\n") or "Nothing done yet.") .. (#q > 0 and ("\n\n" .. table.concat(q, "\n")) or ""))
		end)
		task.wait(1)
	end
end)

function H.Unload()
	H.alive = false
	if H.queued and clear_teleport_queue then pcall(clear_teleport_queue) end
	set3d(true)
	for _, c in ipairs(H.conns) do pcall(c.Disconnect, c) end
	for _, i in ipairs(H.insts) do pcall(i.Destroy, i) end
	pcall(Gui.Destroy, Gui)
	if G.HAPL == H then G.HAPL = nil end
end
notify("Anime Pixel Legends Hub", "Loaded · RightShift = menu · F6 = pause", C.clay)
end
HubBody()