# Copilot accessibility practice run

A 32-second recording from the accessibility practice run in [`prompts/uat-testing.md`](../../prompts/uat-testing.md#try-it-first-a-practice-run-on-a-w3c-demo). The GitHub Copilot app ran the two practice prompts on W3C's [Before and After Demonstration](https://www.w3.org/WAI/demos/bad/), a public demo built with accessibility problems on purpose. It tabbed through the inaccessible home page and recorded it with Playwright, with a caption bar naming each Tab stop.

| File | What it is |
| --- | --- |
| `a11y-practice.mp4` | The video, H.264, 1280×720, no sound, 460 KB |
| `a11y-practice.gif` | The same run as a GIF, 800 pixels wide, 1.8 MB, for a pull request or chat |

![W3C's inaccessible demo page. A caption bar names each Tab stop, from Tab 1, a link to skip to the demo page, to Tab 14, the quick menu. From Tab 15 the bar turns red and reads: focus left the page content.](a11y-practice.gif)

What it shows: Tabs 1 to 14 move through the skip link, the demo's navigation and the quick menu. From Tab 15, focus leaves the page content, so a keyboard user can't see where they are. A person would still check this with a screen reader before calling the page done.
