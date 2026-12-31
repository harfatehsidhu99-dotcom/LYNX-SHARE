#pragma once

// The iPad port: whether LYNX can start other programs, itself included. iPadOS refuses fork and posix_spawn to every app,
// so there juce::ChildProcess::start answers false at once (cmake/LynxPatchJuce.cmake, fix 510) and whatever used a
// program on the desktop works inside LYNX or says that it is not there. Plain C++ (no JUCE).
namespace lynx::platform
{
inline constexpr bool canStartPrograms =
#if defined(LYNX_IPAD)
    false;
#else
    true;
#endif
} // namespace lynx::platform
