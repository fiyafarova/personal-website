# personal-website

Personal portfolio website of Sofiya Safarova, a 3rd-year Information Systems
student at KBTU and aspiring Android developer. Course work for Software
Engineering, TSIS #01 (vibe-coded personal website).

## Purpose

A small static site introducing Sofiya, her education, her Android project
(TripList), background information, and contact details.

## Structure

```
index.html              Home page
education.html          Education page (KBTU, previous school, subjects)
projects.html           Projects page
about.html              About page (achievements, technologies, interests, future plans)
contact.html            Contact page
404.html                Custom "page not found" page, served via .htaccess
.htaccess               InfinityFree server config: HTTPS redirect, security headers, 404 page, caching
css/style.css           All styles (custom properties, no framework)
js/i18n.js              Loads i18n/*.json and applies translations to data-i18n* elements
js/main.js              Mobile navigation (hamburger menu) behavior
i18n/en.json            English text (source of truth)
i18n/ru.json            Russian text, fully translated
i18n/kk.json            Kazakh text, fully translated
i18n/es.json            Spanish text, fully translated
assets/photo.jpg        Sofiya's real portrait (cropped square, resized, metadata stripped)
assets/screenshots/     TripList app screenshot gallery (webp)
assets/icons/           favicon.svg
assets/fonts/           Self-hosted Nunito woff2 subsets and the OFL license text
tools/check_i18n.py     Checks all i18n/*.json files have the same keys and no empty values
tools/make_release.sh   Packages the site for InfinityFree into release/site.zip
release/                Build output of tools/make_release.sh (not tracked in git)
docs/                   Requirements and design documents, including Mermaid diagram source
```

## How it works

- Every page loads `js/i18n.js`, which reads the saved language from
  `localStorage` (key `lang`), fetches the matching `i18n/<lang>.json` file,
  and fills in every element marked with `data-i18n` (text content),
  `data-i18n-alt` (image alt text) or `data-i18n-content` (meta tag content).
- If a key is missing from the selected language file, or the file fails to
  load, the English value is used instead, and `<html lang>` and the
  language selector reflect English rather than claiming a language that
  isn't actually shown.
- Choosing a language in the header `<select>` updates `localStorage`,
  updates the `<html lang>` attribute, and re-renders the current page's
  text without a reload.
- `js/main.js` only handles the collapsing mobile navigation menu.

## Running locally

Because translations are loaded with `fetch()`, the site must be served over
HTTP — opening the HTML files directly (`file://`) will not load the JSON.

```bash
python3 -m http.server 8000
```

Then open <http://localhost:8000> in a browser.

## Checking translations

```bash
python3 tools/check_i18n.py
```

Confirms all four `i18n/*.json` files have exactly the same keys and no
empty values, using `en.json` as the reference.

## Building a release

```bash
tools/make_release.sh
```

Packages everything that needs to be uploaded to InfinityFree (HTML pages,
`css/`, `js/`, `i18n/`, `assets/`, `.htaccess`) into `release/site.zip`,
leaving out `.git`, `tools/`, `docs/`, `AGENTS.md`, `README.md`,
`.gitignore`, and anything gitignored (such as the uncropped portrait
original or oversized screenshot originals kept on disk for editing).

## Languages

English, Russian, Kazakh and Spanish, all fully translated. English is the
default and the fallback for any missing translation key.

## Deployment

Static files only — no PHP, no database, no login. Suitable for any static
host such as InfinityFree over HTTPS.

## Licenses

- **Font:** [Nunito](https://fonts.google.com/specimen/Nunito) by Vernon
  Adams et al., self-hosted as woff2 files in `assets/fonts/` (latin,
  latin-ext, cyrillic and cyrillic-ext subsets, so Russian and Kazakh
  letters such as ә ғ қ ң ө ұ ү һ і render in Nunito too), licensed
  under the [SIL Open Font License 1.1](https://scripts.sil.org/OFL);
  the full license text is included at `assets/fonts/OFL.txt`. No
  request is made to fonts.googleapis.com or fonts.gstatic.com.
- **Icons:** all icons, including the favicon, are custom, hand-written
  inline or SVG files created for this project — no external icon library
  or license required.
- **Photo:** `assets/photo.jpg` is Sofiya's own portrait photo, cropped to
  a square, resized, and stripped of EXIF/GPS metadata before publishing.
- **Project images:** screenshots and country images referenced from the
  TripList project (see `projects.html`) come from Wikipedia and Wikimedia
  Commons and belong to their respective authors.

## Privacy

This website does not collect personal data, use cookies, or use analytics.
The only thing stored in the browser is the chosen language code, saved in
`localStorage`. No phone number, home address, grades, marks, documents, school years or
ID numbers are published anywhere on the site. Only the name of the previous
school (Gymnasium No. 73, Almaty) is shown on the Education page.
