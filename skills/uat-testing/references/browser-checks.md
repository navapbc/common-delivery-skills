# No-code browser checks

These checks come from the open-source [Front-End Checklist](https://frontendchecklist.io/) (MIT license, by David Dias). We picked the rules that **anyone can verify with a browser and keyboard**, with no code or developer tools, and rewrote them as plain "how to check" steps.

The priority follows the Front-End Checklist: **Critical > High > Medium > Low**. Run every Critical and High check on each key page.

## Keyboard and focus ([Accessibility](https://frontendchecklist.io/rules/accessibility))

| # | Priority | Check | How to check | Passes if |
| --- | --- | --- | --- | --- |
| K1 | Critical | Everything works with a keyboard | Put the mouse aside. Press **Tab** to move forward, **Shift+Tab** to move back, and **Enter** or **Space** to activate. | You can reach and use every link, button, field and menu. |
| K2 | High | You can always see where you are | Tab through the page. | Every focused item has a clear outline or highlight. |
| K3 | High | Tab order makes sense | Tab through the page. | Focus moves in reading order, top to bottom and left to right, with no jumping around. |
| K4 | High | "Skip to main content" link | Load the page and press **Tab** once. | A skip link appears and jumps past the menu. |
| K5 | High | Focus isn't hidden | Tab through a long page. | Sticky headers or pop-ups never cover the focused item. |
| K6 | High | Pop-ups can be closed | Open any dialog or menu and press **Esc**. | It closes and focus returns to where you were. |

## Zoom, text size and screen size ([Accessibility](https://frontendchecklist.io/rules/accessibility), [CSS](https://frontendchecklist.io/rules/css))

| # | Priority | Check | How to check | Passes if |
| --- | --- | --- | --- | --- |
| Z1 | Critical | Works at 400% zoom | Press **Cmd/Ctrl and +** until zoom is 400%. | All content and buttons are still usable and nothing is cut off. You only scroll up and down. |
| Z2 | High | Larger text works | Set browser text size to the largest. In Chrome, go to Settings → Appearance → Font size. | No text overlaps or disappears. |
| Z3 | High | Phone portrait and landscape | Open the page on a phone, or make the browser window narrow. Rotate the phone. | The page works both ways. |
| Z4 | High | Pinch-to-zoom works on phone | Pinch out on a phone. | The page zooms in. |
| Z5 | Medium | No sideways scrolling | Narrow the window to phone width. | You never have to scroll left and right to read. |
| Z6 | Medium | Pop-ups don't block mobile | Open the page on a phone. | Cookie banners and sign-up prompts don't cover the main content. |

## Forms ([Accessibility](https://frontendchecklist.io/rules/accessibility))

| # | Priority | Check | How to check | Passes if |
| --- | --- | --- | --- | --- |
| F1 | Critical | Every field has a visible label | Look at each field. | The label stays visible while you type. Placeholder text alone doesn't count. |
| F2 | High | Errors are clear | Submit the form with required fields empty and with wrong formats. | Each error says what's wrong and how to fix it, appears next to the field and doesn't rely on color alone. |
| F3 | High | You don't retype things | Go through a multi-step form. | Information you already entered isn't asked for again. |
| F4 | High | Timeouts warn you | Leave a form idle for the session timeout. Ask the team how long it is. | You get a warning with an option to extend, and you don't lose your entries. |
| F5 | Medium | Pasting works | Paste into fields, including password and confirmation fields. | Paste is allowed. |
| F6 | Medium | Clicking a label focuses its field | Click the label text. | The cursor moves into that field, or the checkbox toggles. |

## Content and readability ([Accessibility](https://frontendchecklist.io/rules/accessibility))

| # | Priority | Check | How to check | Passes if |
| --- | --- | --- | --- | --- |
| C1 | Critical | Images have descriptions | Ask the dev team for an alt-text report, or turn on a screen reader (C6). | Meaningful images have descriptions. Decorative images are skipped. |
| C2 | High | Text is readable against its background | Look for light gray text, text on photos and colored buttons. Use a free contrast checker such as [WebAIM](https://webaim.org/resources/contrastchecker/) if you're unsure. | Text is easy to read. Normal text has a contrast ratio of at least 4.5:1. |
| C3 | High | Links say where they go | Read each link by itself. | There's no "click here" or "learn more" without context. |
| C4 | High | Color isn't the only signal | Look at errors, required fields and status labels. | Each also uses text or an icon, not just red or green. |
| C5 | Medium | Plain language | Read the page as a first-time user would. | Short sentences and everyday words. Any acronym is spelled out on first use. |
| C6 | High | Screen reader basics (optional, needs practice) | On Mac, press **Cmd+F5** for VoiceOver. On Windows, use [NVDA](https://www.nvaccess.org/) (free). Tab through the page. | Buttons and fields are announced with sensible names. |

## Media ([Accessibility](https://frontendchecklist.io/rules/accessibility))

| # | Priority | Check | How to check | Passes if |
| --- | --- | --- | --- | --- |
| M1 | High | No autoplay | Load the page. | No video or audio starts by itself. |
| M2 | High | Videos have captions | Play each video. | Captions are available and accurate. |

## Errors, navigation and polish ([HTML](https://frontendchecklist.io/rules/html), [CSS](https://frontendchecklist.io/rules/css))

| # | Priority | Check | How to check | Passes if |
| --- | --- | --- | --- | --- |
| E1 | Medium | Helpful "page not found" | Type a made-up URL on the site, such as `/abc123`. | A friendly 404 page with a way back appears. |
| E2 | Medium | Help is in the same place | Visit several pages in a flow. | Help and contact links appear in a consistent spot. |
| E3 | Medium | Browser tab icon and title | Look at the browser tab. | The site icon shows, and the title names the page and site. |
| E4 | Medium | Printing works | Press **Cmd/Ctrl+P** on key pages, such as confirmation pages. | The print preview is readable and leaves out menus. |
| E5 | Low | Dark mode is OK | Switch your computer to dark mode and reload. | The page is still readable. It may stay light, but nothing should become invisible. |

## Ask the dev team to confirm

These need code or developer tools. List them in the UAT plan for the dev team rather than the PM:

- HTML validation, page language, character encoding and doctype ([HTML rules](https://frontendchecklist.io/rules/html))
- Correct ARIA roles and form-label wiring ([Accessibility rules](https://frontendchecklist.io/rules/accessibility))
- Performance and Core Web Vitals ([Performance rules](https://frontendchecklist.io/rules/performance))
- Security headers and HTTPS settings ([Security rules](https://frontendchecklist.io/rules/security))
- Privacy and cookie handling ([Privacy rules](https://frontendchecklist.io/rules/privacy))
- SEO metadata ([SEO rules](https://frontendchecklist.io/rules/seo))
- Automated accessibility scan, such as axe or Lighthouse, and the full [Launch Checklist](https://frontendchecklist.io/checklists/launch-checklist)
