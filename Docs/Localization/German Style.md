# German style guide

This applies the app's English voice (calm, plain, a well-made Apple utility) to German. Write each line as a German Mac app would say it, not as a translation of the English. It covers Germany, Austria and Switzerland.

## Voice
- Address the user as du, as Apple's German does (Überprüfe deine Internetverbindung …). Lower-case du, dein.
- Keep it short and direct. German runs long, so pick the shorter natural phrasing (Jederzeit kündbar, Einmal zahlen. Kein Abo.).
- No ! and no hype. Pro is offered without pressure (Später, Gratis weiter nutzen).
- Errors say what happened and what to do: … konnte nicht … werden. Versuche es erneut.

## Typography
- Put a no-break space before "…", as macOS does: Einstellungen …, Laden …. In the data that's ` …`.
- Use German quotes „…“ around UI names: „Käufe wiederherstellen“. Write settings paths as „Systemeinstellungen“ > „Allgemein“ > „Sprache & Region“.
- Use an en dash with spaces for a pause: weiterhin offline – in Pro enthalten.
- Nouns are capitalized as German grammar requires; otherwise use sentence case for buttons and menus (Verlauf löschen, Übersetzung kopieren).
- Compound words take a hyphen with Latin words: Gratis-Übersetzungen, Pro-Kauf.

## Plurals
German has singular and plural forms. Counted strings list both in the CSV, separated by " | ":
`one: %lld Übersetzung · … | other: %lld Übersetzungen · …`
The apply script turns these into the catalog's plural variations. Leave a single form only when both are the same (Zeichen, ausgewählt) or the number is always more than one (the daily limit of 5).

## Glossary
| English | German | Note |
|---|---|---|
| Translate (sidebar, menu) | Übersetzen | The pane as a place: „Übersetzen“ |
| Recent / History | Verlauf | macOS's wording |
| Saved / Save / Remove from Saved | Favoriten / Zu Favoriten hinzufügen / Aus Favoriten entfernen | With a star icon, German apps say Favoriten |
| Original / Translation | Original / Übersetzung | |
| Detect Language / detected | Sprache erkennen / erkannt | macOS's wording |
| Download / downloaded / not downloaded | Laden / Geladen / Nicht geladen | macOS's wording |
| language data | Sprachdaten | |
| on this Mac | auf diesem Mac | |
| needs internet once | einmalig Internet nötig | |
| Copy / Copied | Kopieren / Kopiert | |
| Paste | Einsetzen | Apple's German |
| Speak / Stop speaking | Vorlesen / Vorlesen stoppen | |
| Speaking speed, Slow / Fast | Sprechtempo, Langsam / Schnell | macOS's wording |
| Fast / Best quality | Schnell / Beste Qualität | Translation quality |
| Pronunciation | Aussprache | |
| Pro | Pro | |
| Free plan / free | Gratisversion / gratis | Apple's German says gratis |
| free days | Gratistage | |
| daily limit | Tageslimit | |
| Lifetime / Yearly / Weekly | Einmalkauf / Jährlich / Wöchentlich | Yearly plan in a sentence: Jahresabo |
| Plan | Plan | |
| Restore Purchases | Käufe wiederherstellen | |
| Manage Subscription… | Abo verwalten … | |
| Cancel anytime | Jederzeit kündbar | |
| Not Now / Try Again / Continue | Später / Erneut versuchen / Fortfahren | macOS's wording |
| Settings / System Settings | Einstellungen / Systemeinstellungen | |
| Accessibility › Read & Speak | Bedienungshilfen > Lesen & Sprechen | macOS's wording |
| Translation Languages | Sprachen zum Übersetzen | macOS's wording |
| Apple Account / Apple Intelligence | Apple Account / Apple Intelligence | Not translated in German |
| Screen Time | Bildschirmzeit | |
| Privacy Policy / Terms of Use | Datenschutzerklärung / Nutzungsbedingungen | Datenschutzerklärung is the standard name for a website's policy |

## Grammar notes
- „Übersetzen aus %@“ and „zwischen %@ und %@“ work with every language name (Englisch, Deutsch) and with the stand-in „der erkannten Sprache“, which is in the dative case for exactly these two sentences.

## Checking
- Apple's own terms are checked against macOS's own German text on this Mac, not guessed.
- German is the longest of the app's languages. Measure single-line rows (footers, button rows) rather than guessing; the onboarding footer's buttons are fixed-size so the note wraps instead.
