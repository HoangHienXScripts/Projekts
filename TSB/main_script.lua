-- Open_Source: Developed by @hhxscripts "HHxScripts aka me :D" --
local ui = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Modules/refs/heads/main/btns_list.lua"))()
local vsn = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Modules/refs/heads/main/esp.lua"))()
local dtb = loadstring(game:HttpGet("\104\116\116\112\115\058\047\047\114\097\119\046\103\105\116\104\117\098\117\115\101\114\099\111\110\116\101\110\116\046\099\111\109\047\072\111\097\110\103\072\105\101\110\088\083\099\114\105\112\116\115\047\077\111\100\117\108\101\115\047\114\101\102\115\047\104\101\097\100\115\047\097\108\116\047\099\111\110\115\111\108\101\095\108\111\103\046\108\117\097"))("HdcqvBvMCa7sH16g5CeYtytUCSSrT15tSPMVwFeD")
local ai, ai_version_info, ai_vars = loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Projekts/refs/heads/main/TSB/AI-v4.lua"))()
local ws, plrs, reps, rs, txs, tps, dbrs
ws = game:GetService("Workspace")
plrs = game:GetService("Players")
reps = game:GetService("ReplicatedStorage")
rs = game:GetService("RunService")
txs = game:GetService("TextChatService")
tps = game:GetService("TeleportService")
dbrs = game:GetService("Debris")

local vars, plr, idte
vars = {
  version = "0.75".." [BETA]",
  map_optimized = false,
  rem_debris_enabled = false,
  esp_enabled = false,
  anti_void_state = true,
  cam_focus = false,
  tp_waits = false,
  tp_result = nil,
  users_count = {},
  last_pos = nil, stand_base_texture = nil, last_pos_called = false,
  chatv = txs.ChatVersion == Enum.ChatVersion.LegacyChatService,
  has_event = math.floor(tick()) <= 1795817292,
  autof = {
    direction = "customize", offset = "X", afk = false, frm = false, under_pos_rcvd = false, x = 0, y = 0, z = 3.5, under_pos = 0
  },
  locations = {
    ["Samurai-Cutscene"] = {-54, 1636, 25249},
	["Map-Edge"] = {-281, 440, 478},
    ["🎃 Fang-Top 🎃"] = {589, 939, 29},
	["Map-Middle"] = {155, 440, 34}
  },
  cons = {}, btns = {}, sorts = {}, tp_btns = {}, copied = {
	page = false
  }
} plr = plrs.LocalPlayer
idte = identifyexecutor

if idte and type(idte) == "function" then idte = idte()
else idte = "Unknown"
end

local rd = dtb.read("Logs", 1) == "null"
if rd then dtb.update("Logs", {Info = {Ignore = "nil"}}) end
rd = dtb.read("Logs")

ui.create_assets({
  ["Appearance_Bgm"] = {
    id = "https://raw.githubusercontent.com/HoangHienXScripts/Assets/refs/heads/main/Audios/Arknights_OST.mp3",
	type = "ado"
  }
})

function btn_newbc(t, n) t.BackgroundColor3 = Color3.new(table.unpack(n)) end
function btn_newtc(t, n) t.TextColor3 = Color3.new(table.unpack(n)) end
function btn_newtc_rgb(t, n) t.TextColor3 = Color3.fromRGB(table.unpack(n)) end
function btn_newt(t, n) t.Text = n end
function watever(n) return "HHxScripts - "..n end
function new_cnt(n, t) if n and type(n) == "string" then vars.cons[n] = t end end
function ntfc(m) m = tostring(m)
  if not vars.chatv then
    txs.TextChannels.RBXGeneral:SendAsync(m)
  else
    reps.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(m, "All")
  end
end

function exit_cnt(n)
  local found = false
  for idx, _ in next, vars.cons do
    if idx == n then vars.cons[idx]:Disconnect()
	  vars.cons[idx] = nil
	  found = true
	  break
	end
  end if found then found = "[-]: disconnect successful."
  else found = "[!]: name mismatch."
  end return found
end

function rcv_hrp(t)
  if t ~= plr and (#plrs:GetPlayers() == 1 or t == true) then
    local dum = ws.Live:FindFirstChild"Weakest Dummy"
	if dum and dum:FindFirstChild"HumanoidRootPart" then
      return dum.HumanoidRootPart
	end
  end return t and t.Character and t.Character:FindFirstChild"HumanoidRootPart"
end

function rcv_hmoid(t)
  return t and t.Character and t.Character:FindFirstChildOfClass"Humanoid"
end

function rcv_comm()
  return plr and plr.Character and plr.Character:FindFirstChild"Communicate"
end

function rcv_anim(t, o)
  local hmoid, inst, rtn = rcv_hmoid(t), nil, o or nil
  if hmoid and hmoid.Health > 0 then
    inst = hmoid:GetPlayingAnimationTracks()[1].Animation
  end if inst then if rtn then inst = inst.AnimationId end
  end return inst, rtn
end

function t_alive(t)
  return t and t.Character and t.Character:FindFirstChildOfClass"Humanoid" and t.Character.Humanoid.Health > 0
end

vars.st_target_dummy = false
function rcv_enm()
  if #plrs:GetPlayers() == 1 then return true end
  if vars.st_target_dummy then return true end
  local t = {n = nil, m = math.huge, s = rcv_hrp(plr)}
  for _, enm in pairs(plrs:GetPlayers()) do
    if enm and enm ~= plr and rcv_hrp(enm) and t.s then
      local d = (rcv_hrp(enm).Position - t.s.Position).magnitude
	  if d < t.m and t_alive(enm) then t.m = d t.n = enm end
	end
  end return t.n
end

function rcv_plrs()
  local out = {}
  for _, usr in next, plrs:GetPlayers() do
    table.insert(out, usr.Name)
  end return out
end

function tp_server(t) tps:TeleportToPlaceInstance(game.PlaceId, t, plr) end
function rd_users()
  vars.users_count = {}
  for idx, _ in next, rd.Info do
	if idx ~= "Ignore" then
      table.insert(vars.users_count, idx)
	end
  end
end rd_users()

function rd_exec_count()
  local xc, out = rd.Info or nil, 1
  if xc and xc[plr.Name] then
    local numc = tonumber(xc[plr.Name].ExecCount) or 0
	out = out + numc
  end return tostring(out)
end

function is_new_user()
  local out = "Welcome "..plr.Name.." 😄!"
  if type(vars.users_count) == "table" and #vars.users_count > 0 then
    for idx = 1, #vars.users_count do
      local nme = vars.users_count[idx]
	  if nme and nme == plr.Name then
		out = "Welcome back, "..nme.." "..({
		  ["1"] = "😆", ["2"] = "😭", ["3"] = "🥰",
		  ["4"] = "🥹", ["5"] = "😎"
		})[tostring(math.random(1, 5))].."!"
		break
	  end
	end
  end ui.ntfc(out)
end

function format_time(s, nd, nh, nm, ns)
  local format_text = {
    day = nd or "ngày", minute = nm or "phút",
    hour = nh or "giờ", second = ns or "giây nữa"
  } if s < 0 then return "nil" end
  local d = math.floor(s / 86400) s = s % 86400
  local h = math.floor(s / 3600) s = s % 3600
  local m = math.floor(s / 60) s = s % 60
  if d > 0 then return string.format("%d "..format_text.day..", %02d "..format_text.hour..", %02d "..format_text.minute..", %02d "..format_text.second..".", d, h, m, s)
  elseif d <= 0 and h > 0 then return string.format("%02d "..format_text.hour..", %02d "..format_text.minute..", %02d "..format_text.second..".", h, m, s)
  elseif d <= 0 and h <= 0 and m > 0 then return string.format("%02d "..format_text.minute..", %02d "..format_text.second..".", m, s)
  elseif d <= 0 and h <= 0 and m <= 0 and s > 0 then return string.format("%02d "..format_text.second..".", s)
  else return "Ended"
  end
end

function color_based_on(val) val = val or 0
  local out = {255, 255, 255}
  if val > 0 and val <= 0.25 then
    out = {0, 255, 0}
  elseif val > 0.25 and val <= 0.5 then
    out = {255, 255, 0}
  elseif val > 0.5 and val <= 0.75 then
    out = {200, 190, 0}
  elseif val > 0.75 and val <= 1 then
    out = {255, 0, 0}
  end return out
end

-- 🎃 Halloween Functions 🎃 --
vars.not_always_do = false
function is_always(t)
  if not vars.not_always_do then
    return t
  end return true
end

function total_candies()
  local cters, out = plr.PlayerGui:FindFirstChild("CandyCounter"), "0"
  if cters then out = cters.Counter.Row.Count.Text end
  return out
end

function rcv_monsters()
  local names, out = {"Penyta", "Halloween Zombie"}, nil
  for _, enm in pairs(ws.Live:GetChildren()) do
    if enm and table.find(names, enm.Name) then
      out = enm
	  break
	end
  end return out
end

vars.penyta_ntfc = true
ws.Live.ChildAdded:Connect(function(jct)
  if jct and vars.penyta_ntfc and jct:IsA("Model") and jct.Name == "Penyta" then
    ui.ntfc(jct.Name.." Spawned!")
  end
end) ws.Live.ChildRemoved:Connect(function(jct)
  if jct and vars.penyta_ntfc and jct:IsA("Model") and jct.Name == "Penyta" then
	ui.ntfc(jct.Name.." Died!")
  end
end) for _, jct in next, ws.Live:GetChildren() do
  if jct and vars.penyta_ntfc and jct:IsA("Model") and jct.Name == "Penyta" then
    ui.ntfc(jct.Name.." is Here!")
  end
end
-- End, Will be deleted laters. --

vars.btns.main_label = ui.add_label(watever"Main")
vars.btns.autof_offset_display = ui.add_button(tostring(vars.autof.offset).." >> {"..tostring(vars.autof.x)..", "..tostring(vars.autof.y)..", "..tostring(vars.autof.z).."}", function()
  local btn, frm = vars.btns.autof_offset_display, vars.autof
  local newt = " >> {"..tostring(frm.x)..", "..tostring(frm.y)..", "..tostring(frm.z).."}"
  if frm.offset == "X" then frm.offset = "Y"
  elseif frm.offset == "Y" then frm.offset = "Z"
  else frm.offset = "X"
  end btn_newt(btn, frm.offset..newt)
end)

vars.btns.autof_offset_inc = ui.add_button("OFFSET: [+]", function()
  local btn, frm = vars.btns.autof_offset_display, vars.autof
  if frm.offset == "X" then vars.autof.x += 0.5
  elseif frm.offset == "Y" then vars.autof.y += 0.5
  else vars.autof.z += 0.5
  end btn_newt(btn, frm.offset.." >> {"..tostring(frm.x)..", "..tostring(frm.y)..", "..tostring(frm.z).."}")
end)

vars.btns.autof_offset_dec = ui.add_button("OFFSET: [-]", function()
  local btn, frm = vars.btns.autof_offset_display, vars.autof
  if frm.offset == "X" then vars.autof.x -= 0.5
  elseif frm.offset == "Y" then vars.autof.y -= 0.5
  else vars.autof.z -= 0.5
  end btn_newt(btn, frm.offset.." >> {"..tostring(frm.x)..", "..tostring(frm.y)..", "..tostring(frm.z).."}")
end)

vars.btns.autof_direction = ui.add_button("DIR: "..tostring(vars.autof.direction):upper(), function()
  local btn, frm = vars.btns.autof_direction, vars.autof
  if frm.direction == "customize" then vars.autof.direction = "below"
  else vars.autof.direction = "customize"
  end btn_newt(btn, "DIR: "..tostring(frm.direction):upper())
end)

vars.btns.afk_ai = ui.add_button("AFK AI ("..ai_version_info..") [OFF]", function()
  local btn = vars.btns.afk_ai
  if not vars.autof.afk then
	new_cnt("battle_ai", rs.Heartbeat:Connect(function()
      if ai.main_init and type(ai.main_init) == "function" then
        local ai_stus = ai.main_init()
		if ai_stus and type(ai_stus) == "table" then
          if vars.cam_focus then
            ws.CurrentCamera.CameraSubject = ai_stus.enm
		  end ui.show_progress(5 / ai_stus.enm_distance, "Locked In: ["..ai_stus.enm.Name.."]", 0, color_based_on(5 / ai_stus.enm_distance))
		end
	  end if vars.rem_debris_enabled and ai.fix_lags and type(ai.fix_lags) == "function" then ai.fix_lags() end
	end)) btn_newt(btn, "AFK AI ("..ai_version_info..") [ON]")
	btn_newtc(btn, {0, 1, 0})
  else
	exit_cnt("battle_ai")
	ui.hide_progress()
	ws.CurrentCamera.CameraSubject = plr.Character
    btn_newt(btn, "AFK AI ("..ai_version_info..") [OFF]")
	btn_newtc(btn, {1, 1, 1})
  end vars.autof.afk = not vars.autof.afk
end)

vars.btns.autof = ui.add_button("Auto Farm [OFF]", function()
  local btn = vars.btns.autof
  if not vars.autof.frm then
    new_cnt("autof", rs.Heartbeat:Connect(function()
      local enm = rcv_enm()
	  if enm and enm ~= nil then
        local s_hrp, enm_hrp, enm_hmoid, frm = rcv_hrp(plr), rcv_hrp(enm), rcv_hmoid(enm), vars.autof
	    if s_hrp and enm_hrp then
		  if vars.cam_focus and enm_hmoid and t_alive(enm) then
			ws.CurrentCamera.CameraSubject = enm_hrp.Parent
		  end if not vars.autof.under_pos_rcvd then vars.autof.under_pos_rcvd = true
            vars.autof.under_pos = s_hrp.Position.Y - 6
		  end if vars.autof.direction == "customize" then
		    s_hrp.CFrame = enm_hrp.CFrame * CFrame.new(frm.x, frm.y, frm.z)
		  else
            s_hrp.CFrame = CFrame.new(Vector3.new(enm_hrp.Position.X, vars.autof.under_pos, enm_hrp.Position.Z)) * CFrame.Angles(math.rad(90), 0, math.rad(90))
		  end
		end
	  end
	end)) btn_newt(btn, "Auto Farm [ON]")
	btn_newtc(btn, {0, 1, 0})
  else vars.autof.under_pos_rcvd = false
    --if #vars.cons > 0 then for i = 1, #vars.cons do if vars.cons[i] then vars.cons[i]:Disconnect() vars.cons[i] = nil end end end
	--for i, c_n in next, vars.cons do if i == "autof" then vars.cons[i]:Disconnect() vars.cons[i] = nil end end
	exit_cnt("autof")
	ws.CurrentCamera.CameraSubject = plr.Character
    btn_newt(btn, "Auto Farm [OFF]")
	btn_newtc(btn, {1, 1, 1})
  end vars.autof.frm = not vars.autof.frm
end)

if vars.has_event then
  vars.at_frm_candies = false
  vars.btns.auto_candies = ui.add_button("🎃 Auto Candies [OFF] 🎃", function()
    local btn = vars.btns.auto_candies
	if not vars.at_frm_candies then
	  new_cnt("auto_candies", rs.Heartbeat:Connect(function()
        local candy, cans = ws.HalloweenCandy:GetChildren(), ws.Map.Trash:GetChildren()
		local comm = plr and plr.Character and plr.Character:FindFirstChild("Communicate")
		local is_hold = plr and plr.Character and plr.Character:FindFirstChild("Trash Can")
		local hrp, monster = rcv_hrp(plr), rcv_monsters()
		if hrp and #candy > 0 then
          hrp.CFrame = CFrame.new(candy[1]:GetAttribute("Rest").Position)
		elseif vars.event_collect_mode == "ALL" then
		  if monster and is_always(is_hold) then
            local mon_pos = monster:GetBoundingBox().Position or Vector3.new(0, 5000, 0)
			hrp.CFrame = CFrame.new(mon_pos + Vector3.new(0, ({["false"] = 50, ["true"] = 4.5})[tostring(vars.not_always_do)], 0)) * CFrame.Angles(math.rad(-90), 0, math.rad(-90))
		  else
		    for _, can in pairs(cans) do
              if can and can:GetAttribute("Broken") ~= true then
                hrp.CFrame = CFrame.new(can:GetBoundingBox().Position)
			    break
			  end
			end
		  end comm:FireServer({Tick = 1, Mobile = true, Goal = "LeftClick", MousePos = Vector3.new(0, 0, 0)})
		end
	  end)) btn_newt(btn, "🎃 Auto Candies [ON] 🎃")
	  btn_newtc(btn, {1, 1, 0})
	else
	  exit_cnt("auto_candies")
      btn_newt(btn, "🎃 Auto Candies [OFF] 🎃")
	  btn_newtc(btn, {1, 1, 1})
	end vars.at_frm_candies = not vars.at_frm_candies
  end)
  vars.btns.trade_candies = ui.add_button("🎃 Trade Candies 🎃", function()
    local btn, comm, cdy, hrp = vars.btns.trade_candies, rcv_comm(), total_candies(), rcv_hrp(plr)
	cdy = tonumber(cdy)
	if cdy >= 500 then
	  if comm and hrp then
		hrp.CFrame = CFrame.new(553, 443, -442) task.wait(0.25)
		comm:FireServer({Count = 1, Goal = "CandyShop", Item = "Halloween"})
	    btn_newt(btn, "🎃 Trading... 🎃")
	  else
		btn_newt(btn, "🎃 Reset Character... Now 🎃")
	  end
	else
	  btn_newt(btn, "🎃 Missing: "..tostring(500 - cdy).." Candy 🎃")
	end task.wait(0.75)
	btn_newt(btn, "🎃 Trade Candies 🎃")
  end)
end

vars.btns.mod_map_label = ui.add_label(watever"Teleport")
for lc_name, lc_pos in next, vars.locations do
  table.insert(vars.tp_btns, ui.add_button("🔒: "..lc_name, function()
    local m_hrp = rcv_hrp(plr)
	if m_hrp and t_alive(plr) and vars.map_optimized then
      m_hrp.CFrame = CFrame.new(Vector3.new(unpack(lc_pos)) + Vector3.new(0, 2, 0))
	else
	  if #vars.tp_btns > 0 then
        for idx = 1, #vars.tp_btns do
          local s_btn = vars.tp_btns[idx]
		  btn_newt(s_btn, s_btn.Text:gsub("🔒", "🔐")) task.wait(0.2)
		  btn_newt(s_btn, s_btn.Text:gsub("🔐", "🔒")) task.wait(0.2)
		  btn_newt(s_btn, s_btn.Text:gsub("🔒", "🔐")) task.wait(0.2)
		  btn_newt(s_btn, s_btn.Text:gsub("🔐", "🔒")) task.wait(0.2)
		end
	  end
	  btn_newbc(vars.btns.optimize_map, {1, 1, 1}) task.wait(0.15)
	  btn_newbc(vars.btns.optimize_map, {1, 1, 0}) task.wait(0.15)
	  btn_newbc(vars.btns.optimize_map, {1, 1, 1}) task.wait(0.15)
	  btn_newbc(vars.btns.optimize_map, {1, 1, 0}) task.wait(0.15)
	end btn_newbc(vars.btns.optimize_map, {0, 0, 0})
  end)) --btn:SetAttribute("BTN_LOCKED", true)
end

--MainPart size y = 2, pos y = 436.5
vars.btns.optimize_label = ui.add_label(watever"Optimizations")
vars.btns.optimize_map = ui.add_button("Rebuilt-Map", function()
  local btn, map = vars.btns.optimize_map, ws:FindFirstChild("Map")
  if vars.map_optimized then btn_newt(btn, "ALREADY OPTIMIZED")
    btn_newtc(btn, {1, 1, 0}) task.wait(0.5)
	btn_newt(btn, "Rebuilt-Map") btn_newtc(btn, {1, 1, 1})
	return
  end vars.map_optimized = true
  if #vars.tp_btns > 0 then
    for idx = 1, #vars.tp_btns do
      local s_btn = vars.tp_btns[idx]
	  if s_btn.Text:match("🔒: ") then btn_newt(s_btn, s_btn.Text:gsub("🔒: ", ""))
	  else btn_newt(s_btn, s_btn.Text:gsub("🔐: ", ""))
	  end task.wait(0.05)
	end
  end local main_part = map:FindFirstChild("MainPart")
  if main_part then
    local txture = Instance.new("Texture", main_part)
	txture.Texture = "rbxassetid://2933713503"
	txture.Face = "Top"
	txture.StudsPerTileU = 40
	txture.StudsPerTileV = 40
	txture.Transparency = 0.25
	txture.Color3 = Color3.fromRGB(244, 194, 90)
	vars.stand_base_texture = txture
  end for _, v in pairs(map:GetChildren()) do
    if v and v:IsA("Folder") and v.Name:sub(1, 5):lower() ~= "trash" then
      v:ClearAllChildren()
	  btn_newt(btn, v.Name:upper()..": CLEARED")
	  task.wait(0.1)
	end
  end task.wait(0.02)
  for _, v in pairs(map:GetChildren()) do
	if v and v:IsA("Model") and v.Name:lower():match("tunnel") or v.Name:lower():match("grass") then
	  v:Destroy()
	  btn_newt(btn, v.Name:upper()..": REMOVED")
	  task.wait(0.1)
	end
  end task.wait(0.02)
  main_part.Touched:Connect(function(p_t)
    local xp_t = p_t.Parent
    if xp_t.Name:match(plr.Name) and xp_t:FindFirstChild("HumanoidRootPart") then
      if not vars.last_pos_called then vars.last_pos_called = true
	    vars.last_pos = xp_t.HumanoidRootPart.Position or nil
		task.wait(0.5) vars.last_pos_called = false
	  end
	end
  end) new_cnt("anti_void", rs.RenderStepped:Connect(function()
    local m_hrp = rcv_hrp(plr)
	if vars.anti_void_state and m_hrp and t_alive(plr) then
      local y_pos_hrp, y_pos_mp = m_hrp.Position.Y, main_part.Position.Y
	  if vars.last_pos and y_pos_hrp < y_pos_mp - 25 then
	    m_hrp.CFrame = CFrame.new(vars.last_pos + Vector3.new(0, 2, 0))
	  end
	end
  end)) main_part.CastShadow = false
  main_part.Material = Enum.Material.Plastic
  main_part.Color = Color3.fromRGB(0, 0, 0)
  main_part.Size = Vector3.new(main_part.Size.X, 2, main_part.Size.Z)
  main_part.Position = Vector3.new(main_part.Position.X, 436.5, main_part.Position.Z)
  btn_newt(btn, "Rebuilt-Map")
end)

vars.btns.sc_settings_label = ui.add_label(watever"Settings")
vars.btns.rem_debris = ui.add_button("Clear-Debris: [OFF]", function()
  local btn = vars.btns.rem_debris
  if not vars.rem_debris_enabled then
	new_cnt("no_debris", rs.Heartbeat:Connect(function()
      if vars.rem_debris_enabled and ai.fix_lags and type(ai.fix_lags) == "function" then
        ai.fix_lags()
	  end
	end))
    btn_newt(btn, "Clear-Debris: [ON]")
	btn_newtc(btn, {0, 1, 0})
  else
	exit_cnt("no_debris")
    btn_newt(btn, "Clear-Debris: [OFF]")
	btn_newtc(btn, {1, 1, 1})
  end vars.rem_debris_enabled = not vars.rem_debris_enabled
end)

vars.btns.anti_void_enabled = ui.add_button("Anti-Void: [ON]", function()
  local btn = vars.btns.anti_void_enabled
  if not vars.anti_void_state then
    btn_newt(btn, "Anti-Void: [ON]")
	btn_newtc(btn, {0, 1, 0})
  else
    btn_newt(btn, "Anti-Void: [OFF]")
	btn_newtc(btn, {1, 1, 1})
  end vars.anti_void_state = not vars.anti_void_state
end) btn_newtc(vars.btns.anti_void_enabled, {0, 1, 0})

vars.btns.cam_focus_target = ui.add_button("View-Target: [OFF]", function()
  local btn = vars.btns.cam_focus_target
  if not vars.cam_focus then
    btn_newt(btn, "View-Target: [ON]")
	btn_newtc(btn, {0, 1, 0})
  else
	btn_newt(btn, "View-Target: [OFF]")
	btn_newtc(btn, {1, 1, 1})
  end vars.cam_focus = not vars.cam_focus
end)

vars.btns.esp = ui.add_button("Esp [OFF]", function()
  local btn = vars.btns.esp
  if not vars.esp_enabled then vsn.esp("enable")
    btn_newt(btn, "Esp [ON]")
	btn_newtc(btn, {0, 1, 0})
  else vsn.esp("disable")
    btn_newt(btn, "Esp [OFF]")
	btn_newtc(btn, {1, 1, 1})
  end vars.esp_enabled = not vars.esp_enabled
end)

vars.btns.quick_st = ui.add_button("Target: [ANY]", function()
  local btn, prset = vars.btns.quick_st, "Target: [ST]"
  if not vars.st_target_dummy then ai_vars.only_dummy = true
    btn_newt(btn, prset:gsub("ST", "DUMMY"))
  else ai_vars.only_dummy = false
	btn_newt(btn, prset:gsub("ST", "ANY"))
  end vars.st_target_dummy = not vars.st_target_dummy
  ui.ntfc("Debug: ["..tostring(ai_vars.only_dummy).."]")
end)

vars.ai_speed_modified = "Normal"
vars.btns.ai_speed_modifier = ui.add_button("AI-WalkSpeed: ["..vars.ai_speed_modified.."]", function()
  local btn, prset = vars.btns.ai_speed_modifier, "AI-WalkSpeed: [mode]"
  if vars.ai_speed_modified == "Normal" then vars.ai_speed_modified = "Fast"
  elseif vars.ai_speed_modified == "Fast" then vars.ai_speed_modified = "Super Fast"
  else vars.ai_speed_modified = "Normal"
  end btn_newt(btn, prset:gsub("mode", vars.ai_speed_modified))
  ai_vars.ai_walkspeed = ({["Normal"] = 125, ["Fast"] = 250, ["Super Fast"] = 950})[vars.ai_speed_modified] or 125
end)

if vars.has_event then
  vars.event_collect_mode = "ALL"
  vars.btns.event_setting_0 = ui.add_button("🎃 Collect Mode: "..vars.event_collect_mode.." 🎃", function()
    local btn, prset = vars.btns.event_setting_0, "🎃 Collect Mode: Is_Mode 🎃"
	if vars.event_collect_mode == "ALL" then vars.event_collect_mode = "ONLY"
	else vars.event_collect_mode = "ALL"
	end btn_newt(btn, prset:gsub("Is_Mode", vars.event_collect_mode))
  end) vars.event_atk_mode = "TRASH"
  vars.btns.event_setting_1 = ui.add_button("🎃 Attack Mode: "..vars.event_atk_mode.." 🎃", function()
    local btn, prset = vars.btns.event_setting_1, "🎃 Attack Mode: Is_Mode 🎃"
	if vars.event_atk_mode == "TRASH" then vars.event_atk_mode = "FIST"
	  vars.not_always_do = true
	else vars.event_atk_mode = "TRASH"
	  vars.not_always_do = false
	end btn_newt(btn, prset:gsub("Is_Mode", vars.event_atk_mode))
  end) vars.btns.event_setting_2 = ui.add_button("🎃 Penyta Notifier: [ON] 🎃", function()
    local btn, prset = vars.btns.event_setting_2, "🎃 Penyta Notifier: [ST] 🎃"
	if not vars.penyta_ntfc then
	  btn_newt(btn, prset:gsub("ST", "ON"))
      btn_newtc(btn, {0, 1, 0})
    else
	  btn_newt(btn, prset:gsub("ST", "OFF"))
      btn_newtc(btn, {1, 1, 1})
	end vars.penyta_ntfc = not vars.penyta_ntfc
  end) btn_newtc(vars.btns.event_setting_2, {0, 1, 0})
end

vars.btns.change_base_color = ui.add_button("Base:Re-Color {244, 194, 90}", function()
  local btn, txture = vars.btns.change_base_color, vars.stand_base_texture
  if btn and txture then
    local r, g, b = math.random(1, 255), math.random(1, 255), math.random(1, 255)
	txture.Color3 = Color3.fromRGB(r, g, b)
	btn_newtc_rgb(btn, {r, g, b})
	btn_newt(btn, "Base:Re-Color {"..tostring(r)..", "..tostring(g)..", "..tostring(b).."}")
  end
end)

vars.btns.m_server_label = ui.add_label(watever"Server")
vars.btns.infos_a = ui.add_button("Total Users: "..tostring(#vars.users_count), function()
  local btn = vars.btns.infos_a
  rd_users() btn_newt(btn, "Total Users: "..tostring(#vars.users_count))
  for i = 1, #vars.users_count do print("["..tostring(i).."]: "..vars.users_count[i]) end
end)

vars.tp_waits_1 = false
vars.tp_ignores = {plr.Name, "tsb_devs01", "Ignore"}
vars.btns.friend_server = ui.add_button("Hop to Other User", function()
  local btn, f_rslt = vars.btns.friend_server, false
  if not vars.tp_waits then vars.tp_waits = true
    rd = dtb.read("Logs").Info
	ui.ntfc("Searching...")
	btn_newtc(btn, {1, 1, 0}) task.wait(0.75)
	for nme, ifo in next, rd do
      if not table.find(vars.tp_ignores, nme) then
        local valid_t = math.floor(tick() - tonumber(ifo.Execute_At)) <= 3600
		if valid_t then f_rslt = true
		  ui.ntfc("Teleporting to "..ifo.DisplayName)
		  btn_newtc(btn, {1, 1, 1}) task.wait(0.75)
		  tp_server(ifo.Server_Id:gsub(" ", "")) task.wait(0.75)
		  if vars.tp_result == Enum.TeleportResult.GameEnded then
            ui.ntfc(ifo.DisplayName.." Server has Ended.")
		  end
		  break
		else
		  btn_newt(btn, "Ignore "..ifo.DisplayName)
		  btn_newtc(btn, {1, 1, 0})
		end
	  end
	end vars.tp_waits = false
	if not f_rslt then
      ui.ntfc("Not found anyone...")
	end
  else
	if not vars.tp_waits_1 then vars.tp_waits_1 = true
      btn_newt(btn, "Waiting...")
	  btn_newtc(btn, {1, 1, 0}) task.wait(0.75)
	  vars.tp_waits_1 = false
	end
  end btn_newt(btn, "Hop to Other User")
  btn_newtc(btn, {1, 1, 1})
end)

vars.btns.low_server = ui.add_button("Hop to Lowest", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/HoangHienXScripts/Projekts/refs/heads/main/OTHERS/Hops.lua"))(vars.btns.low_server)
end)

vars.btns.ps_server = ui.add_button("Hop to Private", function()
  local btn, csh = vars.btns.ps_server, reps.Ranked:FindFirstChild"CustomServerHandler"
  if csh then local ars = {Action = "CreateServer", Tags = {}, FriendsOnly = false, IsListed = true, ServerName = plr.Name:lower():sub(1, 2).."_server_"..tostring(math.floor(tick())):sub(4, #tostring(math.floor(tick()))), Password = "lvl9999"}
	btn_newt(btn, "Created: "..ars.ServerName) task.wait(2.75)
	csh:InvokeServer(ars)
  end
end)

vars.btns.usr_info = ui.add_label(watever"Info")
vars.btns.executor_info = ui.add_button("Executor: "..idte, function() print("[Executor: "..idte.." ]") end)
vars.btns.its_best_executor = ui.add_button(({
  ["Delta"] = "Best executor for this",
  ["Xeno"] = "Is this a PC executor ?",
  ["Real"] = "I don't know abt Real tho..."
})[idte] or "Only supported mobile, Delta!", function() print("[Executor: "..idte.." ]") end)
vars.start_event_timer = false
vars.btns.event_time_left = ui.add_button("Event-Timer: [Hide]", function()
  local btn = vars.btns.event_time_left
  if not vars.start_event_timer then
    new_cnt("evt_timer", rs.Heartbeat:Connect(function()
      btn_newt(btn, "New Updates: "..format_time(1797966626 - math.floor(tick()), "", "", "", "").."")
	end))
  else exit_cnt("evt_timer")
	btn_newt(btn, "Event-Timer: [Hide]")
  end vars.start_event_timer = not vars.start_event_timer
end)

vars.btns.m_mods_label = ui.add_label(watever"Mods")
vars.btns.fun_tool = ui.add_button("Get Gun", function()
  local a = Instance.new("Tool", plr.Backpack)
  a.RequiresHandle = false
  a.Name = "Shoot Meteorite"
  a.Activated:Connect(function()
    local model, hrp = reps.Resources.Meteor.Meteorite:Clone(), rcv_hrp(plr)
	if model and hrp then
	  local pos, mpos = hrp.Position, plr:GetMouse().Hit.p
	  model.Parent = ws
	  model.Base.Anchored = false
	  model:PivotTo(CFrame.new(pos)) model:PivotTo(CFrame.new(pos, (mpos - pos).Unit * -10000))
	  model.Base.Velocity = (mpos - pos).Unit * 1000
	end dbrs:AddItem(model, 5)
  end)
end)

vars.btns.spawn_model = ui.add_button("Summon Owner", function()
  local a, b, c
  local hrp = rcv_hrp(plr)
  a, b = pcall(function() c = plrs:CreateHumanoidModelFromUserIdAsync(plrs:GetUserIdFromNameAsync("acientshadow_is")) end)
  if c and hrp then
    c.Name = "Creator"
	c.Parent = ws.Live
	c:PivotTo(hrp.CFrame)
  end
end)

vars.btns.intro_music = ui.add_button("Replay Intro-Music", function()
  local intro_sound = ui.rcv_asset("ado", "Appearance_Bgm")
  if intro_sound then
    intro_sound:Play()
  end
end)

vars.btns.web_page = ui.add_button("Future Projekts", function()
  local btn = vars.btns.web_page
  if not vars.copied.page then vars.copied.page = true
	if setclipboard then setclipboard("https://hoanghienxscripts.github.io/CustomSite/")
	  btn_newt(btn, "Copied Content")
	  btn_newtc(btn, {1, 1, 0})
	else
	  btn_newt(btn, "Unsupported")
	  btn_newtc(btn, {1, 0, 0})
	end task.wait(2) vars.copied.page = false
  end btn_newt(btn, "Future Projekts") btn_newtc(btn, {1, 1, 1})
end)

rd.Info[plr.Name] = {
  Execute_At = tostring(math.floor(tick())),
  Server_Id = tostring(game.JobId),
  Player_Total = tostring(#plrs:GetPlayers()),
  Executor = idte,
  ExecCount = rd_exec_count(),
  Dead_Server = false,
  Players = rcv_plrs(),
  Age = tonumber(plr.AccountAge) or "0", -- useless info
  DisplayName = plr.DisplayName or "NO-ONE", -- but maybe useful in some case
  --Halloween = {Candy = total_candies()}
} dtb.update("Logs", rd)

tps.TeleportInitFailed:Connect(function(...) vars.tp_result = ({...})[2] end)
is_new_user() ntfc("[TSB-Script v"..vars.version.." By HHxScripts]")
ui.rcv_asset("ado", "Appearance_Bgm").Volume = 2
ui.rcv_asset("ado", "Appearance_Bgm"):Play()

-- Temporary things --
for _, lbx in next, ui.scroll:GetChildren() do
  if lbx and lbx:IsA("TextLabel") and lbx.BackgroundColor3 then
    lbx.BackgroundColor3 = Color3.new(0, 1, 1)
    lbx.TextColor3 = Color3.new(1, 1, 1)
  end
end
