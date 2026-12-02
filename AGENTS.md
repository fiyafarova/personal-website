# AGENTS.md

## Project
Personal portfolio website of Sofiya Safarova, a 3rd-year Information Systems student at KBTU.
Course work: Software Engineering, TSIS #01 (vibe-coded personal website). Deadline: 6 December 2026.

## Scope
- Static multi-page website: index.html, education.html, projects.html, about.html, contact.html.
- Languages: English (en), Russian (ru), Kazakh (kk), Spanish (es). Default: English.
- Stack: semantic HTML, CSS (custom properties, no framework), vanilla JavaScript. No backend, no database, no login.
- Hosting: InfinityFree (static files over HTTPS). Do not add anything that needs PHP or a server.

## Structure
- css/style.css, js/main.js, js/i18n.js, i18n/{en,ru,kk,es}.json, assets/
- All visible text lives in i18n/*.json and is referenced with data-i18n attributes.
- Every page has the same header (navigation + language selector) and footer.

## Commands
- Run locally: python3 -m http.server 8000, then open http://localhost:8000
- (fetch of JSON files does not work from file://, always use the local server)

## Conventions
- Semantic HTML5, one h1 per page, alt text for every image, visible keyboard focus.
- UTF-8, set html lang when the language changes.
- Pastel lavender and pink palette, font Nunito, light CSS animations that respect prefers-reduced-motion.
- Small, meaningful git commits. No unused code, no placeholder text (lorem ipsum), no invented facts.

## Privacy rules
- Never publish: phone number, home address, grades, marks, documents, ID numbers, or school years. Only the previous school name (Gymnasium No. 73, Almaty) is public.
- Public contacts only: sooofiy@mail.ru and Telegram @ssssofv.
- No cookies, no analytics, no tracking. localStorage stores only the language code.
- No secrets or tokens in the repository.

## Acceptance criteria (summary)
- FR-01 to FR-10 and NFR-01 to NFR-07 from docs/01-requirements.md.
- Layout works from 360 px to 1920 px without horizontal scrolling.
- Language can be switched on every page and persists across pages.
- Contrast of at least 4.5:1, full keyboard navigation.