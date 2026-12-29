# Accessibility Coding Guidelines

DOs and DON'Ts for AI coding agents so web apps work for all users, including assistive-tech users. WCAG criterion/level in parentheses; unmarked items are best practice. Code examples and decision tables are in the detail file at the end.

- **Accessibility is the minimum, not the ceiling.** Conformance is the floor; aim for genuine usability.
- **Patterns are use-case specific.** No checklist replaces real testing — including testing with disabled users — in context.

## 1. Content Navigability and Structure

### Landmarks
- Put all content in landmarks — `<header>` (introductory), `<nav>` (site/in-page navigation), `<main>` (main content), `<aside>` (tangential), `<footer>` (author/copyright/related links) — so assistive-tech users can jump between regions. (1.3.6 AAA, 1.3.1 A)
- One `<main>` per page. (1.3.1 A)
- Multiple `<nav>`s each get a distinguishable `aria-label`, e.g. `<nav aria-label="Primary">`, `"Secondary"`.
- Don't overuse landmarks; labelling a `<section>` makes it a `region` landmark — last resort only.

### Headings
- Structure content with sequential `<h1>`–`<h6>` for a navigable outline; nesting level follows visual importance. (1.3.1 A)
- **Never fake headings** with `<div>`/`<span>` styling. (1.3.1 A)
- One `<h1>` per page (the main heading); exception: a modal `<dialog>`/`role="dialog"`/`role="alertdialog"` may use its own `<h1>`, being a separate window.
- Don't skip levels (e.g. `<h1>` → `<h4>`).
- No headings inside `<summary>`: some browsers expose it as a button, stripping child roles. If a heading must trigger disclosure, use an accordion/disclosure where the heading wraps the button, not `<details>`/`<summary>`.

### Lists
- Use `<ul>`/`<ol>` for repeated, contiguous content: assistive tech announces the item count and can skip the list. `<ul>` when order doesn't matter (related products), `<ol>` when it does (instructions). (1.3.1 A)
- Don't mark up separate paragraphs as lists (confusing redundant announcements), and don't wrap checkbox/radio groups in lists — screen readers already announce count and position in set, so list markup duplicates. (1.3.1 A)

### Tables
- Use `<table>`, `<caption>` (title/accessible name), `<tr>`, `<th>`, `<td>`; put `scope="row"`/`scope="col"` on `<th>`. (1.3.1 A)
- **Never tables for layout** — redundant announcements, harms reading/focus order; use CSS Grid/Flexbox. (1.3.1 A)
- Avoid overly complex tables (spanned rows/columns, nesting, expandable rows): even when conforming, they disorient screen-reader users; split into smaller tables.

### Skip links
- Provide a skip link before repeated content (site header/navigation, long/infinite lists) so keyboard users can bypass it. (2.4.1 A)
- Screen magnifiers may not follow focus to a non-focusable target: make the target programmatically focusable with `tabindex="-1"`. But if that target contains focusable elements, clicking inside it resets the sequential focus navigation start point to the target; instead target the first meaningful element inside, e.g. `<h1 id="content" tabindex="-1">` — knowing content before it is then skipped, a gap for other assistive-tech users.
- Omit when unneeded (pages whose only common element is a Home link); one link, or two for primary+secondary navigation, is enough — extra skip links are extra Tab stops.

## 2. Semantic HTML and ARIA

### Prefer native HTML
- Prefer native elements/attributes over ARIA: `<button>`, not `<div role="button">` or `<a role="button">`. Native semantics, keyboard support, and implied states (`<button>` ⇒ `role="button"`, `required` ⇒ `aria-required`) come free. ARIA is for what HTML lacks, e.g. tabbed widgets.
- No redundant ARIA: `<ul role="list">`, `<nav role="navigation">`, `<input required aria-required="true">`. Caveat: Safari drops list semantics from `<ul>`/`<ol>` outside `<nav>` under `list-style: none` or `display: flex`/`grid` — there `role="list"` restores them.
- Don't put interactive roles on structural elements: `<li><span role="button">…</span></li>`, not `<li role="button">`, which breaks container semantics. (4.1.2 A) Caveat: similar-semantics roles are fine, e.g. `<ul role="tree"><li role="treeitem">…`.

### ARIA roles and states
- A role must match actual behaviour including keyboard interaction (`role="tab"` must behave like a tab); many ARIA patterns need JavaScript, not CSS alone. (4.1.2 A)
- Communicate toggle state with `aria-expanded`/`aria-pressed`. (4.1.2 A)
- `disabled` vs `aria-disabled`: `disabled` removes the element from focus order entirely (`tabindex="0"` won't restore it) — often wrong for toolbar buttons/links. `aria-disabled="true"` keeps it focusable so users can discover it's disabled, but only communicates state, so block activation (clicks, keys) in JavaScript yourself. (4.1.2 A)
- **Never `aria-hidden="true"` on a focusable element or its ancestor.** (4.1.2 A)
- **Never `role="presentation"`/`role="none"` on interactive elements** — still exposed and announced, but role/state stripped, causing confusion. (4.1.2 A)
- Custom elements can carry ARIA via `ElementInternals`, invisible to some test tools: no `role`/`aria-*` in markup doesn't prove no semantics. Verify in the browser's accessibility-tree inspector.

## 3. Accessible Names and Descriptions

Every interactive element and some landmarks need an accessible name (short, identifying); many benefit from a description (added context).

### Naming mechanisms
- Prefer native: `<label>` (form controls), `<caption>` (`<table>`), `<legend>` (`<fieldset>`), `<figcaption>` (`<figure>`).
- Associate `<label>` explicitly via `for`/`id`: larger activation target, and some assistive tech (voice recognition) requires the explicit link even over nesting the `<input>` inside the label. (4.1.2 A)
- Prefer `aria-labelledby` over `aria-label` when a visible label exists: no duplication, easier maintenance, translates better.
- Don't name with `title` (hover-only, unreachable by keyboard) — except `<iframe>`, where `title` is the standard name.
- Don't name with `placeholder` (vanishes on input, usually low contrast). (3.3.2 A)
- Don't put `aria-label`/`aria-labelledby` on elements that shouldn't be named (plain `<div>`/`<span>`, custom elements without a role); naming is for widget (button/link/tab), landmark, image, and iframe roles. (1.3.1 A) Caveat: custom elements may have an implicit role via `ElementInternals`.

### Choosing the name
- Links to the same target get the same accessible name, typically the visible text — not "My Profile" in one place and "Profile" in another.
- Disambiguate visually identical controls with different actions (several "Edit" buttons): visually-hidden text (`<button>Edit <span class="visually-hidden">first name</span></button>`), `aria-label` including visible text (`aria-label="Edit name"`), or `aria-labelledby` chaining IDs to append context (`aria-labelledby="editFirstName firstName"`) / `aria-describedby` for context as description. (4.1.2 A)
- **Label in name:** visible label text must appear exactly in the accessible name; extra text may go before/after, not interleaved — "Read more about [subject]" yes, "Read some more about [subject]" no. (2.5.3 A)
- Don't reuse one name for different effects in the same view (two "Close" buttons in separate dialogs is fine — only one reachable at a time; several different "Edit"s in one dialog is not) (4.1.2 A), nor for links to different `href`s ("Annual Report 2025" vs "Annual Report 2026", not both "Annual Report").
- Don't pack descriptions, errors, or instructions into the label; associate them with `aria-describedby` so they're announced after label and control type and can be skipped, e.g. `<textarea aria-describedby="yourCommentsWarning">`.
- Don't repeat ARIA-exposed state (`aria-expanded`/`checked`/`selected`/`pressed`) or the role name in the label — `<nav aria-label="Primary navigation">` reads as "Primary navigation, navigation".

### Descriptions
- Instructions, error messages, and important related info (password requirements, field errors, "agree to terms before submitting") are descriptions. (1.3.1 A)
- Make the description available on focus: visible text via `aria-describedby`; screen-reader-only text via `aria-description`. (1.3.1 A)
- Don't describe every element — if the label suffices ("First name"), a description is redundant. Exceptions: inline error messages and secondary labels meant to be announced on focus.
- Don't repeat attribute-provided info ("required field" when `required` is set). Exception: `aria-invalid="true"` announces only "invalid", not what the error is, so the human-readable error description is required; set it true only when the error message is present.
- Interactive elements inside an `aria-describedby` target only if the whole text reads sensibly as a description: "I understand the [terms and conditions]." is fine; "Please don't include personal information. [Learn more]" announces "Learn more" out of context — reference only the plain-text span.

## 4. Document Metadata and Language
- `<html lang="…">` set to the page's primary human language (3.1.1 A); mark language changes with `lang` on the container, e.g. `<span lang="de">Guten Morgen</span>` (3.1.2 AA). A mismatched `lang` makes screen readers/TTS unintelligible.
- Every page, including iframe-embedded ones, has a non-empty `<title>` in `<head>`: unique, reflecting purpose, front-loaded with the unique part (`<title>Page Topic | Site Name</title>`); update it on SPA transitions (form → "Thank you for contacting us!"). Never empty, shared, or ambiguous titles — tabs and screen-reader announcements depend on them. (2.4.2 A)
- Every `<iframe>` gets a descriptive `title`. (4.1.2 A) Don't disable iframe scrolling (`scrolling="no"` — deprecated — or `overflow: hidden`): zoomed/enlarged-text users need to scroll overflow. (1.4.4, 1.4.10 AA)

## 5. Keyboard and Focus Management

### Tab order and focusability
- Logical tab order (2.4.3 A): top-to-bottom, left-to-right in LTR languages; top-to-bottom, right-to-left in RTL.
- `tabindex="0"` only for elements with an interactive role that aren't natively focusable, e.g. `<span role="button" tabindex="0">Print</span>`. Not on native `<button>`, `<a href>`, `<input>`; never on static, non-interactive, or hidden elements — only actionable elements belong in tab order. (2.4.3 A)
- **Never positive `tabindex`** (`tabindex="1"`+): it imposes an order unrelated to the expected one. (2.4.3 A)
- Manage focus to/from updated content: a dialog takes focus on open, keeps it inside, and returns it to the triggering element on dismiss. (2.4.3 A)

### Keyboard handlers
- Custom button-like elements: Enter on `keydown`, Space on `keyup`, matching native `<button>` (Enter repeats, Space triggers on release). (2.1.1 A)
- Don't add Enter/Space handlers to native `<button>`/`<input>`/`<a href>` — built in (Space excepted for `<a>`). Caveat: `<a role="button">` still needs a Space `keyup` handler.

### Focus indicators
- Style `:focus-visible`, not `:focus`, for custom indicators; prefer the browser's native indicator unless contrast/design requires custom.
- **Never `outline: none` without a replacement** of at least 3:1 contrast against adjacent content. (2.4.7, 1.4.11 AA)
- Prefer `outline` for focus rings; if `box-shadow` is used, add an `outline` fallback for High Contrast Mode via the `forced-colors` media query. Pair custom outlines with `outline-offset` to separate ring from element.

### Target sizes
- Interactive targets at least 24×24 CSS pixels, enforced with `min-block-size`/`min-inline-size` or padding (content grows the target, never shrinks it), not `width`/`height`. (2.5.8 AA) Exception: smaller targets are allowed if 24px-diameter circles centred on each don't intersect neighbouring targets or their circles.
- Bump targets up on coarse pointers: `@media (pointer: coarse) { … }`. (2.5.8 AA)
- Don't use `touch-action: none` for custom gestures — it disables page scrolling through the element. Scope to the axis needed: `pan-y` for horizontal swipes, `pan-x` for vertical; reserve `none` for e.g. a drawing canvas. (2.1.1 A)

## 6. Alternate Text and Media

### Images
- **`alt` on every `<img>`.** (1.1.1 A) Describe purpose, not appearance ("Search", not "Magnifying glass"); decorative images get `alt=""` so they aren't announced.
- No clichéd prefixes ("Image of…", "Picture of…"); dashes, not underscores, in filenames that might be announced as fallback.

### Inline SVGs
- Non-decorative: `role="img"` plus a text description via nested `<title>` child or `aria-label`. (4.1.2, 1.1.1 A)
- Decorative: `aria-hidden="true"`. (1.1.1 A)

### Complex images and charts
- Long descriptions via `<figure>`/`<figcaption>` or `aria-describedby`, and semantic data tables as accessible alternatives for charts/visualizations. (1.1.1 A)

### Audio and video
- **Transcript** for audio-only and combined audio+video: verbatim dialogue plus descriptions of important non-speech sounds. (1.2.1 A, 1.2.3 AA)
- **Text description or audio track** for video-only content (e.g. instructions for a product-use animation). (1.2.1 A)
- **Synchronous verbatim captions** (WebVTT) for video audio, including meaningful non-speech content ("Ominous music plays"). (1.2.2 A) Exception: video that is a decorative alternative for text already present and clearly identified as such.
- Audio description track augmenting the visuals, spoken in existing dialogue pauses. (1.2.3 A, 1.2.5 AA)

### CSS generated content and visibility
- Give generated content alt text via the `content` alternative-text argument, e.g. `content: url(icon.svg) / "Save";`, and keep meaningful text in the DOM. See `accessible-generated-content.md` in this folder. (1.1.1 A)
- Screen-reader-only content (`.visually-hidden`) is a last resort — important content should be visible to everyone. Full visibility matrix in the detail file.

## 7. Forms and Input Controls
- **Label every form control**; never rely on the selected value as its label. (3.3.2 A) Connect programmatically with `<label for="id">` + `<input id="id">`. (1.3.1 A)
- Placeholders are brief hints/examples only, never primary labels. (3.3.2 A)
- Link hints via `aria-describedby`, placed above the input so autocomplete popovers don't cover them while editing. (1.3.1 A)
- **`autocomplete` is mandatory** on `<input>`/`<textarea>`/`<select>` collecting personal information, with the correct value (`"email"`, `"given-name"`). (1.3.5 AA)
- Signal mandatory fields with `required` (`aria-required="true"` only when `required` isn't applicable). (4.1.2 A)
- No context shifts on focus/input alone: no auto-submitting or page-jumping on focus change. (3.2.1, 3.2.2 A)

## 8. Live Regions

Live regions announce updates not tied to navigation or focus changes; too many or noisy ones become spam.
- Urgency: critical (session timeout, API failure) → `aria-live="assertive"`/`role="alert"`, interrupts and clears the speech queue; standard (search results, "Saved") → `polite`, announced at the next graceful break; passive (live character count) → `off`, found only by navigating to it. Use `assertive` only for critical, time-sensitive updates preventing safe continuation (data loss, session timeout, network drop). Table in the detail file.
- Announce dynamic errors via live regions or by moving focus to the error list. (4.1.3 AA)
- No live regions for interstitial "Loading…"/"Updating…" noise unless meaningfully informative; use `<progress>` or `role="progressbar"`.
- Centralize: one `polite` and one `assertive` region per page (with the `aria-atomic` setup you need); use the framework's announcer abstraction if it ships one.
- Debounce frequently changing regions (a combobox result count while typing); delay slightly when typing or focus management could collide with the announcement.
- Don't queue updates into inert DOM: when a dialog opens or a section becomes `inert`, queued/debounced messages go unannounced or announce from unreachable DOM — coordinate with dialog/inert state changes. (4.1.3 AA)

## 9. Color, Typography, Motion

Covered by sibling guides, read locally (local-install note, 25 Dec 2026: don't run `npx modern-web-guidance` without Zhang's approval): `../visual-design/color.md` (contrast, light/dark schemes, Forced Colors Mode), `../visual-design/typography.md` (readable typography), `../ui-behaviors/motion.md` (motion and preferences).

## 10. Modals and Native Dialogs

Native modal dialogs avoid hand-rolled focus traps, outside-content management, top-layer stacking, and background dimming — all error-prone, heavy-JavaScript work.
- Use `<dialog>` opened with `.showModal()`: outside content becomes inert (hidden from the accessibility tree, not interactable or focusable). Browser chrome remains reachable. (1.3.2, 2.4.3, 4.1.2 A)
- Don't implement focus traps for native modal dialogs; inert outside content is sufficient.
- Custom overlays only when `<dialog>` can't be used (some non-modal overlays, framework constraints, top-layer/positioning conflicts): apply `inert` to outside content so it can't be reached by keyboard, pointer, or assistive tech — structured so the overlay is not a descendant of the inert element — put `role="dialog"` on the overlay container, and move focus into the overlay; never leave focus in outside content. (1.3.2, 2.4.3, 4.1.2 A)

## 11. Testing Validations
- Automated checks with axe-core or Lighthouse audits (e.g. Lighthouse in Chrome DevTools MCP) catch missing alt text and low contrast — but don't rely purely on scores: 100% does not guarantee real usability.
- Manual keyboard-only pass (Tab / Shift+Tab, arrows, Enter, Space, Esc): every interactive element reachable and operable, focus never stuck.
- Screen readers with their calibrated browsers: JAWS+Chrome, NVDA+Firefox, Narrator+Edge, VoiceOver+Safari (macOS and iOS), TalkBack+Chrome (Android).

## Detail Files

- `~/workspace/custom-skills/modern-web-guidance/guides/accessibility/accessibility-examples.md` — all code examples (landmark page with skip link, `.visually-hidden` CSS, title/lang/iframe, custom-widget keyboard handler, focus ring, img/SVG/chart markup, captions/transcript, labelled form hint, live-region alert, native `<dialog>`), the Content Visibility Decision Matrix, and the Live Region Urgency Table. Open with `muse.read` when implementing one of these patterns and you need exact markup or a table.
- `~/workspace/custom-skills/modern-web-guidance/guides/accessibility/accessible-generated-content.md` — CSS generated-content alt text in depth. Open when using `content:` for meaningful icons/text.
- `~/workspace/custom-skills/modern-web-guidance/guides/visual-design/color.md`, `~/workspace/custom-skills/modern-web-guidance/guides/visual-design/typography.md`, `~/workspace/custom-skills/modern-web-guidance/guides/ui-behaviors/motion.md` — color/contrast/forced-colors, typography, and motion-preference guidance referenced in §9. Open with `muse.read` when the task touches those areas.
