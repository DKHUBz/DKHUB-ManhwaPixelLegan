-- Path : ReplicatedStorage.ManhwaPixel.HudToasts
local v_u_1 = script.Parent
local v_u_2 = require(v_u_1.GameData)
local v_u_3 = require(v_u_1.Widgets).C
local v_u_4 = require(v_u_1.HudLanguage)
local v_u_5 = require(v_u_1.BattleHUD)
local v_u_6 = {}
local function v_u_10(p7, p8) -- name: valid
	-- upvalues: (copy) v_u_2
	if not p8.invite then
		return true
	end
	local v9
	if p8.invite == "party" then
		v9 = p7.raid and not p7.raid.party
		if v9 then
			v9 = p7.raid.invite
		end
	else
		v9 = p7.social
		if v9 then
			v9 = p7.social.incoming
		end
	end
	if v9 then
		if v9.expires == p8.expires and v9.expires > v_u_2.SummonNow() and (v9.sender or v9.userId) == p8.sender then
			v9 = v9.room == p8.room
		else
			v9 = false
		end
	end
	return v9
end
local function v_u_13(p11, p12) -- name: display
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_5
	p11.activeToast = p12
	p11.hudToast = p12.text
	p11.toastOverModal = not p12.wave
	p11.toast.Text = v_u_4.text(p11, p12.text)
	p11.toast.TextColor3 = p12.bad and v_u_3.red or v_u_3.cyan
	p11.toast.BackgroundTransparency = 1
	p11.toast.BorderSizePixel = 0
	v_u_5.LayoutNotice(p11)
	if p12.bad and p11.audio then
		p11.audio:Play("error")
	end
end
function v_u_6.step(p14, p15) -- name: step
	-- upvalues: (copy) v_u_10, (copy) v_u_13, (copy) v_u_5
	local v16 = p14.activeToast
	if v16 then
		local v17 = os.clock()
		local v18 = not p14.overlay and (p14.cutin and p14.cutin.Visible)
		if v18 then
			v18 = not p14.riftBattle
		end
		if v16.wave then
			if not (v18 or p14.overlay) then
				v16.elapsed = v16.elapsed + math.min(p15, 0.25)
			end
			if p14.riftBattle or (p14.toastUntil == 0 or (v16.elapsed >= 1.6 or v16.untilAt <= v17)) then
				v16 = nil
			else
				local v19 = v16.battle
				local v20 = p14.b
				if v20 then
					v20 = p14.b.id
				end
				if v19 ~= v20 then
					v16 = nil
				end
			end
		elseif v_u_10(p14, v16) then
			if not v18 then
				v16.elapsed = v16.elapsed + math.min(p15, 0.25)
				if v16.elapsed >= (#p14.toastQueue > 0 and 1.8 or 4) then
					v16 = nil
				end
			end
		else
			v16 = nil
		end
		if not v16 then
			local v21
			if #p14.toastQueue > 0 then
				v21 = table.remove(p14.toastQueue, 1)
				if not v_u_10(p14, v21) then
					continue
				end
			else
				v21 = v16
			end
			if v21 or not p14.latestWave then
				v16 = v21
			else
				v16 = p14.latestWave
				p14.latestWave = nil
				if p14.riftBattle or v17 >= v16.untilAt then
					v16 = v21
				else
					local v22 = v16.battle
					local v23 = p14.b
					if v23 then
						v23 = p14.b.id
					end
					if v22 ~= v23 then
						v16 = v21
					end
				end
			end
			if not v16 then
				p14.activeToast = nil
				p14.toastUntil = 0
				p14.toast.Visible = false
				if p14.nativeToast then
					p14.nativeToast:Destroy()
					p14.nativeToast = nil
				end
				return
			end
			v_u_13(p14, v16)
		end
		p14.toastUntil = v16.untilAt or v17 + (4 - v16.elapsed)
		local v24 = p14.toast
		local v25 = not v18
		if v25 then
			local v26 = v16.wave
			if v26 then
				v26 = p14.overlay ~= nil
			end
			v25 = not v26
		end
		v24.Visible = v25
		v_u_5.LayoutNotice(p14)
		if p14.nativeToast or p14.overlay and (not v16.wave and p14.overlay:GetAttribute("NativeCoordinates")) then
			p14:SyncNativeToast(v16)
		end
	end
end
function v_u_6.push(p27, p28, p29, p30, p31) -- name: push
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_13, (copy) v_u_6
	local v32 = p28 or "DONE"
	local v33 = not p29
	if v33 then
		v33 = v32:sub(1, 10) == "WAVE CLEAR" and true or v32:match("^BOSS CLEAR / PILE ") ~= nil
	end
	if not (v33 and p27.riftBattle) then
		if v_u_2.UD1Studio and (p27.gui and p29) then
			v32 = require(v_u_1.UD1Locale).message(p27, v32)
		end
		local v34 = p27.toastQueue
		if not v34 then
			v34 = {}
			p27.toastQueue = v34
		end
		local v35 = {
			["text"] = nil,
			["bad"] = nil,
			["elapsed"] = 0,
			["invite"] = nil,
			["text"] = v32,
			["bad"] = p29 and true or false,
			["invite"] = p30
		}
		if p31 then
			v35.expires = p31.expires
			v35.sender = p31.sender or p31.userId
			v35.room = p31.room
		end
		if v33 then
			v35.text = v32:gsub("^WAVE CLEAR / ", "")
			v35.wave = true
			local v36 = p27.b
			if v36 then
				v36 = p27.b.id
			end
			v35.battle = v36
			v35.untilAt = os.clock() + 8
			if p27.activeToast and not p27.activeToast.wave then
				p27.latestWave = v35
				return
			end
		elseif p27.activeToast and not p27.activeToast.wave then
			local v37 = p27.activeToast
			if v37 then
				if v37.text == v35.text and (v37.bad == v35.bad and (v37.invite == v35.invite and (v37.expires == v35.expires and v37.sender == v35.sender))) then
					v37 = v37.room == v35.room
				else
					v37 = false
				end
			end
			if v37 then
				return
			else
				for _, v39 in ipairs(v34) do
					if v39 then
						local v39
						if v39.text == v35.text and (v39.bad == v35.bad and (v39.invite == v35.invite and (v39.expires == v35.expires and v39.sender == v35.sender))) then
							v39 = v39.room == v35.room
						else
							v39 = false
						end
					end
					if not v39 then
						continue
					end
					return
				end
				if #v34 >= 8 then
					local v40 = nil
					for v41, v42 in ipairs(v34) do
						if v42.invite or v42.bad then
							continue
						end
						v40 = v41
					end
					if not (v40 or (p29 or p30)) then
						return
					end
					table.remove(v34, v40 or 1)
				end
				if p30 then
					table.insert(v34, 1, v35)
				else
					table.insert(v34, v35)
				end
			end
		end
		v_u_13(p27, v35)
		if v33 then
			p27.toastUntil = v35.untilAt
		end
		v_u_6.step(p27, 0)
	end
end
return v_u_6