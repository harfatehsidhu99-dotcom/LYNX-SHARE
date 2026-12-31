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
        PLIST_TO_MERGE "${plist}"
        PARENT_SCOPE)
endfunction()

# What upstream's `elseif(APPLE)` block does for macOS.
# Left out, because they are AppKit code: OsClipboardFilesMac, OsKeysMac, HelperDockMac, EditorCloseMac, MotionOverlayMac
# and ReduceMotionMac (.mm). Their iPad versions come with the interface, Phase 6 of ROADMAP.md.
function(lynx_ipad_configure_app target)
    target_compile_definitions(${target} PRIVATE JUCE_PLUGINHOST_AU=1) # (AUv3 on iPadOS)
    # the system's video decoder: AVFoundation, the same on both systems
    target_sources(${target} PRIVATE src/ui/VideoMediaMac.mm)
    set_source_files_properties(src/ui/VideoMediaMac.mm PROPERTIES COMPILE_OPTIONS "-fno-objc-arc")
    foreach(framework
            UIKit QuartzCore                            # views and layers
            AVFoundation CoreMedia CoreVideo            # audio session, video
            AudioToolbox CoreAudioKit CoreFoundation    # M4A export, AUv3 windows
            UniformTypeIdentifiers)                     # Files app
        target_link_libraries(${target} PRIVATE "-framework ${framework}")
    endforeach()
    target_link_options(${target} PRIVATE "LINKER:-stack_size,0x2000000") # (upstream's 32 MB main-thread stack, risk R9)
endfunction()
