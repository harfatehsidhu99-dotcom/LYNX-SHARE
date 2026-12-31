// The iPad's half of platform/OsClipboardFiles.h: files copied in the Files app (or another app) on the general pasteboard.
// An app gets their contents, not a path it could read, so they are written to Documents/LYNX/Pasted, where the project
// finds them again. Manual retain / release (-fno-objc-arc, as the macOS .mm files): everything here is autoreleased.
#include <juce_core/juce_core.h>

#include "platform/Paths.h"

#import <UIKit/UIKit.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>

namespace lynx::osclip
{
namespace
{
// the kind among `identifiers` (one item's) that a file is made of; nil: no file, but text, a link or a picture
UTType* fileTypeOf (NSArray* identifiers)
{
    UTType* found = nil;
    for (NSString* identifier in identifiers)
    {
        UTType* type = [UTType typeWithIdentifier: identifier];
        if (type == nil || [type conformsToType: UTTypeFileURL])
            continue;
        if ([type conformsToType: UTTypeText] || [type conformsToType: UTTypeURL] || [type conformsToType: UTTypeImage])
            return nil;
        if (found == nil && [type conformsToType: UTTypeData] && [type preferredFilenameExtension] != nil)
            found = type;
    }
    return found;
}

// `data` as a file called `name`: the one already there when it is the same, else a new one
juce::File keep (NSData* data, const juce::String& name)
{
    const auto folder = platform::documentsFolder().getChildFile ("LYNX").getChildFile ("Pasted");
    if (! folder.createDirectory().wasOk())
        return {};
    auto file = folder.getChildFile (name);
    if (file.existsAsFile())
    {
        NSString* path = [NSString stringWithUTF8String: file.getFullPathName().toRawUTF8()];
        NSData* there = [NSData dataWithContentsOfFile: path options: NSDataReadingMappedIfSafe error: nil];
        if (there != nil && [there isEqualToData: data])
            return file;
        file = folder.getNonexistentChildFile (file.getFileNameWithoutExtension(), file.getFileExtension(), false);
    }
    NSString* path = [NSString stringWithUTF8String: file.getFullPathName().toRawUTF8()];
    return [data writeToFile: path atomically: YES] ? file : juce::File();
}
} // namespace

juce::StringArray macPasteboardFiles()
{
    // (one paste asks more than once, and each reading may ask the user)
    static NSInteger readAt = -1;
    static juce::StringArray read;

    @autoreleasepool
    {
        UIPasteboard* board = [UIPasteboard generalPasteboard];
        const NSInteger now = [board changeCount];
        if (now == readAt && ! read.isEmpty())
        {
            auto allThere = true;
            for (const auto& path : read)
                allThere = allThere && juce::File (path).existsAsFile();
            if (allThere)
                return read;
        }

        juce::StringArray out;
        NSArray* items = [board itemProviders];
        for (NSUInteger i = 0; i < [items count]; ++i)
        {
            NSItemProvider* item = [items objectAtIndex: i];
            UTType* type = fileTypeOf ([item registeredTypeIdentifiers]);
            if (type == nil)
                continue;
            // (iPadOS asks the user here, and answers with nothing when the user says no)
            NSArray* contents = [board dataForPasteboardType: [type identifier] inItemSet: [NSIndexSet indexSetWithIndex: i]];
            NSData* data = [contents firstObject];
            if (! [data isKindOfClass: [NSData class]] || [data length] == 0)
                continue;
            NSString* suggested = [item suggestedName];
            auto name = suggested != nil ? juce::String::fromUTF8 ([suggested UTF8String]) : juce::String ("Pasted");
            const auto extension = "." + juce::String::fromUTF8 ([[type preferredFilenameExtension] UTF8String]);
            // (some apps suggest "Loop A.wav", some "Loop A")
            NSString* ending = [suggested pathExtension];
            if ([ending length] == 0 || ! [[UTType typeWithFilenameExtension: ending] isEqual: type])
                name << extension;
            name = juce::File::createLegalFileName (name);
            if (const auto file = keep (data, name); file != juce::File())
                out.add (file.getFullPathName());
        }
        readAt = now;
        read = out;
        return out;
    }
}

juce::String macPasteboardChangeCount()
{
    return juce::String ((juce::int64) [[UIPasteboard generalPasteboard] changeCount]);
}

bool iosPasteboardHasFiles()
{
    @autoreleasepool
    {
        for (NSArray* identifiers in [[UIPasteboard generalPasteboard] pasteboardTypesForItemSet: nil])
            if (fileTypeOf (identifiers) != nil)
                return true;
        return false;
    }
}

bool iosPasteboardHasText()
{
    return [[UIPasteboard generalPasteboard] hasStrings] ? true : false;
}
} // namespace lynx::osclip
