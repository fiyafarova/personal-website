#!/usr/bin/env python3
"""Check that every i18n/*.json file has the same keys, with no empty values.

Usage: python3 tools/check_i18n.py
Exits with status 1 and prints the problems if any key is missing, extra,
or empty (after stripping whitespace) in any language file.
"""

import json
import sys
from pathlib import Path

I18N_DIR = Path(__file__).resolve().parent.parent / "i18n"
REFERENCE_LANG = "en"
LANGS = ["en", "ru", "kk", "es"]


def flatten(d, prefix=""):
    """Flatten a nested dict into {"a.b.c": value} pairs."""
    items = {}
    for key, value in d.items():
        full_key = f"{prefix}.{key}" if prefix else key
        if isinstance(value, dict):
            items.update(flatten(value, full_key))
        else:
            items[full_key] = value
    return items


def load(lang):
    path = I18N_DIR / f"{lang}.json"
    with path.open(encoding="utf-8") as f:
        data = json.load(f)
    return flatten(data)


def main():
    flat = {}
    for lang in LANGS:
        try:
            flat[lang] = load(lang)
        except (OSError, json.JSONDecodeError) as exc:
            print(f"ERROR: could not read i18n/{lang}.json: {exc}")
            sys.exit(1)

    reference_keys = set(flat[REFERENCE_LANG].keys())
    problems = []

    for lang in LANGS:
        keys = set(flat[lang].keys())

        missing = sorted(reference_keys - keys)
        for key in missing:
            problems.append(f"{lang}.json: missing key '{key}'")

        extra = sorted(keys - reference_keys)
        for key in extra:
            problems.append(f"{lang}.json: extra key '{key}' not in {REFERENCE_LANG}.json")

        for key, value in flat[lang].items():
            if not isinstance(value, str):
                problems.append(f"{lang}.json: key '{key}' is not a string")
            elif not value.strip():
                problems.append(f"{lang}.json: key '{key}' is empty")

    if problems:
        print(f"i18n check FAILED ({len(problems)} problem(s)):")
        for problem in problems:
            print(f"  - {problem}")
        sys.exit(1)

    total_keys = len(reference_keys)
    print(f"i18n check passed: {len(LANGS)} files, {total_keys} keys each, no missing/extra/empty values.")


if __name__ == "__main__":
    main()
