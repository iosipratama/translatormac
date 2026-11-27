#!/usr/bin/env python3
"""Copy a reviewed translation CSV into Localizable.xcstrings.

Usage:
  python3 -I Scripts/localization/apply_translations.py <lang> <csv> [catalog]

  lang     catalog language code, e.g. ja, zh-Hans, ko
  csv      a review CSV from Docs/Localization, with an "English" column
           (the catalog key) and a column named after the language
           ("Japanese", "Chinese (Simplified)", "Korean")
  catalog  defaults to Offline Translator/Localizable.xcstrings

A "changes only" CSV works too: rows not in it are left alone. Each
translation must use the same placeholders as its English key, or the
script stops without writing anything.

Counted strings in languages with plurals list each form, separated by
" | ": "one: %lld Übersetzung | other: %lld Übersetzungen".
"""

import csv
import json
import re
import sys

COLUMNS = {"de": "German", "ja": "Japanese", "zh-Hans": "Chinese (Simplified)", "zh-Hant": "Chinese (Traditional)", "ko": "Korean"}
SPECIFIER = re.compile(r"%(?:\d+\$)?(lld|ld|d|@|f)")


PLURAL_CATEGORIES = ("zero", "one", "two", "few", "many", "other")


def specifiers(text):
    return sorted(SPECIFIER.findall(text))


def plural_forms(value):
    """Splits "one: 1 Sprache | other: %lld Sprachen" into its plural forms.

    Languages with plurals write counted strings this way; the catalog then
    picks the form for each number. Returns None for an ordinary string.
    """
    parts = [p.strip() for p in value.split(" | ")]
    forms = {}
    for part in parts:
        category, sep, text = part.partition(": ")
        if not sep or category not in PLURAL_CATEGORIES:
            return None
        forms[category] = text
    return forms if "other" in forms else None


def main():
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    lang, csv_path = sys.argv[1], sys.argv[2]
    catalog_path = sys.argv[3] if len(sys.argv) > 3 else "Offline Translator/Localizable.xcstrings"
    column = COLUMNS.get(lang, lang)

    with open(catalog_path, encoding="utf-8") as f:
        catalog = json.load(f)
    strings = catalog["strings"]

    with open(csv_path, encoding="utf-8-sig") as f:
        rows = list(csv.DictReader(f))

    problems, applied, added = [], 0, []
    for row in rows:
        key, value = row["English"], row.get(column, "").strip()
        if not value:
            continue
        forms = plural_forms(value)
        # Keys like "SpeakingSpeed.Fast" have no placeholders of their own.
        bad = [v for v in (forms or {"": value}).values() if specifiers(key) != specifiers(v)]
        if bad:
            problems.append(f"{row.get('ID', '?')}: placeholders differ: {key!r} → {bad[0]!r}")
            continue
        entry = strings.get(key)
        if entry is None:
            entry = strings[key] = {}
            added.append(key)
        if forms:
            localization = {"variations": {"plural": {
                category: {"stringUnit": {"state": "translated", "value": text}}
                for category, text in forms.items()
            }}}
        else:
            localization = {"stringUnit": {"state": "translated", "value": value}}
        entry.setdefault("localizations", {})[lang] = localization
        applied += 1

    if problems:
        sys.exit("Nothing written.\n" + "\n".join(problems))

    catalog["strings"] = dict(sorted(strings.items(), key=lambda kv: kv[0].lower()))
    with open(catalog_path, "w", encoding="utf-8") as f:
        json.dump(catalog, f, ensure_ascii=False, indent=2, separators=(",", " : "))
        f.write("\n")

    missing = [k for k, v in strings.items()
               if v.get("shouldTranslate", True) and lang not in v.get("localizations", {})]
    print(f"Applied {applied} {column} strings.")
    for key in added:
        print(f"  Added a key that wasn’t in the catalog yet: {key!r}")
    print(f"Still untranslated in {lang}: {len(missing)}")
    for key in missing:
        print(f"  {key!r}")


if __name__ == "__main__":
    main()
