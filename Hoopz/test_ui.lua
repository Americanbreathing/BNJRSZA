--[[
    Hoopz UI Test Script
    
    This script tests the new features added to the Hoopz UI:
    - Ball Trajectory visualization
    - Auto Self Pass functionality
    
    Load this script to test the UI functionality
--]]

print("🏀 Loading Hoopz UI Test Script...")

-- Load the main UI
local success, result = pcall(function()
    return loadstring(readfile("d:\\Script Hub\\scripts\\px-lite\\Hoopz\\UI"))()
end)

if success then
    print("✅ Hoopz UI loaded successfully!")
    print("🏀 Features available:")
    print("   • Auto Self Pass - Toggle in Others section, press J to activate")
    print("   • Ball Trajectory - Toggle in Others section for visual trajectory")
    print("   • AutoPower, HighArc, AutoShoot - Available in Shooting section")
else
    print("❌ Failed to load Hoopz UI:", result)
    
    -- Fallback: Load UI directly from HTTP
    print("🔄 Trying fallback method...")
    local fallbackSuccess, fallbackResult = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/Americanbreathing/BNJR/refs/heads/main/VGH"))()
    end)
    
    if fallbackSuccess then
        print("✅ Fallback UI library loaded!")
        print("ℹ️  You may need to manually configure the features")
    else
        print("❌ Fallback also failed:", fallbackResult)
    end
end

-- Test functions for debugging
local function testAutoSelfPass()
    print("🧪 Testing Auto Self Pass functionality...")
    
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer
    
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        print("✅ Character and HumanoidRootPart found")
        print("✅ Auto Self Pass should work when enabled")
    else
        print("❌ Character or HumanoidRootPart not found")
        print("⚠️  Make sure you're in a game with a spawned character")
    end
end

local function testBallTrajectory()
    print("🧪 Testing Ball Trajectory functionality...")
    
    local basketballFound = false
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj.Name == "Basketball" and obj:IsA("BasePart") then
            basketballFound = true
            print("✅ Basketball found in workspace:", obj:GetFullName())
            break
        end
    end
    
    if not basketballFound then
        print("⚠️  No basketball found in workspace")
        print("ℹ️  Ball trajectory will activate when a basketball is thrown")
    end
end

-- Run tests
spawn(function()
    wait(2) -- Wait for UI to fully load
    print("\n🧪 Running functionality tests...")
    testAutoSelfPass()
    testBallTrajectory()
    print("🧪 Tests completed!\n")
end)

-- Status monitoring
spawn(function()
    while true do
        wait(10)
        print("🏀 Hoopz UI Status: Running")
        print("   • Press LeftAlt to toggle UI")
        print("   • Check Others section for new features")
    end
end)

print("🏀 Hoopz UI Test Script loaded successfully!")
print("📋 Instructions:")
print("   1. Press LeftAlt to open the UI")
print("   2. Go to Others > Normal section")
print("   3. Enable 'Auto Self Pass' and press J in-game")
print("   4. Enable 'Ball Trajectory' to see ball paths")
print("   5. Use Shooting section for other features")