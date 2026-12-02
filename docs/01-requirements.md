# TSIS #01 – Checkpoint 1: Requirements Approval

Dec 1, 2026 · @Ruslan

## 1. Project scope

The project is a four-language personal portfolio website for Sofiya Safarova, a third-year Information Systems student at KBTU, built through a documented vibe-coding workflow and published on a free InfinityFree subdomain over HTTPS.

| Item | Decision |
| --- | --- |
| Target audience | Recruiters and mentors (internships, Junior Android roles), KBTU instructors, fellow students |
| User goal | Understand within 1–2 minutes who Sofiya is, what she has studied and built, and how to contact her |
| Languages | English, Russian, Kazakh (required); Spanish (bonus) |
| Technology | Static site: semantic HTML, CSS, vanilla JavaScript; translations in JSON files; no backend or database |
| Hosting | InfinityFree free hosting and free subdomain (nothing purchased) |
| Design direction | Minimal layout, pastel lavender–pink palette, light animations |
| Constraints | Deadline 6 December 2026; individual work; free tools and tokens only; no private data published |
| Exclusions | Login or authentication, blog, server-side contact form, payments, user accounts, analytics tracking |
| Main risks | Short timeline (5 days), translation errors in Kazakh and Spanish, free-hosting limits, accidental publication of private data |

## 2. Requirements

The baseline has 10 functional and 7 non-functional requirements, each with a stable ID.

| ID | Functional requirement | Priority |
| --- | --- | --- |
| FR-01 | Home page with name, short introduction, photo and a visible language selector | Must |
| FR-02 | Education page: KBTU, School of Information Technology and Engineering, Information Systems major, 3rd year, studying since 2024 | Must |
| FR-03 | Subjects page: five completed subjects (Algorithms and Data Structures, Statistics, Web Development, IT Infrastructure and Computer Networks, Calculus) with short accurate descriptions | Must |
| FR-04 | Projects page: TripList Android app (purpose, technologies, link to the public GitLab repository) | Must |
| FR-05 | Achievements section: EPAM Tech Orda Android development course certificate, stated as text only | Must |
| FR-06 | Interests section: traveling and watching movies | Should |
| FR-07 | Future plans section: finish university, internship, Junior Android role, study or work abroad | Must |
| FR-08 | Contact section with email and Telegram links and a short privacy statement; no server-side form | Must |
| FR-09 | Language switcher (EN, RU, KZ, ES) available on every page; the choice persists across pages | Must |
| FR-10 | All visible text, navigation labels, buttons, page titles and meta descriptions are translated | Must |

| ID | Non-functional requirement | Category |
| --- | --- | --- |
| NFR-01 | Layout works from 360 px to 1920 px width without horizontal scrolling | Responsiveness |
| NFR-02 | Every page is reachable within two clicks from the home page; consistent navigation | Usability |
| NFR-03 | Semantic HTML, alt text on images, text contrast of at least 4.5:1, full keyboard navigation | Accessibility |
| NFR-04 | No phone number, home address, grades, documents, ID numbers or school (grades 1–11) details published | Privacy |
| NFR-05 | HTTPS only, no secrets in source code, external links use rel="noopener" | Security |
| NFR-06 | Each page loads in under 3 seconds on a typical mobile connection; images compressed | Performance |
| NFR-07 | Content separated from markup (JSON translations), README and AGENTS.md in the repository, no unused code | Maintainability |

## 3. User stories and acceptance criteria

Six user stories are defined, with eight Given / When / Then acceptance criteria.

| Story | User story | AC | Given / When / Then |
| --- | --- | --- | --- |
| US01 | As a recruiter, I want to see who Sofiya is at a glance so that I can decide whether to read on | AC-01 | Given the home page is open, When it finishes loading, Then the name, role, photo and links to all sections are visible |
| US02 | As a visitor, I want to read the site in my own language | AC-02 | Given any page is open, When I select Kazakh, Then all text, buttons, the page title and the meta description appear in Kazakh |
| US02 | (same story) | AC-03 | Given I selected a language, When I open another page, Then the same language stays selected |
| US03 | As a recruiter, I want to see Sofiya's projects so that I can judge her skills | AC-04 | Given the Projects page is open, When I view TripList, Then I see its description, technologies and a working link to the public repository |
| US04 | As an instructor, I want to see her education and subjects | AC-05 | Given the Education page is open, When it loads, Then KBTU, the Information Systems major and five subjects with descriptions are shown |
| US05 | As a mobile visitor, I want easy navigation on a small screen | AC-06 | Given a 360 px wide screen, When I open the menu, Then every page link is reachable and there is no horizontal scrolling |
| US06 | As a recruiter, I want to contact Sofiya without exposing unnecessary data | AC-07 | Given the Contact section is open, When I click email or Telegram, Then my mail client or Telegram opens with the correct address |
| US06 | (same story) | AC-08 | Given any page, When I look for a phone number or home address, Then none is published |

## 4. Prioritized backlog and iterations

The backlog is split into two iterations; Must items come first and animations are the only optional work.

| Priority | Backlog item | Requirements | Iteration |
| --- | --- | --- | --- |
| 1 | Repository, README, AGENTS.md, project structure | NFR-07 | 1 |
| 2 | Home page and navigation | FR-01, NFR-01, NFR-02 | 1 |
| 3 | Education page | FR-02 | 1 |
| 4 | Language switcher and JSON translations (EN, RU, KZ) | FR-09, FR-10 | 1 |
| 5 | Subjects, Projects, Achievements, Plans, Interests | FR-03 to FR-07 | 2 |
| 6 | Contact section and privacy statement | FR-08, NFR-04 | 2 |
| 7 | Accessibility and security review | NFR-03, NFR-05 | 2 |
| 8 | Spanish translation | FR-09, FR-10 | 2 |
| 9 | Deployment to InfinityFree and testing on the live site | NFR-05, NFR-06 | 2 |
| 10 | Light animations | — | Optional |

| Checkpoint | What changed after teacher supervision |
| --- | --- |
| Checkpoint 1 – Requirements | Submitted for approval; no changes recorded yet |

## 5. Content inventory and data classification

Every personal detail is classified as public, private or omitted before any code is generated.

| Data item | Classification | Note |
| --- | --- | --- |
| Name, photo, city (Almaty) | Public | Photo shows only the author |
| KBTU, school, major, year of study, five subjects | Public | Descriptions are factual and written by the author |
| EPAM Tech Orda certificate | Public (text only) | No image of the certificate is published |
| TripList project and public GitLab link | Public | Repository confirmed public |
| Email (sooofiy@mail.ru) and Telegram (@ssssofv) | Public | Chosen by the author for publication |
| Interests: traveling, movies | Public | One short sentence |
| School (grades 1–11) | Omitted | Not relevant to the portfolio |
| Phone, home address, grades, documents, ID numbers | Omitted | Never published |

| Asset | Source | Owner / license |
| --- | --- | --- |
| Portrait photo | Taken by or for the author | Sofiya Safarova |
| TripList screenshots (optional) | Author's own application | Sofiya Safarova |
| Icons | Lucide icon set | ISC / MIT license, credited in README |
| Fonts | Google Fonts | SIL Open Font License, credited in README |
| Text in EN, RU, KZ, ES | Written by the author with AI assistance | Reviewed by the author; Kazakh and Spanish checked manually |

## 6. Privacy and ethical risk assessment

Five risks were identified; none requires publishing private data, and each has a concrete mitigation.

| Risk | Description | Mitigation |
| --- | --- | --- |
| Oversharing | Publishing details that identify or locate the author | Only items classified Public are published; phone, address, grades and documents are omitted |
| Copyright | Using photos, icons or fonts without permission | Own photo only; Lucide icons and Google Fonts credited with licenses in README |
| False claims | Overstating skills or achievements | Content is based only on completed work (Tech Orda course, TripList); AI-written text is checked by the author |
| Bias or errors in generated text | AI translation may be inaccurate or biased | Author reviews all translations; Kazakh and Spanish checked line by line |
| Account security | Compromised hosting or repository accounts | Two-factor authentication on GitHub, GitLab and InfinityFree; no passwords or secrets in the repository or submission |

The contact method uses plain email and Telegram links instead of a form, so no visitor data is collected or stored.
