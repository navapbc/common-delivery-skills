# Copilot UAT practice run

A 14-second recording from the practice run in [`prompts/uat-testing.md`](../../prompts/uat-testing.md#try-it-first-a-practice-run-on-github). The GitHub Copilot app ran the two practice prompts on GitHub's public test repo, [octocat/Hello-World](https://github.com/octocat/Hello-World), while signed out: it opened the repo, scrolled to the README, opened the Issues tab and searched for "test".

| File | What it is |
| --- | --- |
| `uat-practice.mp4` | The video, H.264, 1280×720, no sound, 270 KB |
| `uat-practice.gif` | The same run as a GIF, 800 pixels wide, 690 KB, for a pull request or chat |

![GitHub's octocat/Hello-World repo: the page loads, scrolls to the README, opens the Issues tab and filters the list by searching for test.](uat-practice.gif)

Playwright starts recording before the first page loads, so the raw video opened on about a second of white. That part was cut with ffmpeg. The recording prompts now ask Copilot to do the same.
