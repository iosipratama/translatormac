# Localization

The Mac app is in English, German, Japanese, Simplified Chinese and Korean. All app text is in `Offline Translator/Localizable.xcstrings`. Every string has a note saying where it shows, taken from `Docs/Mac App Text.csv`.

## Files
- `<Language> Style.md`: tone, typography and word list for each language. Read it before changing any text in that language.
- `Mac App Text – <Language>.csv`: every line with its English, its translation, an English back-translation ("Meaning in English") and notes on wording choices.
- `Scripts/localization/apply_translations.py`: copies a CSV (full or changes only) into the string catalog, and checks every placeholder (%@, %lld) is kept.

## Changing or adding English text
1. Change the text in code as usual.
2. Add the new string to the catalog with a note on where it shows. Bitrig builds don't add strings to the catalog by themselves; `xcodebuild -exportLocalizations -scheme TranslatorMac -sdk macosx` lists every string the code uses.
3. Write it in each language, following that language's style guide, and add the rows to each CSV.
4. Run `python3 -I Scripts/localization/apply_translations.py <de|ja|zh-Hans|ko> "<csv>"`. In languages with plurals, write counted strings as `one: … | other: …`.

## Adding a language
1. Branch `feature/l10n-<code>` off `main`.
2. Write `<Language> Style.md`. Check Apple's own terms (Try Again, Not Now, System Settings names) against macOS's own text for that language rather than guessing.
3. Write the CSV, apply it, add the language to `knownRegions` in the project, then build and look at the app with `-AppleLanguages (<code>)`.
4. Add the App Store listing for the language under `appStoreConnect/` (app info, the Mac version's text, the in-app purchase and the subscription), then validate.
5. Merge into `main`.

## Not done yet
- The iPhone app's own strings. They're only extracted when building for iOS, so do a separate pass with `-sdk iphoneos`.
- Traditional Chinese (Taiwan). Write it separately for Taiwan; don't convert it from Simplified.
- German, Japanese, Chinese and Korean App Store screenshots. Until there are some, those store pages show the English ones.
