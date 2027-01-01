-- Path : ReplicatedStorage.ManhwaPixel.OnboardingView
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.GameData)
local v_u_3 = v_u_1.C
local v_u_4 = require(script.Parent.MenuKit)
local v_u_5 = Enum.TextXAlignment.Center
return {
	["Attach"] = function(p6) -- name: Attach
		-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_3, (copy) v_u_2, (copy) v_u_5
		function p6.Onboarding(p_u_7) -- name: Onboarding
			-- upvalues: (ref) v_u_4, (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_5
			local v_u_8 = p_u_7.p
			if v_u_8 and (v_u_8.onboarding and not v_u_8.onboarding.done) then
				local v9 = v_u_4.Page(p_u_7, "FIRST TEAM", 960, 529)
				p_u_7.modalPage = "onboarding"
				v9.Close.Visible = false
				local v10 = v_u_1.Frame(v9, "StarterPreview", 25, 57, 910, 206, v_u_3.bg)
				if v_u_8.onboarding.rolled then
					for v11, v12 in ipairs(v_u_8.teams[1]) do
						local v13 = v_u_4.Panel(v10, "Starter_" .. v11, 12 + (v11 - 1) * 224, 9, 214, 185, v_u_3.cyan)
						v_u_4.EnterArt(v_u_1.Portrait(v13, v12, 40, 9, 134, false), 0, 10)
						v_u_4.Text(v13, "Name", v_u_2.Heroes[v12].name, 9, 144, 196, 34, 18, v_u_3.silver, v_u_5)
					end
				else
					require(script.Parent.ImageStream).Starter(p_u_7.overlay)
					v_u_4.EnterArt(v_u_1.Icon(v10, v_u_2.Assets.Icons, 7, 367, 12, 176), 0, 10)
					v_u_1.Gem(v10, false, 70, 42, 66)
					v_u_4.Text(v10, "Currency", "3,000", 149, 51, 175, 60, 32, v_u_3.cyan, v_u_5)
					v_u_4.Text(v10, "Keep", "KEEP YOUR GEMS", 28, 123, 316, 48, 21, v_u_3.silver, v_u_5)
					v_u_1.Icon(v10, v_u_2.Assets.Icons, 1, 603, 42, 69)
					v_u_4.Text(v10, "TeamSize", "x4", 700, 51, 120, 60, 35, v_u_3.gold, v_u_5)
					v_u_4.Text(v10, "TeamReady", "UNIQUE HUNTERS", 565, 123, 317, 48, 21, v_u_3.silver, v_u_5)
				end
				v_u_4.Text(v9, "StarterTitle", v_u_8.onboarding.rolled and "YOUR TEAM IS READY" or "YOUR FIRST 10 SUMMONS ARE FREE", 25, 276, 910, 49, 28, v_u_3.gold, v_u_5)
				v_u_4.Text(v9, "StarterInfo", v_u_8.onboarding.rolled and "Your first four hunters are equipped.\nStart your adventure to collect 500 gems." or "At least one Epic or higher is guaranteed.", 36, 331, 888, 77, 22, v_u_3.silver, v_u_5)
				v_u_4.Button(v9, "StarterAction", v_u_8.onboarding.rolled and "BEGIN ADVENTURE / +500 GEMS" or "FREE FIRST x10", 74, 426, 812, 74, function()
					-- upvalues: (copy) v_u_8, (copy) p_u_7
					if v_u_8.onboarding.rolled then
						p_u_7:Request("StarterComplete", {}, function()
							-- upvalues: (ref) p_u_7
							p_u_7:Close()
						end)
					else
						p_u_7:Request("StarterSummon")
					end
				end, v_u_3.green, 26)
			end
		end
	end
}