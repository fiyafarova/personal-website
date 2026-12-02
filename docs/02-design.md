# TSIS #01 – Checkpoint 2: Design Approval

Dec 1, 2026 · @Ruslan

## 1. Sitemap and navigation

The site has five pages, all reachable within one click from a shared top navigation bar that also holds the language selector (traces to FR-09, NFR-02).

```mermaid
flowchart TD
    H["Home (index.html)"] --> E["Education (education.html)"]
    H --> P["Projects (projects.html)"]
    H --> A["About (about.html)"]
    H --> C["Contact (contact.html)"]
    E --> E1["KBTU and major"]
    E --> E2["Five subjects"]
    P --> P1["TripList"]
    A --> A1["Achievements"]
    A --> A2["Interests"]
    A --> A3["Future plans"]
    C --> C1["Email and Telegram"]
    C --> C2["Privacy statement"]
```

| Page | Content | Requirements |
| --- | --- | --- |
| Home | Name, role, short introduction, photo, links to sections | FR-01 |
| Education | KBTU, major, year of study, five subjects | FR-02, FR-03 |
| Projects | TripList description, screenshots, repository link | FR-04 |
| About | Achievements, interests, future plans | FR-05, FR-06, FR-07 |
| Contact | Email, Telegram, privacy statement | FR-08 |

## 2. Low-fidelity wireframes

Both layouts share the same blocks; on mobile the navigation collapses into a menu button and columns stack vertically (traces to NFR-01).

Desktop (Home page, 1280 px):

```text
+--------------------------------------------------------------+
| Sofiya Safarova   Home Education Projects About Contact [EN v]|
+--------------------------------------------------------------+
|                                                              |
|   [  PHOTO  ]     Hi, I'm Sofiya                             |
|                   Information Systems student at KBTU        |
|                   Aspiring Android developer                 |
|                   [ See projects ]  [ Contact me ]           |
|                                                              |
+--------------------------------------------------------------+
|  [Education card]   [Projects card]   [About card]           |
+--------------------------------------------------------------+
| Footer: (c) 2026 Sofiya Safarova | Privacy | Email | Telegram |
+--------------------------------------------------------------+
```

Mobile (Home page, 360 px):

```text
+------------------------+
| Sofiya        [EN v][=]|
+------------------------+
|       [  PHOTO  ]      |
|   Hi, I'm Sofiya       |
|   IS student at KBTU   |
|   Aspiring Android dev |
|   [ See projects ]     |
|   [ Contact me ]       |
+------------------------+
| [Education card]       |
| [Projects card]        |
| [About card]           |
+------------------------+
| Privacy | Email | TG   |
+------------------------+
```

The Projects page uses the same header and footer; the TripList card shows the description, technology tags (Kotlin, Jetpack Compose, Room, DataStore, Wikipedia and Countries APIs), two or three screenshots and the repository button.

## 3. Architecture and file structure

The site is a static multi-page website: each page is a plain HTML file that loads shared CSS and one JavaScript module, with all text kept in JSON files (traces to NFR-07).

```text
site/
  index.html, education.html, projects.html, about.html, contact.html
  css/style.css
  js/main.js          (navigation menu, animations)
  js/i18n.js          (language loading and switching)
  i18n/en.json, ru.json, kk.json, es.json
  assets/photo.jpg, tripList-*.png, icons/
  README.md, AGENTS.md, LICENSE-NOTES.md
```

Each page contains the same header and footer markup; visible text elements carry a `data-i18n` key instead of hard-coded text. `i18n.js` loads the selected JSON file and fills those elements, so adding a language means adding one JSON file. The server only delivers files, so no PHP, database or secrets are involved, which suits InfinityFree and NFR-05.

## 4. Language-switching mechanism and storage

The selected language is stored in the browser's localStorage under one key and applied on every page load, so visitors never lose their language (traces to FR-09, FR-10, AC-02, AC-03).

1. On page load, `i18n.js` reads `localStorage.lang`; if empty, it uses the browser language (`en`, `ru`, `kk`, `es`) and falls back to English.
2. It fetches `i18n/<lang>.json` and replaces the text of every element with a `data-i18n` key, plus the page `title`, meta description and `alt` texts.
3. It sets `<html lang="...">` (en, ru, kk, es) so screen readers and search engines use the right language.
4. When the visitor picks a language in the header selector, the choice is saved to localStorage and the page text is re-rendered without reloading.
5. If a key or file is missing, the English text is shown and the error is logged, so the page never breaks.

All files use UTF-8 and `<meta charset="utf-8">` so Kazakh letters (ә, ғ, қ, ң, ө, ұ, ү, һ, і) display correctly. No cookies or personal data are stored; localStorage holds only the language code.

## 5. Use-case diagram

The visitor is the only actor; all use cases are read-only, which keeps the attack surface small (traces to US01–US06).

```mermaid
flowchart LR
    V((Visitor))
    subgraph Website
        UC1([View home and introduction])
        UC2([Switch language])
        UC3([Read education and subjects])
        UC4([View projects])
        UC5([Read achievements, interests, plans])
        UC6([Contact via email or Telegram])
        UC7([Read privacy statement])
    end
    V --> UC1
    V --> UC2
    V --> UC3
    V --> UC4
    V --> UC5
    V --> UC6
    V --> UC7
    UC4 -. includes .-> EXT[(GitLab repository)]
    UC6 -. includes .-> MAIL[(Mail app / Telegram)]
```

## 6. Component diagram

Pages depend on three shared components (navigation, language manager, content files); no component talks to a server other than for static files.

```mermaid
flowchart TD
    subgraph Browser
        PAGES["HTML pages (5)"]
        NAV["main.js: navigation and animations"]
        I18N["i18n.js: LanguageManager"]
        CSS["style.css: layout, theme, responsive rules"]
        LS[("localStorage: lang")]
    end
    subgraph "InfinityFree (static hosting, HTTPS)"
        JSON["i18n/en, ru, kk, es .json"]
        ASSETS["assets: photo, screenshots, icons"]
    end
    PAGES --> NAV
    PAGES --> I18N
    PAGES --> CSS
    I18N --> LS
    I18N -->|"fetch"| JSON
    PAGES --> ASSETS
```

## 7. Design decisions, trade-offs and reused components

Two main decisions shape the design; both favor simplicity and the free hosting constraints.

| Decision | Chosen option | Alternative | Trade-off |
| --- | --- | --- | --- |
| DD-01: Page structure | Multi-page static site (5 HTML files) | Single-page application | + Clear sitemap, page titles and URLs, simple testing, better SEO; − header and footer repeated in each file |
| DD-02: Translation storage | JSON files loaded by JavaScript, language kept in localStorage | Separate HTML file per language, or server-side PHP | + One markup for all languages, easy to add Spanish, no backend; − text appears after JavaScript runs, so a short fallback in English is needed |

| Reused component | Use | License |
| --- | --- | --- |
| Lucide icons | Navigation and contact icons | ISC (MIT-compatible) |
| Google Fonts (Inter or Nunito) | Typography | SIL Open Font License |
| Wikipedia and Wikimedia Commons images in TripList screenshots | Illustrate the project | Individual Creative Commons licenses; source credited on the Projects page |
| No CSS framework | Custom CSS with CSS variables | Own code |
