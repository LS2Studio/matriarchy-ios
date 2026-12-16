# MATRIARCHY — Product requirements (v0.1)

## Vision
Return to Your Power. A luxury feminine spiritual lifestyle app for women exploring sacred practices, Psalm magic, ancestral wisdom, astrology and intentional living. A sanctuary for spiritual self-determination rather than a conventional devotional or horoscope app. The brand principles are Reclaim, Remember, Align, Manifest and Rise.

## Primary experience
A user opens the app, sees the day's symbolic cosmic context, chooses an intention, receives a relevant practice, follows its steps, reflects privately, and optionally schedules a reminder. No promised supernatural outcomes; meaningful action and reflection are encouraged.

## Feature map
| Feature | Scope |
|---|---|
| Today / Daily Alignment | Daily intention, planetary day, lunar context when validated, suggested Psalm and ritual, journal prompt, reminders |
| Sacred 150 | Searchable 150-Psalm library with licensed scripture, themes, spiritual applications, attribution, cultural provenance and related practices |
| Grimoire | Guided ritual cards, candle practices, petitions, cleansing baths, oils, favorites and materials checklists |
| Cosmic Wisdom | Lunar calendar, planetary days, astrology education, optional personal natal chart and transits |
| Apothecary | Candle color, herbs, oils and crystals; safety and cultural context |
| Ancestral Wisdom | Educational Hoodoo, rootwork and folk tradition content with respectful provenance |
| Divine Feminine | Intuition, boundaries, confidence, self-worth and empowerment practices |
| Sacred Journal / Altar | Private intentions, reflections, ritual history, saved practices, manifestation tracking |
| Oracle / numerology / tarot | Optional reflective guidance, not deterministic advice or predictions |
| Notifications | Opt-in daily guidance, chosen timing, lunar events and ritual reminders; clear settings |
| Membership | Free core content; proposed premium guided journeys and personalization; StoreKit later |

## MVP and first sprint
Sprint 1 is an app foundation, not the full content catalog. Implement native SwiftUI onboarding, accessible tab navigation, Today screen, library previews, journal starter, and notification preferences with meaningful local interactions. Use a small set of clearly labeled original demo practices and verified reference-only Psalm entries; do not imply the full library is present. No real natal chart computation, premium paywall, or external calls yet. Subsequent sprints deliver researched Sacred 150, ritual catalog, verified astronomy and notifications, then membership and launch.

## Proposed navigation
Today; Library (Psalms, Grimoire, Apothecary, Ancestral Wisdom); Cosmos; Journal/Altar; Profile/Settings. Onboarding lets users choose intentions (abundance, love, protection, peace, confidence, purpose, release), choose spiritual interests, skip personal details, and set optional reminder preferences. Notification permission is requested only when enabling reminders.

## Core data
Intentions, practice, psalm entry, content source, material, journal entry, saved item, ritual completion, notification preferences, and optional birth profile. Include stable identifiers, content version, review status and source attribution. Journal and birth information are local by default; deletion should be straightforward. Handle empty, loading, error and offline states.

## Design
Obsidian, amethyst, emerald, antique gold and ivory. Elegant display serif, readable body typography, restrained realistic/celestial art, no imitation of existing interfaces. Keep labels useful and navigation predictable.

## Acceptance criteria for first sprint
- A real Xcode-openable iOS project (document project creation and build steps).
- Launches into onboarding or Today based on persisted preferences.
- All proposed tabs open correctly; empty states and sample content are honest.
- Intentions and favorites persist locally; a private journal entry can be added, edited and deleted.
- Reminder settings change locally and permission is handled gracefully, including denied status.
- No paid dependencies, network requirement, real financial claims or fabricated astrology.
- Clearly report actual test/build results; Mac/Xcode verification pending if unavailable.

## Later release gates
Editorial research and source verification; scripture licensing; validated moon and chart algorithms; privacy policy; safety and accessibility review; purchase/restore testing; App Store review preparation; TestFlight device validation with founder.

## Decisions pending founder review
Final icon/wordmark, app navigation labels, precise launch contents, scripture translation and territories, birth chart depth, final minimum iOS version, pricing, accessibility and privacy/export choices. Proposed pricing discussed earlier is not binding. No new costs approved.
