cmake_minimum_required(VERSION 3.22)
project(Moonsong VERSION 1.1.5)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_COLOR_DIAGNOSTICS ON)

include(FetchContent)
FetchContent_Declare(
    JUCE
    GIT_REPOSITORY https://github.com/juce-framework/JUCE.git
    GIT_TAG        9.0.5
    GIT_SHALLOW    TRUE
)

include(FetchContent)
FetchContent_Declare(
    clap_juce_extensions
    GIT_REPOSITORY https://github.com/free-audio/clap-juce-extensions.git
    GIT_TAG        main
    GIT_SHALLOW    TRUE
)

FetchContent_MakeAvailable(JUCE clap_juce_extensions)

if(WIN32)
    set(MOONSONG_JUCE_FORMATS VST3 STANDALONE)
    set(MOONSONG_BUILD_CLAP TRUE)
elseif(APPLE)
    set(MOONSONG_JUCE_FORMATS VST3 AU)
    set(MOONSONG_BUILD_CLAP FALSE)
else() # Linux
    set(MOONSONG_JUCE_FORMATS "")
    set(MOONSONG_BUILD_CLAP TRUE)
endif()

juce_add_plugin(Moonsong
    COMPANY_NAME "Hanging Puppet Audio"
    VST3_CATEGORIES Fx Delay Reverb
    BUNDLE_ID "com.hangingpuppetaudio.moonsong"
    IS_SYNTH FALSE
    NEEDS_MIDI_INPUT FALSE
    NEEDS_MIDI_OUTPUT FALSE
    IS_MIDI_EFFECT FALSE
    EDITOR_WANTS_KEYBOARD_FOCUS FALSE
    COPY_PLUGIN_AFTER_BUILD FALSE
    PLUGIN_MANUFACTURER_CODE HpAu
    PLUGIN_CODE Mnsg
    FORMATS ${MOONSONG_JUCE_FORMATS}
    PRODUCT_NAME "Moonsong"
)

juce_add_binary_data(PluginAssets
    SOURCES
        Resources/EBGaramond.ttf
        Resources/Inter.ttf
)

target_sources(Moonsong PRIVATE
    PresetManager.h
    PluginProcessor.h
    PluginProcessor.cpp
    PluginEditor.h
    PluginEditor.cpp
)

target_compile_definitions(Moonsong PUBLIC
    JUCE_WEB_BROWSER=0
    JUCE_USE_CURL=0
    JUCE_VST3_CAN_REPLACE_VST2=0
)

target_link_libraries(Moonsong PRIVATE
    PluginAssets
    juce::juce_audio_utils
    juce::juce_dsp
PUBLIC
    juce::juce_recommended_config_flags
    juce::juce_recommended_lto_flags
    juce::juce_recommended_warning_flags
)

clap_juce_extensions_plugin(
    TARGET Moonsong
    CLAP_ID "com.hangingpuppetaudio.moonsong"
    CLAP_FEATURES audio-effect delay reverb
)
