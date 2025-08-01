-- Test script for SharedPowerManager integration
-- This script tests that AutoPower and AutoSelfpass can work together without conflicts

local SharedPowerManager = require(script.Parent.SharedPowerManager)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

print("=== SharedPowerManager Test ===")

-- Test 1: Basic functionality
print("Test 1: Basic power adjustment request")
SharedPowerManager.requestPowerAdjustment(50, SharedPowerManager.RequestType.MANUAL, function(success, message)
    print("Manual adjustment result:", success, message)
end)

task.wait(2)

-- Test 2: Priority system
print("Test 2: Priority system test")
print("Starting AutoPower request (low priority)...")
SharedPowerManager.requestPowerAdjustment(60, SharedPowerManager.RequestType.AUTO_POWER, function(success, message)
    print("AutoPower result:", success, message)
end)

task.wait(0.5)

print("Starting SelfPass request (high priority) - should override AutoPower...")
SharedPowerManager.requestPowerAdjustment(75, SharedPowerManager.RequestType.SELF_PASS, function(success, message)
    print("SelfPass result:", success, message)
end)

task.wait(3)

-- Test 3: Status checking
print("Test 3: Status checking")
print("Current power:", SharedPowerManager.getCurrentPower())
print("Is adjusting:", SharedPowerManager.isAdjustingPower())
print("Current request:", SharedPowerManager.getCurrentRequest())

print("=== Test Complete ===")
print("If both scripts are loaded, they should now work together without conflicts!")
print("- AutoSelfpass (J key) has highest priority")
print("- AutoPower runs continuously with lowest priority")
print("- No more power adjustment conflicts!")