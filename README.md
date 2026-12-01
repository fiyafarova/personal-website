# personal-website

Personal portfolio website of Sofiya Safarova, a 3rd-year Information Systems
student at KBTU and aspiring Android developer. Course work for Software
Engineering, TSIS #01 (vibe-coded personal website).

## Purpose

A small static site introducing Sofiya, her education, her Android project
(TripList), background information, and contact details.

## Structure

```
index.html         Home page
education.html     Education page
projects.html      Projects page
about.html         About page
contact.html       Contact page
css/style.css       All styles (custom properties, no framework)
js/i18n.js          Loads i18n/*.json and applies translations to data-i18n* elements
js/main.js          Mobile navigation (hamburger menu) behavior
i18n/en.json         English text (source of truth)
i18n/ru.json         Russian text (currently a copy of en.json, pending translation)
i18n/kk.json         Kazakh text (currently a copy of en.json, pending translation)
i18n/es.json         Spanish text (currently a copy of en.json, pending translation)
assets/photo.jpg      Placeholder portrait photo used on the home page
assets/screenshots/    Reserved for TripList app screenshots
assets/icons/          Reserved for any future icon files (icons are currently inline SVG)
assets/fonts/          Self-hosted Nunito woff2 subsets and the OFL license text
```

## How it works

- Every page loads `js/i18n.js`, which reads the saved language from
  `localStorage` (key `lang`), fetches the matching `i18n/<lang>.json` file,
  and fills in every element marked with `data-i18n` (text content),
  `data-i18n-alt` (image alt text) or `data-i18n-content` (meta tag content).
- If a key is missing from the selected language file, the English value is
  used instead.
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

## Languages

English, Russian, Kazakh and Spanish. English is the default and the
fallback for any missing translation key. Russian, Kazakh and Spanish files
are placeholders (identical to English) until translated.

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
- **Icons:** all icons are custom, hand-written inline SVG created for this
  project — no external icon library or license required.
- **Photo:** `assets/photo.jpg` is a placeholder illustration created for
  this project, not a real photograph.
- **Project images:** screenshots and country images referenced from the
  TripList project (see `projects.html`) come from Wikipedia and Wikimedia
  Commons and belong to their respective authors.

## Privacy

This website does not collect personal data, use cookies, or use analytics.
The only thing stored in the browser is the chosen language code, saved in
`localStorage`.
