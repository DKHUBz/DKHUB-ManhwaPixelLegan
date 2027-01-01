-- ============================================================
-- DKHUB ManhwaPixel Auto -- loadstring
-- Repo: https://github.com/DKHUBz/DKHUB-ManhwaPixelLegan
--
-- วิธีรัน (วางใน executor ฝั่ง client แล้ว execute):
--   loadstring(game:HttpGet("https://raw.githubusercontent.com/DKHUBz/DKHUB-ManhwaPixelLegan/main/loadstring.lua"))()
--
-- วิธีใช้หลังรัน:
--   MORE > AUTO FARM            (เมนูในเกม)
--   _DKAutoHub:OpenAutoHub("Farm")    เปิดหน้า Auto Farm
--   _DKAutoHub:OpenAutoHub("Event")   เปิดหน้า Auto Event
--
-- หลักการ: ใช้โมดูลในเกมจริง (ReplicatedStorage.ManhwaPixel)
-- ไม่สร้าง reward ฝั่ง client และไม่ข้ามการตรวจของ server
-- ============================================================

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local RAW_BASE = "https://raw.githubusercontent.com/DKHUBz/DKHUB-ManhwaPixelLegan/main/src/ReplicatedStorage/ManhwaPixel/"

local function dkEnv()
	if getgenv then
		return getgenv()
	end
	return _G
end

local function storeClient(client)
	local env = dkEnv()
	if type(env) == "table" then
		env._DKAutoHub = client
	end
	_G._DKAutoHub = client
	if shared then
		shared._DKAutoHub = client
	end
end

-- รอโฟลเดอร์โมดูลของเกม
local ManhwaPixel = ReplicatedStorage:WaitForChild("ManhwaPixel", 30)
if not ManhwaPixel then
	error("[DKAuto] ไม่พบ ReplicatedStorage.ManhwaPixel -- เข้าเกม ManhwaPixel ให้เรียบร้อยก่อนรันสคริปต์")
end

local function tryRequire(name)
	local inst = ManhwaPixel:FindFirstChild(name)
	if not inst then
		return nil
	end
	local ok, mod = pcall(require, inst)
	if not ok then
		warn("[DKAuto] require " .. name .. " ไม่สำเร็จ: " .. tostring(mod))
		return nil
	end
	return mod
end

local GameClient = tryRequire("GameClient")
if type(GameClient) ~= "table" then
	error("[DKAuto] require GameClient ไม่สำเร็จ")
end

local function attachAuto(UtilityMenus, AutoLoader)
	if UtilityMenus and type(UtilityMenus.Attach) == "function" then
		local ok, err = pcall(UtilityMenus.Attach, GameClient)
		if not ok then
			warn("[DKAuto] UtilityMenus.Attach ไม่สำเร็จ: " .. tostring(err))
		else
			GameClient.OpenAutoHub = function(self, category)
				if type(self) ~= "table" or type(self.AutoHub) ~= "function" then
					return false
				end
				self:AutoHub(category == "Event" and "Event" or "Farm")
				return true
			end
			return true
		end
	end
	if AutoLoader and type(AutoLoader.Attach) == "function" then
		local ok, res = pcall(AutoLoader.Attach, GameClient)
		if ok and res then
			return true
		end
		warn("[DKAuto] AutoLoader.Attach ไม่สำเร็จ: " .. tostring(res))
	end
	return false
end

-- 1) ลองใช้โมดูลในเกมก่อน (script.Parent ถูกต้องตามธรรมชาติของ ModuleScript)
local attached = attachAuto(tryRequire("UtilityMenus"), tryRequire("AutoLoader"))

-- 2) ถ้าเวอร์ชันในเกมยังไม่มี AutoHub ให้โหลด UtilityMenus/AutoLoader จาก repo
--    โดยจำลอง script.Parent ให้ชี้โฟลเดอร์ ManhwaPixel ในเกม
if type(GameClient.AutoHub) ~= "function" then
	local function loadRepoModule(name)
		local url = RAW_BASE .. name .. ".lua"
		local okHttp, src = pcall(function()
			return game:HttpGet(url)
		end)
		if not okHttp or type(src) ~= "string" or src == "" then
			error("[DKAuto] HttpGet ไม่สำเร็จ: " .. url .. " :: " .. tostring(src))
		end
		local loader = loadstring or load
		if not loader then
			error("[DKAuto] executor นี้ไม่มี loadstring/load")
		end
		local fn, err = loader(src, "@" .. name)
		if not fn then
			error("[DKAuto] loadstring " .. name .. " ไม่สำเร็จ: " .. tostring(err))
		end
		if setfenv then
			local env = setmetatable({ script = { Parent = ManhwaPixel } }, { __index = dkEnv() })
			setfenv(fn, env)
		end
		local ok, out = pcall(fn)
		if not ok then
			error("[DKAuto] รันโมดูล " .. name .. " ไม่สำเร็จ: " .. tostring(out))
		end
		return out
	end

	local repoUtilityMenus = loadRepoModule("UtilityMenus")
	local repoAutoLoader = loadRepoModule("AutoLoader")
	attached = attachAuto(repoUtilityMenus, repoAutoLoader)
end

if not attached and type(GameClient.AutoHub) ~= "function" then
	error("[DKAuto] ผูก AutoHub เข้า GameClient ไม่สำเร็จ")
end

-- หา instance ที่เกม Start ไว้แล้ว (metatable ของ instance คือ class table ของ GameClient)
local function findRunningInstance()
	local env = dkEnv()
	if type(env) == "table" and env._DKAutoHub and type(env._DKAutoHub) == "table" then
		return env._DKAutoHub
	end
	if type(_G._DKAutoHub) == "table" then
		return _G._DKAutoHub
	end
	if shared and type(shared._DKAutoHub) == "table" then
		return shared._DKAutoHub
	end
	if getgc then
		local ok, gc = pcall(getgc, true)
		if ok and type(gc) == "table" then
			local fallback = nil
			for _, value in ipairs(gc) do
				if type(value) == "table" then
					local okMt, mt = pcall(getmetatable, value)
					if okMt and mt == GameClient then
						if value.p and value.gui then
							return value
						elseif value.gui then
							fallback = value
						end
					end
				end
			end
			if fallback then
				return fallback
			end
		end
	end
	return nil
end

local client = findRunningInstance()
if not client then
	-- เกมยังไม่ได้ Start UI (หรือหา instance ไม่เจอ): สตาร์ตแบบเดียวกับ bootstrap ของเกม
	-- Mount จะลบ ScreenGui ManhwaPixel เก่าใน PlayerGui แล้วสร้างใหม่
	warn("[DKAuto] ไม่พบ instance ที่รันอยู่ -- กำลังสั่ง GameClient.Start(PlayerGui)")
	local ok, res = pcall(function()
		return GameClient.Start(PlayerGui)
	end)
	if not ok then
		error("[DKAuto] GameClient.Start ไม่สำเร็จ: " .. tostring(res) .. " -- ลองรันซ้ำหลังโหลดเข้าเกมเสร็จ หรือใช้ executor ที่มี getgc")
	end
	client = res
end

storeClient(client)
print("[DKAuto] loaded OK -- MORE > AUTO FARM หรือ _DKAutoHub:OpenAutoHub('Farm') / ('Event')")

-- เปิดหน้า AUTO FARM ให้ทันทีเมื่อ profile (client.p) พร้อม
task.defer(function()
	for _ = 1, 120 do
		if client.p and type(client.AutoHub) == "function" then
			local ok, err = pcall(function()
				client:AutoHub("Farm")
			end)
			if ok then
				print("[DKAuto] เปิด AUTO FARM แล้ว")
			else
				warn("[DKAuto] เปิด AutoHub ไม่สำเร็จ: " .. tostring(err))
			end
			return
		end
		task.wait(0.5)
	end
	warn("[DKAuto] profile ยังไม่พร้อม -- พอโหลดเสร็จพิมพ์ _DKAutoHub:OpenAutoHub('Farm')")
end)

-- ===== เพิ่ม UI Auto Farm แบบเต็ม (DKHUB-UI) =====
-- โหลดหน้าต่าง DKHUB ที่มีแท็บ Auto Farm / Automation / Setting
-- เปิด/ย่อ/ขยาย/ปิดได้จากปุ่มมุมขวาบนของหน้าต่าง
task.spawn(function()
local ok, err = pcall(function()
local src = game:HttpGet("https://raw.githubusercontent.com/DKHUBz/DKHUB-UI/main/AutoFarm.lua")
local fn, loadErr = (loadstring or load)(src, "@DKAutoFarm")
if not fn then
error("loadstring AutoFarm failed: " .. tostring(loadErr))
end
fn()
end)
if ok then
print("[DKAuto] AutoFarm UI loaded (DKHUB-UI)")
else
warn("[DKAuto] AutoFarm UI load failed: " .. tostring(err))
end
end)
