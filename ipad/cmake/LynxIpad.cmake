# The iPad half of the root CMakeLists.txt, which includes this file when CMAKE_SYSTEM_NAME is iOS and then asks
# LYNX_IPAD at the few places where the iPad differs. Everything that can stay out of upstream's file is here.

set(LYNX_IPAD ON)
# For the sources: `#if LYNX_IPAD`. (JUCE_IOS exists only where JUCE is included; lynx_core has no JUCE.)
add_compile_definitions(LYNX_IPAD=1)

# juce_add_gui_app's extra arguments. They follow upstream's macOS ones, and the last value of a keyword counts.
# ipad/config/Info-iPad.plist is the only place for the bundle's settings; the document types stay upstream's
# (cmake/LynxFileTypes.cmake).
function(lynx_ipad_app_args out document_types)
    set(file "${CMAKE_CURRENT_FUNCTION_LIST_DIR}/../config/Info-iPad.plist")
    set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS "${file}")
    file(READ "${file}" plist)
    string(REGEX REPLACE "^.*<plist" "<plist" plist "${plist}") # (JUCE writes the XML header itself)
    string(REGEX REPLACE "[\r\n\t]+" "" plist "${plist}")
    string(REPLACE "</dict></plist>" "${document_types}</dict></plist>" plist "${plist}")
    if(NOT plist MATCHES "<key>CFBundleIdentifier</key><string>([^<]+)</string>")
        message(FATAL_ERROR "${file} has no CFBundleIdentifier")
    endif()
    set(${out}
        BUNDLE_ID "${CMAKE_MATCH_1}"
        TARGETED_DEVICE_FAMILY "2"
        LAUNCH_STORYBOARD_FILE "${CMAKE_CURRENT_FUNCTION_LIST_DIR}/../resources/LaunchScreen.storyboard"
        CUSTOM_XCASSETS_FOLDER "${CMAKE_CURRENT_FUNCTION_LIST_DIR}/../resources/Images.xcassets"
        PLIST_TO_MERGE "${plist}"
        PARENT_SCOPE)
endfunction()

# The test files among upstream's app sources. Only src/Main.cpp's command-line modes call them, and an app has no command
# line (LYNX_COMMAND_LINE_MODES there): 22,000 lines less to compile. A new one from upstream does no harm until it is listed.
function(lynx_ipad_app_sources list)
    set(sources ${${list}})
    list(REMOVE_ITEM sources
        src/engine/AraTest.cpp src/engine/Bridge32Test.cpp src/engine/ClapTeardownTest.cpp
        src/engine/Determinism190poTest.cpp src/engine/DeviceChangeTest.cpp src/engine/Export397Test.cpp
        src/engine/ExportParityTest.cpp src/engine/HostingTests.cpp src/engine/InsertRecord190ubTest.cpp
        src/engine/LiveTest.cpp src/engine/LoopGuard191mTest.cpp src/engine/MidiHotplugTest.cpp
        src/engine/MidiOutPortTest.cpp src/engine/MidiRec191nTest.cpp src/engine/Modulators190oxTest.cpp
        src/engine/Morphine399Test.cpp src/engine/PadRecordTest.cpp src/engine/RecoveryTest.cpp
        src/engine/RenderAgainTest.cpp src/engine/SamplerPitch190udTest.cpp src/engine/SampleZeroTest.cpp
        src/engine/ShareMemoryTest.cpp src/engine/ShortExportTest.cpp src/engine/TempoStretch190unTest.cpp
        src/engine/UnicodePath190viTest.cpp src/engine/AuditW6.cpp src/engine/AuditW6F.cpp src/engine/AuditW6I.cpp
        src/engine/AuditW6J.cpp src/engine/AuditW6L.cpp src/engine/LiveSoak.cpp src/ui/PluginKeysTest.cpp
        src/ui/ZOrder191Test.cpp src/ui/DockPaintCheck.cpp src/ui/DrumRackShot.cpp)
    set(${list} ${sources} PARENT_SCOPE)
endfunction()

# What upstream's `elseif(APPLE)` block does for macOS.
# Left out, because they are AppKit code: OsKeysMac, HelperDockMac, EditorCloseMac and MotionOverlayMac (.mm): UIKit has no
# such thing.
function(lynx_ipad_configure_app target)
    target_compile_definitions(${target} PRIVATE JUCE_PLUGINHOST_AU=1) # (AUv3 on iPadOS)
    # the system's video decoder: AVFoundation, the same on both systems
    target_sources(${target} PRIVATE src/ui/VideoMediaMac.mm)
    set_source_files_properties(src/ui/VideoMediaMac.mm PROPERTIES COMPILE_OPTIONS "-fno-objc-arc")
    # UIKit versions of OsClipboardFilesMac.mm and ReduceMotionMac.mm
    target_sources(${target} PRIVATE src/ui/IpadSoundReport.cpp)
    foreach(source src/platform/OsClipboardFilesIos.mm src/platform/ReduceMotionIos.mm src/platform/SoundSessionIos.mm)
        target_sources(${target} PRIVATE ${source})
        set_source_files_properties(${source} PROPERTIES COMPILE_OPTIONS "-fno-objc-arc")
    endforeach()
    target_compile_definitions(${target} PRIVATE JUCE_CONTENT_SHARING=1) # share sheet (ui/ExternalDrag.cpp)
    foreach(framework
            UIKit QuartzCore                            # views and layers
            AVFoundation CoreMedia CoreVideo            # audio session, video
            AudioToolbox CoreAudioKit CoreFoundation    # M4A export, AUv3 windows
            UniformTypeIdentifiers)                     # Files app
        target_link_libraries(${target} PRIVATE "-framework ${framework}")
    endforeach()
    # Upstream's 32 MB main-thread stack (risk R9): an iPadOS app gets 1 MB, macOS 8 MB. The linker takes the option for every
    # arm64 program (at most 512 MB) and the kernel reads it from LC_MAIN on every system. Reserved address space only
    target_link_options(${target} PRIVATE "LINKER:-stack_size,0x2000000")
    target_link_options(${target} PRIVATE "LINKER:-dead_strip") # (static initialisers and Objective-C classes stay)
endfunction()
