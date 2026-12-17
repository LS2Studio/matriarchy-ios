# MATRIARCHY · Sprint 1

Open MATRIARCHY.xcodeproj in Xcode 16 or later. Select the MATRIARCHY scheme and an iPhone simulator running iOS 17 or later, then Run. For a physical device choose a signing team and confirm the provisional bundle ID. No packages, API keys or network access are required.

```sh
python3 generate.py
xcodebuild -project MATRIARCHY.xcodeproj -scheme MATRIARCHY -destination 'generic/platform=iOS Simulator' build
```

The checked-in project was created with generate.py (Python 3.9+). Regenerate after adding or removing Swift files under Matriarchy. Change build settings in the generator first. Xcode 16 provides the Entry macro. The deployment target and iPhone layout await founder validation.

## Manual acceptance checks

1. Launch offline on a fresh install. Confirm no permission prompt. Choose Release and Rituals, begin, relaunch and check Today shows Psalm 55 and Unclench.
2. Switch intention, find the matching Psalm by number, expand it and save. Confirm Favorites survives relaunch and removal works. Check empty searches and both upcoming collections.
3. Select a Sunday and Monday in Cosmos. Expect Sun and Moon weekday symbolism respectively and no phase or transit claims.
4. Save a nonempty reflection, edit, relaunch, cancel deletion, then confirm deletion. Check the app switcher hides journal content. SwiftData uses the local sandbox with CloudKit disabled. OS backups and device access are separate privacy considerations. Drafts are unsaved.
5. On device, test permission refusal, Settings recovery, daily delivery with the app backgrounded, cancellation, rescheduling, timezone and DST transitions. The reminder contains no personal content.
6. Navigate all tabs with VoiceOver, largest text, Reduce Motion and a small screen. Check graphical calendar, keyboard dismissal, contrast, focus order and tap targets.

Original practices use no materials. No birth data is collected. Scripture text, researched traditions, lunar calculations, payments, final artwork and launch are outside this build.
