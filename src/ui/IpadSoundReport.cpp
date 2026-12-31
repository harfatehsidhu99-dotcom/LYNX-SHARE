#include "ui/IpadSoundReport.h"

#include <atomic>

#include <juce_audio_devices/juce_audio_devices.h>
#include <juce_events/juce_events.h>

#include "engine/AudioEngine.h"
#include "platform/Paths.h"

#if JUCE_IOS
namespace juce // (cmake/LynxPatchJuce.cmake, fix 703)
{
extern String& lynxIosAudioLog();
extern std::atomic<float> lynxIosOutputPeak;
extern std::atomic<int> lynxIosOutputBuffers;
}

namespace lynx::ipadsound
{
juce::String sessionText(); // (platform/SoundSessionIos.mm)

namespace
{
class Report final : private juce::Timer, private juce::DeletedAtShutdown
{
public:
    explicit Report (AudioEngine& e) : engine (e), level (e.getDeviceManager().getOutputLevelGetter()), started (juce::Time::getMillisecondCounter())
    {
        startTimerHz (20);
    }

    static Report*& current()
    {
        static Report* one = nullptr;
        return one;
    }

private:
    ~Report() override { current() = nullptr; }

    // LYNX_SOUND_SELFTEST=1 (the simulator's run on CI): a key of the Synth channel for a second, then JUCE's own test tone
    void selfTest (double seconds)
    {
        static const auto on = juce::SystemStats::getEnvironmentVariable ("LYNX_SOUND_SELFTEST", {}) == "1";
        if (! on)
            return;
        if (stage == 0 && seconds > 8.0)
        {
            stage = 1;
            peak = 0.0f;
            engine.sendLiveNote (4, 60, 0.9f, true);
        }
        else if (stage == 1 && seconds > 9.5)
        {
            stage = 2;
            engine.sendLiveNote (4, 60, 0.0f, false);
            tests << "Self-test: a played key reached the output at " << juce::String (peak, 4) << "\n";
            peak = 0.0f;
            engine.play();
        }
        else if (stage == 2 && seconds > 12.0)
        {
            stage = 3;
            engine.stop();
            tests << "Self-test: the first pattern reached the output at " << juce::String (peak, 4) << "\n";
        }
        else if (stage == 3 && seconds > 14.0)
        {
            stage = 4;
            peak = 0.0f;
            engine.getDeviceManager().playTestSound();
        }
        else if (stage == 4 && seconds > 15.5)
        {
            stage = 5;
            tests << "Self-test: JUCE's test tone reached the output at " << juce::String (peak, 4) << "\n";
            write (seconds);
        }
    }

    void timerCallback() override
    {
        const auto now = level != nullptr ? (float) level->getCurrentLevel() : 0.0f;
        peak = juce::jmax (peak, now);
        loudest = juce::jmax (loudest, now);
        const auto seconds = (juce::Time::getMillisecondCounter() - started) / 1000.0;
        selfTest (seconds);
        if (seconds < next)
            return;
        next = next < 5.0 ? 15.0 : seconds + 15.0;
        write (seconds);
    }

    void write (double seconds)
    {
        juce::String text;
        text << "LYNX SHARE for iPad " << JUCE_APPLICATION_VERSION_STRING << ", " << juce::SystemStats::getOperatingSystemName() << " "
             << juce::SystemStats::getDeviceDescription() << "\n" << juce::Time::getCurrentTime().toISO8601 (true) << ", " << juce::String (seconds, 1)
             << " s after the start\n\n";
        auto& devices = engine.getDeviceManager();
        text << "Device still to be opened: " << (engine.isAudioDeviceOpenPending() ? "yes" : "no") << "\nDevice type: " << devices.getCurrentAudioDeviceType() << "\n";
        if (auto* d = devices.getCurrentAudioDevice())
            text << "Device: " << d->getName() << ", open " << (d->isOpen() ? "yes" : "no") << ", playing " << (d->isPlaying() ? "yes" : "no") << "\n"
                 << "Rate and buffer: " << d->getCurrentSampleRate() << " Hz, " << d->getCurrentBufferSizeSamples() << " samples\n"
                 << "Outputs: " << d->getOutputChannelNames().joinIntoString (", ") << " (active " << d->getActiveOutputChannels().toString (2) << ")\n"
                 << "Inputs active: " << d->getActiveInputChannels().toString (2) << "\n"
                 << "Last error: " << d->getLastError() << "\n";
        else
            text << "Device: none is open\n";
        const auto stats = engine.getRtStats().snapshot();
        text << "Audio blocks since the start: " << (juce::int64) stats.callbacks << " (late " << (juce::int64) stats.lateCalls << ", over time "
             << (juce::int64) stats.overBudget << ", load " << juce::String (100.0 * stats.averageLoad, 1) << " %, highest "
             << juce::String (100.0 * stats.maxLoad, 1) << " %)\n"
             << "Loudest level sent to the iPad: " << juce::String (loudest, 4) << "\n"
             << "LYNX's main volume: " << juce::String (engine.mainVolumeGainNow(), 3) << "\nPlaying: " << (engine.getTransport().playing.load() ? "yes" : "no") << "\n\n"
             << "Loudest level in iPadOS's own buffers: " << juce::String (juce::lynxIosOutputPeak.load(), 4) << " (" << juce::lynxIosOutputBuffers.load() << " buffers)\n"
             << sessionText() << "\nWhat iPadOS answered\n" << juce::lynxIosAudioLog() << "\n" << tests;
        const auto file = platform::documentsFolder().getChildFile ("LYNX").getChildFile ("Sound report.txt");
        file.getParentDirectory().createDirectory();
        file.replaceWithText (text);
    }

    AudioEngine& engine;
    juce::AudioDeviceManager::LevelMeter::Ptr level;
    const juce::uint32 started;
    double next = 4.0;
    float peak = 0.0f, loudest = 0.0f;
    int stage = 0;
    juce::String tests;
};
} // namespace

void start (AudioEngine& engine)
{
    if (Report::current() == nullptr)
        Report::current() = new Report (engine); // (JUCE deletes it at shutdown)
}
} // namespace lynx::ipadsound
#endif
