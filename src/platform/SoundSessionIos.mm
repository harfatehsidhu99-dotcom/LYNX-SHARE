// iPadOS's audio session as text, for ui/IpadSoundReport.cpp. Manual retain / release: everything here is autoreleased.
#include <juce_core/juce_core.h>

#import <AVFoundation/AVFoundation.h>

namespace lynx::ipadsound
{
juce::String sessionText()
{
    @autoreleasepool
    {
        AVAudioSession* session = [AVAudioSession sharedInstance];
        juce::String text ("iPadOS audio session\n");
        text << "Volume: " << juce::String ([session outputVolume], 2) << "\nCategory: " << juce::String::fromUTF8 ([[session category] UTF8String])
             << "\nMode: " << juce::String::fromUTF8 ([[session mode] UTF8String]) << "\nRate and buffer: " << [session sampleRate] << " Hz, "
             << juce::String (1000.0 * [session IOBufferDuration], 2) << " ms\nOutput channels: " << (int) [session outputNumberOfChannels]
             << "\nAnother app plays: " << ([session isOtherAudioPlaying] ? "yes" : "no") << "\nRoute:";
        for (AVAudioSessionPortDescription* port in [[session currentRoute] outputs])
            text << " " << juce::String::fromUTF8 ([[port portName] UTF8String]) << " (" << juce::String::fromUTF8 ([[port portType] UTF8String]) << ", "
                 << (int) [[port channels] count] << " channels)";
        return text + "\n";
    }
}
} // namespace lynx::ipadsound
