# Hoopz Scripts Performance Optimization

## Overview
The three main Hoopz scripts (HighArc, AutoPower, AutoSelfpass, and BallTrajectory) have been optimized to eliminate lag issues that were causing game performance problems.

## Key Performance Issues Fixed

### 1. HighArc Script
**Issues:**
- No throttling on expensive operations
- Frequent `workspace:GetDescendants()` calls

**Fixes:**
- Added goal caching system (2-second cache duration)
- Optimized goal search to check workspace children first
- Reduced unnecessary workspace traversal

### 2. AutoPower Script
**Issues:**
- Using `RunService.RenderStepped` (runs every frame)
- Expensive goal searching every frame
- No caching mechanism

**Fixes:**
- Switched from `RenderStepped` to `Heartbeat` for better performance
- Increased update interval from 0.05s to 0.1s
- Added goal caching system (3-second cache duration)
- Optimized goal search with fallback strategy

### 3. AutoSelfpass Script
**Issues:**
- Minor inefficiencies in timing

**Fixes:**
- Reduced key press wait times from 0.003s to 0.001s
- Reduced power adjustment wait time from 0.01s to 0.005s
- Reduced max adjustments from 20 to 15

### 4. BallTrajectory Script
**Issues:**
- Most performance-intensive script
- Recursive workspace searching every update
- Creating too many trajectory parts
- Using expensive Neon material

**Fixes:**
- Added ball caching system (1-second cache duration)
- Limited search depth to 3 levels maximum
- Reduced trajectory parts with smart stepping algorithm
- Limited maximum trajectory parts to 50
- Changed material from Neon to ForceField (less intensive)
- Increased update rate from 0.1s to 0.2s
- Reduced prediction time from 5s to 3s
- Increased velocity threshold from 0.5 to 1.0
- Increased timestep from 0.05 to 0.08 for trajectory calculation

## Performance Improvements

### Caching Systems
- **Goal Caching**: Prevents repeated expensive workspace searches
- **Ball Caching**: Reduces trajectory script overhead
- **Smart Cache Invalidation**: Ensures data freshness while maintaining performance

### Reduced Update Frequencies
- **AutoPower**: 20 FPS → 10 FPS update rate
- **BallTrajectory**: 10 FPS → 5 FPS update rate
- **HighArc**: Added proper throttling

### Optimized Algorithms
- **Workspace Search**: Children first, then descendants as fallback
- **Trajectory Generation**: Fewer, larger segments instead of many small ones
- **Depth Limiting**: Prevents infinite recursion in complex workspace structures

## Expected Results
- **Significantly reduced lag** during script execution
- **Lower CPU usage** from reduced workspace traversal
- **Smoother gameplay** with maintained functionality
- **Better frame rates** especially when multiple balls are active

## Usage Notes
- All scripts maintain their original functionality
- Performance improvements are automatic
- Cache durations can be adjusted if needed
- Scripts will automatically clean up resources when disabled

## Technical Details
- Switched from frame-based to time-based updates where appropriate
- Implemented object pooling concepts for trajectory visualization
- Added proper error handling for missing objects
- Optimized memory usage through better garbage collection patterns