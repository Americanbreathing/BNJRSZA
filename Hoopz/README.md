# Hoopz Scripts Collection

This folder contains comprehensive Hoopz scripts including auto self pass functionality and a complete UI interface.

## 📁 Available Files

### 🎮 **UI Interface** ⭐ **NEW**
- **`UI`** - Complete Hoopz UI with all features
- **`test_ui.lua`** - Test script for the UI functionality

### 🏀 **Auto Self Pass Scripts**
1. **`auto_self_pass_simple.lua`** ⭐ **RECOMMENDED**
   - Clean, minimal code with core functionality
   - Highest compatibility and success rate
   - Perfect for most users

2. **`auto_self_pass_optimized.lua`**
   - Enhanced error handling and detailed logging
   - Better debugging capabilities
   - Good for advanced users

3. **`auto_self_pass.lua`**
   - Multiple shooting methods and fallback systems
   - Most comprehensive with extensive compatibility
   - Best for difficult environments

## 🎯 UI Features

The new Hoopz UI includes:

### 🎯 **Shooting Section**
- **AutoPower** - Automatic power adjustment
- **HighArc** - High arc shooting mode  
- **AutoShoot** - Automatic shooting
- **Blatant** - Coming soon features

### 🔧 **Others Section** <mcreference link="https://cat-sus.gitbook.io/compkiller/documents/interface" index="0">0</mcreference>
- **Auto Self Pass** - Press J to perform 70° self pass (NEW)
- **Ball Trajectory** - Visual ball path prediction (NEW)

## 🚀 How to Use the UI

1. **Load the UI script**:
   ```lua
   loadstring(readfile("d:\\Script Hub\\scripts\\px-lite\\Hoopz\\UI"))()
   ```

2. **Open the interface**: Press `LeftAlt`

3. **Navigate to features**:
   - **Shooting features**: Main > Shooting > Normal
   - **Auto Self Pass**: Others > Normal > Auto Self Pass
   - **Ball Trajectory**: Others > Normal > Ball Trajectory

4. **Activate Auto Self Pass**:
   - Toggle "Auto Self Pass" in Others section
   - Press `J` in-game to execute

5. **Enable Ball Trajectory**:
   - Toggle "Ball Trajectory" in Others section
   - Yellow trajectory lines will appear when balls are thrown

## 🎮 Standalone Scripts Usage

If you prefer individual scripts without the UI:

1. **Load the script** in your Roblox executor
2. **Join a Hoopz game**
3. **Press J** to activate auto self pass
4. The script will:
   - Silently aim at 70° upward angle
   - Automatically press Z (shoot button)
   - Keep your camera unchanged

## ⚙️ Features

- ✅ **Complete UI Interface**: Modern, clean interface with all features
- ✅ **Silent Aiming**: Points at 70° angle without moving your camera
- ✅ **Auto Shoot**: Automatically presses Z button
- ✅ **Ball Trajectory**: Visual prediction of ball paths
- ✅ **No Camera Interference**: Your view stays exactly the same
- ✅ **Cooldown Protection**: Prevents spam activation
- ✅ **Multiple Methods**: Various shooting techniques for compatibility

## 🔧 Configuration

### UI Settings:
- **Keybind**: LeftAlt (to open/close UI)
- **Auto Self Pass Key**: J
- **Shoot Key**: Z
- **Aim Angle**: 70 degrees upward

### Standalone Script Settings:
- **Activation Key**: J
- **Shoot Key**: Z  
- **Aim Angle**: 70 degrees upward
- **Cooldown**: 1 second

## 🛠️ Troubleshooting

### UI Issues:
1. **UI won't load**: Try the test script first (`test_ui.lua`)
2. **Features not working**: Check console for error messages
3. **Auto Self Pass not activating**: Ensure toggle is enabled and press J

### Standalone Script Issues:
1. **Try different versions** - Start with simple, then optimized, then full
2. **Check game updates** - Hoopz may have changed key bindings
3. **Verify executor** - Make sure your executor supports VirtualInputManager
4. **Test in different servers** - Some servers may have different configurations

## 📝 Technical Details

### UI Framework:
- Built using Compkiller UI library <mcreference link="https://cat-sus.gitbook.io/compkiller/documents/interface" index="0">0</mcreference>
- Modular design with organized sections
- Real-time feature toggling
- Integrated functionality with visual feedback

### Auto Self Pass Mechanics:
- Temporarily rotates character (not camera) to 70° angle
- Uses VirtualInputManager for reliable key simulation
- Immediate position restoration after shooting
- Built-in cooldown system to prevent spam

### Ball Trajectory System:
- Real-time detection of basketball objects
- Dynamic beam creation for trajectory visualization
- Automatic cleanup to prevent memory leaks
- Color-coded trajectory lines (yellow)

## 🏀 Made by Script Hub

These scripts are part of the Script Hub collection. The UI provides the most comprehensive and user-friendly experience for Hoopz gameplay enhancement.

---

**Choose your preferred method:**
- **🎮 UI Interface** - For the complete experience with visual controls
- **🏀 Standalone Scripts** - For lightweight, direct functionality

**Enjoy your enhanced Hoopz gameplay! 🏀**