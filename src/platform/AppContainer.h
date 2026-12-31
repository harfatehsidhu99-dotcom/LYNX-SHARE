#pragma once

// The iPad port: an app's files live in a container folder whose name is a UUID, and iPadOS may give the app another one
// when it is updated or installed again (the files move along):
//   /var/mobile/Containers/Data/Application/<UUID>/Documents/LYNX/kick.wav
// A project that names a sample by its full path would lose it then. Plain C++ (no JUCE); checked below at compile time.

#include <string_view>

namespace lynx::platform
{
// What follows the container's folder in a stored path ("Documents/LYNX/kick.wav"), whichever container it was; empty
// when the path is not in an app's data container.
constexpr std::string_view insideAppContainer (std::string_view path) noexcept
{
    constexpr std::string_view link = "/private", containers = "/var/mobile/Containers/Data/Application/";
    if (path.substr (0, link.size()) == link)
        path.remove_prefix (link.size()); // (/var is a link to /private/var: both spellings are in use)
    if (path.substr (0, containers.size()) != containers)
        return {};
    path.remove_prefix (containers.size());
    constexpr std::size_t uuidLength = 36;
    if (path.size() <= uuidLength + 1 || path.find ('/') != uuidLength)
        return {};
    return path.substr (uuidLength + 1);
}

static_assert (insideAppContainer ("/var/mobile/Containers/Data/Application/01234567-89AB-CDEF-0123-456789ABCDEF/Documents/LYNX/a b.wav") == "Documents/LYNX/a b.wav");
static_assert (insideAppContainer ("/private/var/mobile/Containers/Data/Application/01234567-89AB-CDEF-0123-456789ABCDEF/Library/x") == "Library/x");
static_assert (insideAppContainer ("/var/mobile/Containers/Data/Application/01234567-89AB-CDEF-0123-456789ABCDEF/").empty());
static_assert (insideAppContainer ("/var/mobile/Containers/Data/Application/short/Documents/x").empty());
static_assert (insideAppContainer ("/var/mobile/Containers/Shared/AppGroup/01234567-89AB-CDEF-0123-456789ABCDEF/File Provider Storage/x").empty());
static_assert (insideAppContainer ("/Users/me/Music/kick.wav").empty());
static_assert (insideAppContainer ("").empty());
} // namespace lynx::platform
