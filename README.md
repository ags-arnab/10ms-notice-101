# Notice 101

[![Tests](https://github.com/ags-arnab/10ms-notice-101/actions/workflows/test.yml/badge.svg)](https://github.com/ags-arnab/10ms-notice-101/actions/workflows/test.yml)

A notice board on a single screen. Unread notices stand out, tapping a notice opens it in place and marks it read at once, and a failed save rolls back with a Retry.

Screen recording, 30 seconds: [docs/notice_101.mp4](docs/notice_101.mp4)

Android APKs are on the [latest release](https://github.com/ags-arnab/10ms-notice-101/releases/latest). The debug APK has the bug icon for the error state and the failed save, the release APK does not.

| Notices | Notice opened | Save failed |
| --- | --- | --- |
| <img src="docs/screenshots/01_notices.png" width="230"> | <img src="docs/screenshots/02_notice_opened.png" width="230"> | <img src="docs/screenshots/03_save_failed.png" width="230"> |

| Loading | Empty | Error |
| --- | --- | --- |
| <img src="docs/screenshots/04_loading.png" width="230"> | <img src="docs/screenshots/05_empty.png" width="230"> | <img src="docs/screenshots/06_error.png" width="230"> |

| All caught up | Dark mode | Bangla |
| --- | --- | --- |
| <img src="docs/screenshots/07_caught_up.png" width="230"> | <img src="docs/screenshots/08_dark.png" width="230"> | <img src="docs/screenshots/09_bangla.png" width="230"> |

| Category filter | Attachment tag | Swipe | Undo |
| --- | --- | --- | --- |
| <img src="docs/screenshots/10_category_filter.png" width="170"> | <img src="docs/screenshots/11_attachment.png" width="170"> | <img src="docs/screenshots/12_swipe.png" width="170"> | <img src="docs/screenshots/13_undo.png" width="170"> |

All screenshots and the recording are from one phone, the iPhone 18 Pro simulator on iOS 27. They were taken just after midnight, so every notice says Yesterday. During the day the newer ones say 2 h ago and so on.

## How to run

Flutter 3.50.2 on the stable channel, Dart 3.14.2.

```bash
flutter pub get
dart run build_runner build
flutter run
```

The generated files (`*.g.dart`, `*.freezed.dart`) are not in the repo, so the `build_runner` step is needed before the first run.

```bash
flutter analyze
flutter test
```

Every push to `main` runs the same checks on GitHub Actions, with a format check first. A version tag builds both APKs and attaches them to a release.

## How to see each state

Every mock call waits 5 seconds. The value is `mockDelay` in `lib/core/utils/app_durations.dart`.

| State | How to get it |
| --- | --- |
| Loading | Start the app. The skeleton stays for the 5 seconds. |
| Empty | In `lib/features/notices/data/mock/mock_notice_adapter.dart`, inside `_getNotices`, comment out the line `notices = store.values.toList();` and hot restart. |
| Error | Tap the bug icon in the app bar, then pull to refresh. The bug icon makes the next call fail once and is only there in debug builds. Retry loads the list again. |
| Error by going offline | Turn on airplane mode and pull to refresh. The mock asks `connectivity_plus` before it answers. Turn it off again and tap Retry. |
| Save failed | Tap the bug icon, then open an unread notice. After 5 seconds it goes back to unread and a snackbar offers Retry. |
| All caught up | Tap Mark all read, then the Unread chip. |
| Bangla | Tap the language icon in the app bar. |
| Dark mode | Follows the system setting. |

Where it was checked. Every state above on the iPhone 18 Pro simulator, iOS 27. On an Android 16 emulator, the cold start with the loading skeleton, the list and the offline error with Retry in English, then a failed save and the swipe with its Undo offer in Bangla. The iOS simulator shares the Mac's network, so the offline check was done on Android only.

## Key decisions

The brief is silent or says two things in a few places. This is what I chose.

| Topic | What the brief says | What I did |
| --- | --- | --- |
| Mock delay | 5 seconds in Must have, about half a second in the Mock API section | 5 seconds, in one constant. |
| Notice count | 12 notices, but the starter JSON has 5 | Wrote 7 more in the same shape, in both languages. |
| `published_at` | Only a time, while the wireframe shows 2 h ago and Yesterday | Read it as a time today. If it is still ahead of the clock, read it as yesterday. Newest first. |
| Unread count badge | Required, but not drawn | A count on the Unread chip, hidden at zero. |
| Error state | Turn off the internet in one place, a debug switch in another | Both. The debug switch fails the next call once, and the mock checks the connection before answering. |
| Unread filter | The API has `filter=unread`, and every call costs 5 seconds | Fetch once and filter in a provider, so the chips answer at once. The mock still supports the param and a test covers it. |
| Category chips | A bonus, but drawn in the wireframe | Built. Filtered on the device, the API has no category filter. |
| Marking unread | The API has no unread call, and the swipe bonus needs one | Added `POST /notices/{id}/unread` to the mock. |
| Failed save | The wireframe shows the card closed again | The card closes on failure and Retry opens it and saves again. |
| Loading skeleton | The wireframe draws a tile and two lines per row, with no card and no chips | The skeleton mirrors the real screen. Chip placeholders sized from the real labels, and card shaped rows with the same size and spacing as a notice card, so nothing moves when the list arrives. It holds still when the system has animations turned off, and a screen reader gets one Loading notices label. |

How the code is built.

- **Layers.** `features/notices/{data,domain,presentation}`. Presentation only knows the abstract `NoticeRepository` in domain. The real repository, the Dio adapter and the preferences are provider overrides in `main.dart`, so the shared network and storage code never imports the feature, and screens never import data.
- **Optimistic save.** The notice changes in the state first, then the save runs. On failure only that notice is set back, in the latest state. I do not restore an old copy of the list, because two saves can overlap during the 5 seconds and that would undo one that worked.
- **Double taps.** The notifier keeps the ids that have a save in flight. A second call for the same id returns early, so one request goes out.
- **Read state.** Saved with `shared_preferences` only after a save succeeds. The mock starts from the saved flags, so the state survives a restart.
- **Retry.** Riverpod's automatic retry is off. A failed load shows the error once and the Retry button decides.
- **Constants.** Every colour, size, duration, string key and icon lives in `lib/core/utils`, one file per kind. Widgets read them through the theme and theme extensions.
- **Unread without colour.** An unread card has a New label, a bold title and a stronger border, and a screen reader says Unread first.

## What I cut

No bonus was skipped. These are the shortcuts and limits.

- The attachment tag only shows that a link exists. It does not open it.
- The swipe works by touch only. There is no screen reader action for it.
- Undo shows up when the save lands, about 5 seconds after the swipe. Earlier it would hit the save still running.
- While a notice has a save running, another tap or swipe on it is ignored, and Mark all read skips it.
- The language switch is my addition. Once used, the app keeps that language and stops following the device.
- Text scaling stops at 2 times, and at 1.3 times in the app bar, so nothing overflows.
- Contrast. The brief's primary colour on white is 3.7 to 1. The small time line on a read card is 2.7 to 1 in light mode and 3.4 to 1 in dark. Read cards are meant to fade, but this is below what I would ship.
- The time label is worked out when the card builds. It does not tick while the screen stays open.
- The chip placeholders assume there are unread notices. When everything is read the Unread chip is narrower, and on some screen widths the chips then take one row less and the cards move up once.
- Tests cover the repository and the providers, 34 in total. There are no widget tests.
- Not checked: a real phone, only the simulator and the emulator. A real screen reader pass.

## With more time

To make it sturdier.

- Keep the last list on the device, so a cold start shows the notices at once and refreshes behind them. The skeleton would then show only on the first launch.
- Queue a save that failed for no connection and send it when the connection is back. Today the user has to press Retry.
- Widget tests for the card states and the three screen states, and one integration test that opens a notice, fails the save and retries.
- Run it on a real Android phone and an iPhone, with TalkBack and VoiceOver.

To make it feel better.

- Haptics. A light tick when a swipe passes the point where it counts, a soft tap when a save lands and a stronger one when it fails.
- Animate the list. A card that leaves the Unread filter would slide out, the count on the chip would roll to the new number, and the skeleton would fade into the list.
- Fix the contrast of the time line on read cards.

More features.

- Open the attachment link inside the app.
- A screen reader action for mark read and unread, so the swipe is not touch only.
- Group the notices by day and add search, for when the list grows past 12.

## AI usage log

I used an AI coding assistant. Every prompt is in [AI_PROMPTS.md](AI_PROMPTS.md), in order.
