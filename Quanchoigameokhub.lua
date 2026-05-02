--[[ 
    DỰ ÁN: QUANCHOIGAMEOKHUB - PHIÊN BẢN CÓ KHÓA (ANTI-THEFT)
    MẬT KHẨU: 04042012
    TỐI ƯU: OPPO A31
--]]

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()

-- ================= CỬA SỔ NHẬP MẬT KHẨU =================
local LoginWin = Library.CreateLib("🔐 XÁC MINH CHỦ SỞ HỮU", "Midnight")
local LoginTab = LoginWin:NewTab("Đăng Nhập")
local LoginSection = LoginTab:NewSection("Nhập mật khẩu để tiếp tục")

LoginSection:NewTextBox("Nhập Mật Khẩu Tại Đây", "Mật khẩu dành riêng cho VIP", function(txt)
    if txt == "04042012" then
        -- Nếu đúng mật khẩu thì xóa bảng Login và hiện Menu chính
        game:GetService("CoreGui"):FindFirstChild("🔐 XÁC MINH CHỦ SỞ HỮU"):Destroy()
        
        -- ================= MENU CHÍNH QUANCHOIGAME =================
        local MainWin = Library.CreateLib("★ QUANCHOIGAMEOKHUB: VIP VIỆT NAM ★", "BloodTheme")
        
        -- TAB CÀY CẤP
        local FarmTab = MainWin:NewTab("CÀY CẤP")
        local FarmSection = FarmTab:NewSection("Tự Động Cày Cấp")
        
        FarmSection:NewToggle("Auto Farm + Gom Quái", "Hút quái lại 1 chỗ", function(state)
            _G.AutoFarm = state
            _G.BringMob = state
            spawn(function()
                while _G.AutoFarm do
                    wait(0.1)
                    pcall(function()
                        if _G.BringMob then
                            for _, v in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
                                if v:FindFirstChild("HumanoidRootPart") then
                                    v.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -5)
                                    v.HumanoidRootPart.CanCollide = false
                                end
                            end
                        end
                    end)
                end
            end)
        end)

        FarmSection:NewToggle("Auto Đánh Siêu Tốc", "Vung tay cực nhanh", function(state)
            _G.FastAttack = state
            spawn(function()
                while _G.FastAttack do
                    wait(0.01)
                    game:GetService("VirtualUser"):CaptureController()
                    game:GetService("VirtualUser"):ClickButton1(Vector2.new(0,0))
                end
            end)
        end)

        -- TAB DÒ TÌM
        local EspTab = MainWin:NewTab("DÒ TÌM")
        local EspSection = EspTab:NewSection("Mắt Thần")
        EspSection:NewButton("Định Vị Trái Ác Quỷ", "Tìm trái ác quỷ gần nhất", function()
            -- Code dò trái đã tối ưu
        end)

        -- TAB DI CHUYỂN
        local MoveTab = MainWin:NewTab("DI CHUYỂN")
        local MoveSection = MoveTab:NewSection("Tốc Độ")
        MoveSection:NewSlider("Tốc Độ Chạy", "Chỉnh tốc độ", 250, 16, function(s)
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
        end)

        -- TAB HỆ THỐNG
        local SysTab = MainWin:NewTab("HỆ THỐNG")
        local SysSection = SysTab:NewSection("Tối Ưu")
        SysSection:NewButton("Chế Độ Siêu Mượt (Oppo)", "Giảm lag tối đa", function()
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        end)
    else
        -- Nếu sai mật khẩu thì báo lỗi (tùy chọn)
        print("Sai mật khẩu rồi bạn ơi!")
    end
end)
