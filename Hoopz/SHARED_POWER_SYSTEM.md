# Shared Power Management System

## Overview
The Shared Power Management System prevents conflicts between `AutoPower` and `AutoSelfpass` scripts when both are enabled simultaneously. Instead of fighting each other for power control, they now coordinate through a centralized system.

## How It Works

### Priority System
The system uses a priority-based approach to handle conflicting power adjustment requests:

1. **SelfPass (Priority 3)** - Highest priority
   - Triggered when pressing 'J' key
   - Always gets immediate access to power adjustment
   - Can interrupt AutoPower adjustments

2. **Manual (Priority 2)** - Medium priority
   - For any manual power adjustments
   - Can override AutoPower but not SelfPass

3. **AutoPower (Priority 1)** - Lowest priority
   - Runs continuously in background
   - Gets denied if higher priority request is active
   - Doesn't spam console with failed attempts

### Key Features

#### Conflict Prevention
- Only one script can adjust power at a time
- Higher priority requests can interrupt lower priority ones
- Cooldown system prevents rapid successive adjustments

#### Smart Coordination
- Scripts communicate through shared state
- No more duplicate key presses or conflicting adjustments
- Maintains original functionality of both scripts

#### Performance Optimized
- Minimal overhead added to existing scripts
- Efficient request queuing and processing
- Prevents infinite adjustment loops

## Technical Implementation

### SharedPowerManager Module
Located at: `d:\Script Hub\scripts\px-lite\Hoopz\SharedPowerManager`

#### Main Functions:
- `requestPowerAdjustment(targetPower, requestType, callback)` - Request power change
- `canAdjust(requestType)` - Check if adjustment is allowed
- `getCurrentPower()` - Get current power safely
- `isAdjustingPower()` - Check if adjustment in progress
- `cancelCurrentRequest(requestType)` - Cancel ongoing request

#### Request Types:
- `SharedPowerManager.RequestType.SELF_PASS`
- `SharedPowerManager.RequestType.AUTO_POWER`
- `SharedPowerManager.RequestType.MANUAL`

### Script Modifications

#### AutoSelfpass Changes:
- Removed local power adjustment function
- Now uses `SharedPowerManager.requestPowerAdjustment()` with SELF_PASS priority
- Maintains original 'J' key functionality

#### AutoPower Changes:
- Removed local key press simulation
- Now uses `SharedPowerManager.requestPowerAdjustment()` with AUTO_POWER priority
- Continues running in background but respects priority system

## Usage Examples

### Basic Usage
Both scripts work exactly as before, but now coordinate automatically:

```lua
-- AutoSelfpass: Press 'J' key
-- - Sets camera to 75° pitch
-- - Requests power adjustment to 75 (high priority)
-- - Simulates 'Z' key press

-- AutoPower: Runs continuously
-- - Monitors distance to goal
-- - Requests power adjustment based on distance (low priority)
-- - Gets denied if SelfPass is active
```

### Manual Integration
Other scripts can also use the shared system:

```lua
local SharedPowerManager = require(script.Parent.SharedPowerManager)

-- Request power adjustment
SharedPowerManager.requestPowerAdjustment(80, SharedPowerManager.RequestType.MANUAL, function(success, message)
    if success then
        print("Power adjusted successfully!")
    else
        print("Adjustment failed:", message)
    end
end)
```

## Benefits

### For Users:
- ✅ No more script conflicts
- ✅ Both scripts can be enabled simultaneously
- ✅ SelfPass always works when needed
- ✅ AutoPower continues working in background
- ✅ Improved reliability and consistency

### For Developers:
- ✅ Clean separation of concerns
- ✅ Extensible priority system
- ✅ Easy to add new power-adjusting scripts
- ✅ Built-in conflict resolution
- ✅ Performance optimized

## Troubleshooting

### Common Issues:

1. **"Request denied" messages**
   - Normal behavior when higher priority script is active
   - AutoPower requests get denied during SelfPass operations

2. **Power not adjusting**
   - Check if another script has higher priority active
   - Verify SharedPowerManager module is in correct location

3. **Scripts not loading**
   - Ensure SharedPowerManager.lua is in the Hoopz folder
   - Check that require() path is correct

### Debug Information:
Use the test script to verify system is working:
```lua
-- Run: d:\Script Hub\scripts\px-lite\Hoopz\test_shared_power.lua
```

## Compatibility
- ✅ Fully backward compatible with existing scripts
- ✅ No changes to user interface or key bindings
- ✅ Maintains all original functionality
- ✅ Works with future script additions