#pragma once

// "Restart now" (another language, a setting, after a safe start): LYNX SHARE starts again and this one quits. An iPad app
// cannot start itself: there it says so, then quits, and the user opens it again. The project was asked about before.

#include <juce_gui_basics/juce_gui_basics.h>

#include "platform/Package.h"
#include "platform/ProgramStarts.h"
#include "ui/I18n.h"

namespace lynx::ui
{
inline void restartApp()
{
    platform::relaunchApp(); // (iPad: only writes the settings that still wait for the disk)
    if constexpr (platform::canStartPrograms)
        juce::JUCEApplication::quit();
    else
        juce::AlertWindow::showMessageBoxAsync (juce::MessageBoxIconType::InfoIcon, "LYNX SHARE",
                                                tr ("LYNX SHARE closes now. Open it again from the Home Screen."), tr ("OK"), nullptr,
                                                juce::ModalCallbackFunction::create ([] (int) { juce::JUCEApplication::quit(); }));
}
} // namespace lynx::ui
