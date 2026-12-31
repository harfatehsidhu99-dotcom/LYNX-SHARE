#pragma once

// The iPad port: what LYNX's sound output does, as a text file the user can open in the Files app and send
// (Documents/LYNX/Sound report.txt): the device, whether iPadOS asks for audio, the level that reaches it, and iPadOS's own
// audio session. Written a few seconds after the start and every 15 s while LYNX is in front. Nothing is sent anywhere.
namespace lynx
{
class AudioEngine;
}

namespace lynx::ipadsound
{
void start (AudioEngine& engine); // once; message thread. The report ends with the app
}
