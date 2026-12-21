--[[ AI: Automatic Fights by HHxScripts ]]--
local ws, plrs, reps, bulls
ws = game:GetService("Workspace")
plrs = game:GetService("Players")
reps = game:GetService("ReplicatedStorage")
bulls = game:GetService("Lighting")

local plr, anim_inst_object
plr = plrs.LocalPlayer

anim_inst_object = Instance.new("Animation", ws)
anim_inst_object.Name = "CoolTP:Animation"
anim_inst_object.AnimationId = "rbxassetid://15957361339"

local vars, ignore_anims = {
  retreat_dist = 35,
  escape_dist = 60,
  ai_walkspeed = 125,
  oldest_position = Vector3.new(0, 9999, 0),
  is_low_health = false,
  only_dummy = false,
  ignore_vals = {"-1", "0", "1"}
}, {"rbxassetid://18435303746", "rbxassetid://13376962659", "rbxassetid://12684185971", "rbxassetid://13501296372", "rbxassetid://15983615423", "rbxassetid://106755459092436", "http://www.roblox.com/asset/?id=14516273501", "rbxassetid://13723174078", "rbxassetid://14701242661", "rbxassetid://14900168720", "rbxassetid://13499771836", "rbxassetid://14004235777", "rbxassetid://14299135500", "rbxassetid://16708190748", "rbxassetid://14719290328", "rbxassetid://13633468484", "rbxassetid://14516273501", "rbxassetid://18435383478", "rbxassetid://16139708727", "rbxassetid://14048285180", "rbxassetid://14705929107", "rbxassetid://17278415853", "rbxassetid://14046756619", "rbxassetid://12832505612", "rbxassetid://14967219354", "rbxassetid://13881335713", "rbxassetid://13365849295", "rbxassetid://12684390285", "rbxassetid://15146348738", "rbxassetid://15290930205", "rbxassetid://13497875049", "http://www.roblox.com/asset/?id=180436148", "rbxassetid://16571909908", "rbxassetid://96865367566704", "rbxassetid://13639700348", "rbxassetid://15520132233", "rbxassetid://16737255386", "rbxassetid://15676072469", "rbxassetid://119325239112989", "rbxassetid://15391323441", "rbxassetid://120992533725535", "rbxassetid://13083332742", "rbxassetid://17838006839", "rbxassetid://15271263467", "rbxassetid://15295895753", "rbxassetid://14351441234", "rbxassetid://12618271998", "rbxassetid://13643152947", "rbxassetid://13146710762", "rbxassetid://17838619895", "rbxassetid://7815618175", "rbxassetid://14357943487", "http://www.roblox.com/asset/?id=125750702", "rbxassetid://16515850153", "rbxassetid://13379404053", "rbxassetid://16597322398", "rbxassetid://16597912086", "rbxassetid://7807831448", "rbxassetid://14003607057", "rbxassetid://13376869471", "rbxassetid://13377153603", "rbxassetid://14357997687", "rbxassetid://13876406148", "rbxassetid://15957361339", "rbxassetid://10468665991", "rbxassetid://10466974800", "rbxassetid://12510170988", "rbxassetid://13927612951", "rbxassetid://13929182266", "rbxassetid://12342141464", "rbxassetid://13630786846", "rbxassetid://93546004428904", "rbxassetid://135104210400610", "rbxassetid://12460977270", "rbxassetid://15957376722", "rbxassetid://71448437747168", "rbxassetid://101588604872680", "rbxassetid://131820095363270", "rbxassetid://135289891173395", "rbxassetid://95034083206292", "rbxassetid://105405781808472", "rbxassetid://94638356008696", "rbxassetid://97401167464229", "rbxassetid://71317401437256", "rbxassetid://136465810903839", "rbxassetid://139070970861356", "rbxassetid://121326674097055", "rbxassetid://79527508933159", "rbxassetid://17325160621", "rbxassetid://17325254223", "rbxassetid://18445236460", "rbxassetid://17354976067"}

local characters, skill_check, module = {
  ["Bald"] = {"Normal Punch", "Consecutive Punches", "Shove", "Uppercut", "Death Counter", "Table Flip", "Serious Punch", "Omni Directional Punch"},
  ["Hunter"] = {"Flowing Water", "Lethal Whirlwind Stream", "Hunter's Grasp", "Prey's Peril", "Crushed Rock", "The Final Hunt", "Rock Splitting Fist", "Water Stream Cutting Fist"},
  ["Monster"] = {"Doom Dive", "Crowd Buster", "Hammer Heel", "Binding Cloth", "Hunter's Mark", "Great Fajin", "God Slayer", "Sky Ripping Fist", "Nuclear Fission", "Singularity", "Gamma Ray Burst"},
  ["Ninja"] = {"Flash Strike", "Whirlwind Kick", "Scatter", "Explosive Shuriken", "Twinblade Rush", "Straight On", "Carnage", "Fourfold Flashstrike"},
  ["Cyborg"] = {"Machine Gun Blows", "Ignition Burst", "Blitz Shot", "Jet Dive", "Incinerate", "Speedblitz Dropkick", "Thunder Kick", "Flamewave Cannon"},
  ["Purple"] = {"Bullet Barrage", "Vanishing Kick", "Whirlwind Drop", "Head First", "Grand Fissure", "Twin Fangs", "Earth Splitting Strike", "Last Breath"},
  ["Batter"] = {"Homerun", "Beatdown", "Grand Slam", "Foul Ball", "Savage Tornado", "Brutal Beatdown", "Strength Difference", "Death Blow"},
  ["Esper"] = {"Crushing Pull", "Windstorm Fury", "Stone Coffin", "Expulsive Push", "Cosmic Strike", "Psychic Ricochet", "Terrible Tornado", "Sky Snatcher"},
  ["Blade"] = {"Quick Slice", "Atmos Cleave", "Pinpoint Cut", "Split Second Counter", "Sunset", "Solar Cleave", "Sunrise", "Atomic Slash"},
  ["Tech"] = {"Weboom", "Plasma Cannon", "Trinity Tear", "Twin Burst", "Railgun", "Tactical Storm", "Photon Edge", "Photon Dive", "Conquest", "Missiles"},
  ["KJ"] = {"Ravage", "Swift Sweep", "Collateral Ruin", "Spiraling Storm", "Stoic Bomb", "20-20-20 Dropkick", "Five Seasons", "Unlimited Flex Works"}
}, {
  ["Normal Punch"] = true, ["Consecutive Punches"] = true, ["Shove"] = true, ["Uppercut"] = true, ["Death Counter"] = false, ["Table Flip"] = false, ["Serious Punch"] = false, ["Omni Directional Punch"] = true,
  ["Flowing Water"] = true, ["Lethal Whirlwind Stream"] = true, ["Hunter's Grasp"] = true, ["Prey's Peril"] = false, ["Crushed Rock"] = true, ["The Final Hunt"] = true, ["Rock Splitting Fist"] = true, ["Water Stream Cutting Fist"] = false,
  ["Doom Dive"] = false, ["Crowd Buster"] = false, ["Hammer Heel"] = true, ["Binding Cloth"] = true, ["Hunter's Mark"] = false, ["Great Fajin"] = false, ["God Slayer"] = true, ["Sky Ripping Fist"] = false, ["Nuclear Fission"] = true, ["Singularity"] = false, ["Gamma Ray Burst"] = false,
  ["Flash Strike"] = false, ["Whirlwind Kick"] = false, ["Scatter"] = true, ["Explosive Shuriken"] = false, ["Twinblade Rush"] = true, ["Straight On"] = false, ["Carnage"] = false, ["Fourfold Flashstrike"] = true,
  ["Machine Gun Blows"] = true, ["Ignition Burst"] = false, ["Blitz Shot"] = false, ["Jet Dive"] = false, ["Incinerate"] = true, ["Speedblitz Dropkick"] = true, ["Thunder Kick"] = true, ["Flamewave Cannon"] = false,
  ["Bullet Barrage"] = true, ["Vanishing Kick"] = false, ["Whirlwind Drop"] = true, ["Head First"] = true, ["Grand Fissure"] = false, ["Twin Fangs"] = true, ["Earth Splitting Strike"] = false, ["Last Breath"] = false,
  ["Homerun"] = true, ["Beatdown"] = false, ["Grand Slam"] = false, ["Foul Ball"] = true, ["Savage Tornado"] = true, ["Brutal Beatdown"] = false, ["Strength Difference"] = false, ["Death Blow"] = true,
  ["Crushing Pull"] = false, ["Windstorm Fury"] = false, ["Stone Coffin"] = false, ["Expulsive Push"] = false, ["Cosmic Strike"] = true, ["Psychic Ricochet"] = true, ["Terrible Tornado"] = false, ["Sky Snatcher"] = false,
  ["Quick Slice"] = false, ["Atmos Cleave"] = true, ["Pinpoint Cut"] = false, ["Split Second Counter"] = true, ["Sunset"] = false, ["Solar Cleave"] = false, ["Sunrise"] = false, ["Atomic Slash"] = true,
  ["Weboom"] = true, ["Plasma Cannon"] = false, ["Trinity Tear"] = true, ["Twin Burst"] = true, ["Railgun"] = false, ["Tactical Storm"] = true, ["Photon Edge"] = true, ["Photon Dive"] = true, ["Conquest"] = false, ["Missiles"] = false,
  ["Ravage"] = true, ["Swift Sweep"] = true, ["Collateral Ruin"] = true, ["Spiraling Storm"] = false, ["Stoic Bomb"] = true, ["20-20-20 Dropkick"] = false, ["Five Seasons"] = false, ["Unlimited Flex Works"] = true
}, {}

function _tp_farthest()
  local dts, s_dts, hrp = {}, {}, plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
  if #plrs:GetPlayers() == 1 then return end
  if hrp then local target = plr.Name
    for _, usr in pairs(plrs:GetPlayers()) do
      if usr and usr ~= plr and usr.Character and plr.Character then
        dts[usr.Name] = (usr.Character:GetBoundingBox().Position - plr.Character:GetBoundingBox().Position).magnitude
      end
    end for _, dist in next, dts do
      table.insert(s_dts, math.floor(dist))
    end table.sort(s_dts)
    for nme, dist in next, dts do
      if math.floor(dist) == s_dts[#s_dts] then
        target = nme
      end
    end hrp.CFrame = CFrame.new(ws.Live[target]:GetBoundingBox().Position + Vector3.new(0, 10, 0))
  end
end

function _is_moving(t)
  local x, out = tostring(math.floor(t.Velocity.X)), false
  if not table.find(vars.ignore_vals, x) then
    out = true
  end return out
end

function _has_dc(t)
  if not t then return false end
  local x = t.Backpack:FindFirstChild("Death Counter") or t.Backpack:FindFirstChild("Death Blow") or t.Character:FindFirstChild("Counter") or t.Character:FindFirstChild("DeathblowCounter")
  if x then _tp_farthest() return true end return false
end

function _find_plr()
  local t = {n = nil, m = math.huge, r = nil, b = math.huge}
  for _, usr in pairs(plrs:GetPlayers()) do
    if usr ~= plr and usr and usr.Character then
      local hmoid = usr and usr.Character and usr.Character:FindFirstChild("Humanoid")
      local dist = (usr.Character:GetBoundingBox().Position - plr.Character:GetBoundingBox().Position).magnitude
      if hmoid and hmoid.Health > 0 then
        if dist < t.m then
          t.m = dist
          t.n = usr
        end if hmoid.Health < t.b then
          t.b = hmoid.Health
          t.r = usr
        end
      end
    end
  end if not _has_dc(t.n) and t.r ~= nil or t.n ~= nil then
    if not vars.only_dummy then
      return t.n
    else
      if ws.Live:FindFirstChild("Weakest Dummy") then return ws.Live["Weakest Dummy"] else return plr end
    end
  else
    if ws.Live:FindFirstChild("Weakest Dummy") then return ws.Live["Weakest Dummy"] else return plr end
  end
end

function _play_anim()
  local hmoid = plr and plr.Character and plr.Character:FindFirstChild("Humanoid")
  if hmoid and hmoid.Health > 0 then
    hmoid:LoadAnimation(anim_inst_object):Play()
  end
end

function _look_at(t)
  local target_hrp = t:FindFirstChild("HumanoidRootPart")
  local hrp = plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
  if hrp and target_hrp then
    plr.Character:SetPrimaryPartCFrame(CFrame.new(hrp.Position, Vector3.new(target_hrp.Position.X, hrp.Position.Y, target_hrp.Position.Z)))
  end
end

function _tpto(usr, pos)
  local hrp = plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
  local hmoid = plr and plr.Character and plr.Character:FindFirstChild("Humanoid")
  if hrp and hmoid and hmoid.Health > 0 then
    local _old_health = hmoid.Health
    task.wait(0.2)
    if _old_health > hmoid.Health then
      hrp.CFrame = CFrame.new(pos)
      _play_anim()
    end
  end
end

function _normal_tpto(pos)
  local hrp = plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
  local hmoid = plr and plr.Character and plr.Character:FindFirstChild("Humanoid")
  if hrp and hmoid and hmoid.Health > 0 then
    hrp.Velocity = Vector3.new(0, 0, 0)
    hrp.CFrame = CFrame.new(pos.X, pos.Y, pos.Z, select(4, hrp.CFrame:components()))
  end
end

function _walkto(pos)
  local hmoid = plr and plr.Character and plr.Character:FindFirstChild("Humanoid")
  if hmoid and hmoid.Health > 0 then
    hmoid.WalkSpeed = vars.ai_walkspeed
    hmoid.WalkToPoint = pos
  end
end

function _use_ability(target_pos, name, num, is_tp_behind)
  local comm = plr and plr.Character and plr.Character:FindFirstChild("Communicate")
  local hotbar = plr.PlayerGui.Hotbar.Backpack.Hotbar
  local _bar = nil
  local _dotp = is_tp_behind or false
  vars.retreat_dist = num
  for i = 1, 13 do
    if hotbar[tostring(i)].Base.ToolName.Text == name then
      _bar = hotbar[tostring(i)].Base
      break
    end
  end if _bar and not _bar:FindFirstChild("Cooldown") then
    if plr and plr.Backpack and plr.Backpack:FindFirstChild(name) then
      if _dotp then _normal_tpto(target_pos) task.wait(0.02) end
      comm:FireServer({Goal = "Console Move", Tool = plr.Backpack:FindFirstChild(name)})
    end return "OK"
  else return "IN-CD"
  end vars.retreat_dist = 35
end

function _use_ult()
  local comm = plr and plr.Character and plr.Character:FindFirstChild("Communicate")
  local ult = tonumber(plr:GetAttribute("Ultimate")) == 100
  if comm and ult then
    comm:FireServer({Goal = "KeyPress", Key = Enum.KeyCode.G})
  end
end

function _dash(p1, p2)
  local comm = plr and plr.Character and plr.Character:FindFirstChild("Communicate")
  local is_holding_space = plr.Character:GetAttribute("HoldingSpace")
  if comm then
    comm:FireServer({Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress"})
    if not is_holding_space then
      comm:FireServer({Key = Enum.KeyCode.Space, Goal = "KeyPress"})
    end
    if (p2.Position - p1.Position).magnitude < 6.5 then
      comm:FireServer({Goal = "LeftClick", Mobile = true})
    else
      comm:FireServer({Goal = "LeftClickRelease", Mobile = true})
    end
  end
end

function module.main_init()
  local target = ws.Live:FindFirstChild(_find_plr().Name)
  local hmoid = plr and plr.Character and plr.Character:FindFirstChild("Humanoid")
  if plr and plr.Character and target and hmoid and hmoid.Health > 0 then
    local mech_on = target:FindFirstChild("Mech")
    if mech_on then
      mech_on:Destroy()
    end
  if hmoid and hmoid.Health < 10 and hmoid.Health > 0 then
    local char = plr and plr.Character or nil
    if not vars.is_low_health then vars.is_low_health = true
      if char ~= nil then
        vars.oldest_position = char:GetBoundingBox().Position
      else
        vars.oldest_position = target:GetBoundingBox().Position
      end
      _normal_tpto(Vector3.new(0, 2000000, 0))
    end
  else if vars.is_low_health and hmoid and hmoid.Health > 65 then vars.is_low_health = false
      _normal_tpto(vars.oldest_position + Vector3.new(0, 3.5, 0))
    end
    local target_hrp = target:FindFirstChild("HumanoidRootPart")
    local hrp = plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
    local anim_inst = hmoid:GetPlayingAnimationTracks()[1]
    local anim = ""
    if anim_inst ~= nil then
      anim = anim_inst.Animation.AnimationId
    end
    if target_hrp and hrp then _look_at(target)
      local distance = (target_hrp.Position - hrp.Position).magnitude
      local retreat_pos = hrp.Position + (hrp.CFrame.LookVector * -10)
      local behind_target = (target_hrp.Position + Vector3.new(0, 3.5, 0)) + (target_hrp.CFrame.LookVector * -5)
      local selected_char = tostring(plr:GetAttribute("Character"))
      if distance > 40 then _walkto(target_hrp.Position)
      else
        if distance < vars.retreat_dist and table.find(ignore_anims, anim) and _is_moving(target_hrp) then
          _walkto(retreat_pos)
        elseif distance > 10 then
          _walkto(target_hrp.Position)
        end
        if distance < 20 then
          _tpto(target, target_hrp.Position + (target_hrp.CFrame.LookVector * -vars.escape_dist))
        end _use_ult() _dash(hrp, target_hrp)
        if plr.Backpack:FindFirstChild(characters[selected_char][5]) then
          _use_ability(behind_target, characters[selected_char][5], 35, skill_check[characters[selected_char][5]])
          _use_ability(behind_target, characters[selected_char][6], 2, skill_check[characters[selected_char][6]])
          _use_ability(behind_target, characters[selected_char][7], 2, skill_check[characters[selected_char][7]])
          _use_ability(behind_target, characters[selected_char][8], 35, skill_check[characters[selected_char][8]])
        else
          _use_ability(behind_target, characters[selected_char][1], 2, skill_check[characters[selected_char][1]])
          _use_ability(behind_target, characters[selected_char][2], 2, skill_check[characters[selected_char][2]])
          _use_ability(behind_target, characters[selected_char][3], 35, skill_check[characters[selected_char][3]])
          _use_ability(behind_target, characters[selected_char][4], 35, skill_check[characters[selected_char][4]])
        end
      end return {
        enm = target, enm_distance = distance, enm_hrp = target_hrp,
        own_hrp = hrp, own_hmoid = hmoid, own_animation = anim
      }
    end
  end
  end
end

function module.fix_lags()
  local dbrs = ws:FindFirstChild("Thrown")
  local wout = bulls:FindFirstChild("Whiteout")
  if dbrs then
    dbrs:Destroy()
  else
    if wout then
      wout:Destroy()
    end
  end
end

return module, "v0.65", vars
