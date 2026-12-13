# AI usage log

Prompts given to the AI coding assistant while building this project, in order.

## 1

I have initialized the flutter app here. From now on create my folder structure the way this command does it, one feature folder with data, domain and presentation inside, and the shared things in core.

```bash
mkdir -p lib/core/{utils,theme,router,network,storage,debug,error,widgets}
mkdir -p lib/features/notices/data/{dto,mock,sources,repositories}
mkdir -p lib/features/notices/domain/{entities,repositories}
mkdir -p lib/features/notices/presentation/{providers,screens,widgets}
mkdir -p assets/mock assets/translations docs/screenshots test/helpers
```

Keep this command in memory, any new feature will follow the same structure. Also no destructive commands, if something has to be deleted ask me first.

Now set up the project. Set the package name correctly too. Add riverpod with the generator, go_router, dio, freezed, json_serializable, easy_localization, shared_preferences, connectivity_plus and intl. Make the lint rules strict in analysis_options.yaml, and add a build.yaml so the json fields are snake case. Register the mock and translations folders as assets and add the generated files to gitignore.

Then set the app icon, there is a PNG icon placed in the folder, Logo_10_minute_school.png. There is also an SVG WebP logo, 10_Minute_School_Logo.svg.webp, use that one for the splash screen. Use flutter_launcher_icons and flutter_native_splash for these. When everything is done run format and analyze, then run the app so I can check the icon and splash.

## 2

Now make a home for every constant before any screen exists. Put all raw values in lib/core/utils, one file for each kind, colors, spacing, sizes, radius, durations, text keys, asset paths, endpoints, storage keys, routes, locales and icons. For icons use the lucide_icons_flutter package and take them only from the icons file. No raw number, color or text anywhere else.

The palette is #0891B2 primary, #E6F6FA for the tinted tiles, #0F2530 for text on light and as the surface on dark, #E5484D for error. Build the light and dark theme from it and style the app bar, cards, chips, snackbar and buttons there, so widgets carry no styling of their own. Add theme extensions so a widget reads context.spacing.lg and not a number.

Set up easy_localization with en.json and bn.json and write every string from the wireframes in both. The app follows the device language and the system light or dark mode.

Add one go_router route. Then build the shared widgets in core/widgets, an icon tile, a state view, a skeleton box that pulses, a filter chip with an optional count, a count badge and a snackbar helper. Put a placeholder notices screen that uses them so I can check the theme and Bangla together.

## 3

Now the data layer. Write the mock data in assets/mock/notices.json, keep the 5 starter notices and add 7 more in the same shape, English and Bangla both, mixed across general, classes and exams, some read and some unread.

Make the Notice entity with freezed, a failure type for network, server and unknown, and an abstract NoticeRepository in domain. The published_at is only a time, so read it as today, and if that time is still ahead of the clock read it as yesterday. Sort newest first.

For the mock API write an adapter for dio that waits 5 seconds and answers the four calls, all notices, only unread, mark one read and mark all read. Keep one line that fills the list, so commenting it out gives the empty state. Add a debug switch that makes the next call fail once, and check connectivity_plus before answering so airplane mode also fails the call.

Save the read flags with shared_preferences only after a save succeeds, so the read state survives a restart.

Then write repository tests against the mock with zero delay, for the list, the unread filter, mark read, the restart, mark all read, the fail switch, no connection and the yesterday rule.

## 4

Now the state. Write the providers with riverpod_annotation in presentation/providers, they import only domain and core. A NoticesNotifier that loads all the notices once, with a refresh that keeps the old list on screen and a retry that shows the loading state again after an error. A NoticeFilterNotifier for the selected chip, an ExpandedNoticeNotifier for the id of the one open card, a filteredNotices provider that gives the list for the current filter and an unreadCount provider for the badge. Fetch everything once and filter in the provider so the chips respond at once. Under the unread filter keep the open notice in the list, or it would vanish the moment it is opened. Keep the automatic retry of riverpod off, and check ref.mounted after every await.

For tests write a FakeNoticeRepository by hand with a shouldFail flag and a few sample notices in test/helpers, no mocking package. Test that it loads the list, the unread filter and the count agree, the open notice stays under the unread filter, a failed load gives one error with no second fetch and retry brings the list back, and refresh keeps the list on screen while it reloads.

## 5

Now build the notices screen from the wireframe. A notice card has the category icon tile, the title, one line with the time and the category, and a New label for unread. Unread should not depend on colour alone, so give it the New label, a bold title and a stronger border. Read cards get regular weight and faded text. Show the time as just now, minutes ago, hours ago or yesterday, and format the numbers with intl so Bangla gets Bangla digits.

For loading show a skeleton of the list. For the other states make an empty view, an all caught up view for the unread filter and an error view with a Retry button. No raw error text on screen. Pull to refresh should work on the list and on the empty views.

Add the filter bar with the All and Unread chips and the count on Unread, and a bug icon in the app bar, only in debug mode, that makes the next call fail. The screen itself only composes named widgets.

Run it on the simulator and check the states the way the brief says, the skeleton for the 5 seconds, the empty view, and the error view with Retry. Check Bangla and dark mode too.

## 6

Now make a notice open in place. Tapping a card shows the full text inside it with a short animation, no navigation. Tapping it again closes it and only one card is open at a time. An open card stays at full strength so the text is easy to read, only closed read cards fade.

Opening an unread notice marks it read at once, the New label goes and the count on the Unread chip drops without waiting for the save. If the save fails set only that one notice back to unread. Do not restore an old copy of the whole list, two saves can overlap during the 5 second delay and that would undo a save that worked. A double tap must send one request.

On failure show a snackbar, Couldn't mark as read with Retry. Follow the save failed wireframe, the card closes again and Retry opens it and saves again.

Add tests for the optimistic read, the rollback, the double tap and a notice that fails twice. Then check on the simulator with the bug icon and Retry, and restart the app to see the read ones stay read. In Bangla keep the long Retry label on the same line as the message.

## 7

Now Mark all read. Put the button in the app bar as in the wireframe, hide it while the list is loading, empty or in error, and disable it when nothing is unread. Every unread card should fade and the count clear at once, then the save runs. If it fails set only those notices back to unread and show a snackbar, Couldn't mark all as read with Retry, in English and Bangla. Share the save and the rollback with the single mark read, so it is written once.

Then harden it so fast tapping or a refresh cannot corrupt the list. A refresh that lands while a save is running must keep that notice read. A save or a rollback must not bring the old list back over the error view or the skeleton. Closing a card must never send a save. When mark all succeeds every notice is read, even one whose own save failed in between.

Add tests for mark all read, its rollback, a second tap while saving, a refresh during a save and a save after a failed refresh. Then check on the simulator, fail a mark all with the bug icon and press Retry, and restart the app.

## 8

Now polish the screen for both languages, both themes and accessibility.

Add a small language switch in the app bar, an icon button with an icon from lucide_icons_flutter and a tooltip that names the other language. It calls setLocale from easy_localization and stays visible on the loading, empty and error screens.

Give each card a proper screen reader label. It should say Unread first when the notice is unread, then the title, the time and the category, say that it is a button and whether it is expanded, and read the body when the card is open.

Check contrast with numbers, not by eye. The Retry text on the dark snackbar is too weak and read cards fade too much, fix both.

Check large text at the biggest simulator size in English and Bangla. Limit the scaling inside the app bar so the title is not pushed out, and limit the whole app at double size.

Fix two bugs. The app bar title is drawn too small, and the failure snackbar never goes away, make it leave after its duration but keep it when a screen reader is on.

Then walk all six screens in English and Bangla, light and dark, on the simulator. Run format, analyze and the tests.

## 9

Now the bonus features, one at a time.

First the category chips, the wireframe already draws them. Add Exams, Classes and General to the same row as All and Unread and let the row wrap. Filter by category in the provider, the API only has the unread filter so leave the repository alone. Add a test for it.

Next the attachment chip. Add a link to two mock notices, and when an open card has a link show a small tag under the body with a paperclip icon from lucide_icons_flutter and the word Attachment. Just show it, nothing opens the link.

Last the swipe to mark read or unread with undo. Swiping a card to the right flips its read state and the card stays in the list. The API has no unread call, so add POST /notices/{id}/unread to the mock and save unread in local storage too. Reuse the same optimistic save and rollback, a failed swipe shows Retry and a saved one shows Undo. A refresh or mark all read in the middle of a save must not undo the swipe, and an open card should never be left unread. Add tests and check on the simulator in both languages.

## 10

First make the loading skeleton mirror the real screen, so nothing moves when the list arrives.

Now the deliverables. Write the README with how to run it, how to see each state, the key decisions, what I cut and what I would do with more time, and link this log from it. Keep it short and honest, name what was not checked. Take screenshots of every screen on the simulator into docs/screenshots, and make a 30 second screen recording that starts from a cold launch. Run it on the Android emulator too, with airplane mode for the error state. Then run format, analyze and the tests one more time, and check that a fresh copy runs by following the README.

## 11

Now add GitHub Actions. One workflow runs the format check, analyze and the tests on main and on pull requests, with the same Flutter version as the README. A second one builds a release APK and a debug APK for each version tag and publishes both as a GitHub release, with short notes that say the debug one has the bug icon. Set the app version to 1.0.0 and stop the release if the tag does not match it. Add a tests badge and a link to the latest release in the README. Check the gitignore so nothing extra goes into the repo, then build the release APK from a clean copy and run it on the emulator first.
