![GitHub Release](https://img.shields.io/github/v/release/akbrucke/Moonsong?color=%234E7CA1) [![Windows](https://custom-icon-badges.demolab.com/badge/Windows-0078D6?logo=windows11&logoColor=white)](#) [![Linux](https://img.shields.io/badge/Linux-FCC624?logo=linux&logoColor=black)](#)  

# Moonsong
Vocal Delay &amp; Reverb Console using JUCE Framework, vibe-coded and then refined with a human touch

## Overview & Design Philosophy
Moonsong is a dedicated vocal spatial workstation engineered to deliver lush, three-dimensional depth without clouding the lead vocal or cluttering the low-midrange of a dense mix. Rather than chaining separate dynamics, stereo wideners, delays, and reverbs across multiple insert slots, Moonsong integrates a complete vocal ambience chain inside a single focused interface.  

Incoming audio is conditioned up front by an optical-style compressor and an optional micro-detune/stereo doubling stage (Eclipse Mode) before splitting into parallel Delay and Reverb engines. Independent high-pass, low-pass, broad-bell/high-shelf EQ, and saturation modules can be toggled either Pre-FX or Post-FX for each engine, while a post-FX stereo chorus adds further dimension.  

The plugin features a Mix control, so that it can be used either as a direct insert, or as a send effect.  

## Features
Pre-FX Optical Compressor: Combines fast (60 ms) and slow (650 ms) release stages to keep
breathy vocal phrases consistent as they enter the delay and reverb engines.

Eclipse Mode: Applies 4-voice micro-pitch detuning and dimensional stereo doubling pre-FX.

Mud-Free 8-Channel FDN Reverb: Uses 4 series all-pass diffusers feeding an 8-tank Householder
feedback matrix with a built-in 135 Hz structural high-pass filter inside the tank loop to prevent low-mid
vocal buildup.

### Delay Modes & 5-Tap Panner Matrix
The central Delay module operates in standard stereo modes or morphs directly into a dedicated 5-tap
spatial panner when MULTI-TAP is engaged.
Modes included: Ping Pong, Dual Mono, Mono, and Multi-Tap.

## Screenshots
Three collapsible drawers frame the central console, keeping the main workspace clean until additional
vocal shaping is needed. Click any drawer tab to smoothly slide it open or closed. The window can be freely
resized.  

<img width="1042" height="640" alt="Moonsong" src="https://github.com/user-attachments/assets/411016ee-f6ff-400f-99dd-b95143a934f7" />
<img width="1263" height="774" alt="Moonsong2" src="https://github.com/user-attachments/assets/15337d27-53fb-4528-bcfc-6f8b5600b806" />

## Installation
Currently, Moonsong is released for Windows (VST3, CLAP) and Linux (CLAP.) Mac releases are coming soon. To grab the latest prebuilt release, head to the [releases page.](https://github.com/akbrucke/Moonsong/releases) Included with the release download is a thorough user manual and a collection of presets.

## Building from Source (Windows)  

### Prerequisites
* **Git**
* **CMake 3.22 or newer**
* **Visual Studio 2022** (Community Edition or newer) with the **Desktop development with C++** workload installed

### Build Steps

1. Clone the repository
   
2. Open a terminal in the root folder and run  
`cmake -B build -G "Visual Studio 17 2022" -A x64`  
And then compile the release build:  
`cmake --build build --config Release`

3. Locate & Install the VST3/CLAP Plugin  
The finished VST3 bundle/CLAP plugin will be located in `build\Moonsong_artefacts\Release`  
Copy `Moonsong.vst3` into your system VST3 folder so your DAW can detect it.  
On Windows, this would be: `C:\Program Files\Common Files\VST3\`  
Or, for CLAP, copy `Moonsong.clap` into `C:\Program Files\Common Files\CLAP`  

## Building from Source (macOS, Apple silicon)

### Prerequisites
* **Xcode Command Line Tools**  
* **Homebrew**  
* **CMake 3.22 or newer**  
* **Ninja**  
(Full Xcode is not required)  

### Build Steps

1. Clone the repository  

2. Open a terminal in the root folder and run  
`cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release`   
then `cmake --build build`  

3. Locate & Install the VST3/AU Plugin  
The finished VST3/AU bundles will be located in `build/Moonsong_artefacts/Release`  
Copy `Moonsong.vst3` into your system VST3 folder so your DAW can detect it.  
On macOS, this would be: `~/Library/Audio/Plug-Ins/VST3/`  
Or, for AU, copy `Moonsong.component` into `~/Library/Audio/Plug-Ins/Components/`  

## Building from Source (Linux)  

### Prerequisites  

- Moonsong requires standard C++ build tools along with X11, FreeType, ALSA, and WebKit/GTK to compile CLAP targets on Linux. The CMakeLists.txt automatically fetches JUCE and CLAP.  

### Build Steps  

1. Clone the repository  

2. Open a terminal in the root folder and run:  
`cmake -B build -DCMAKE_BUILD_TYPE=Release`  
And then compile the CLAP release target:  
`cmake --build build --config Release --target Moonsong_CLAP`  

3. Locate & Install the CLAP Plugin  
The finished CLAP binary will be located at `build/Moonsong_artefacts/Release/CLAP/Moonsong.clap`  
Copy `Moonsong.clap` into your local CLAP folder so your DAW can detect it:  
`~/.clap` 


## Changelog  
MOONSONG v1.1.6 (December 5th, 2026)  
-Added Windows CLAP build to installer, alongside VST3  
-Added Linux CLAP build  

MOONSONG v1.1.5 (November 29th, 2026)  
-Updated function of Eclipse control: it now functions as a 4-voice micro-detuning and stereo doubling effect  
-Added a preset manager  
-Minor graphical bugfixes  

MOONSONG V1.10 (November 22 2026)  
-Added a resizable window so that Multi-Tap controls can still be visible with all three drawers open  
-Changed spacing of logo and subtitle from the left edge for a cleaner look  
-Updated font rendering in preparation for cross-platform support  

MOONSONG V1.00 (November 21st, 2026)  
-Released  
