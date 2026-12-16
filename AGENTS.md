# MATRIARCHY — Project instructions

## Product identity (do not silently change)
- Product name: MATRIARCHY
- Tagline: Return to Your Power.
- Organization: Lexis Sapphire Studio (LS2Studio)
- Mission: Help women reclaim spiritual autonomy through sacred practices, feminine wisdom, ancestral knowledge and intentional living.
- Read PRD.md before implementation. Preserve agreed requirements, repository metadata and existing work. Ask the product owner before changing scope, branding, pricing, target audience, data handling or adding paid services.

## Engineering
- Build an original native iOS app with SwiftUI; use SwiftData for private on-device persistence, UserNotifications for optional local reminders and StoreKit 2 for future purchases.
- Proposed minimum iOS 17; validate against the founder's Xcode and device targets before release.
- Offline-first; no paid APIs, analytics SDKs, remote account system, secrets, or third-party dependencies without approval.
- Use modular feature folders, typed models, dependency injection for date/time/notification services, stable IDs and deterministic fixtures.
- Never claim native builds or tests passed unless actually executed; supply exact commands and blockers. Avoid manual edits to generated files where a supported project workflow exists.
- Work on a feature branch; submit a pull request for founder review. Do not merge or deploy without approval.
- Provide accessibility labels, Dynamic Type, sufficient contrast, reduced-motion support, VoiceOver-friendly navigation and responsive layout.

## Brand
Premium, original, feminine spiritual sanctuary. Obsidian #151019, Amethyst #35213F, Emerald #163D32, Antique Gold #CBA76A, Ivory #F0E4D1. Elegant serif display typography with readable system body type. Use restrained celestial imagery and thoughtful haptics. Design for usability, not decorative clutter. Never imply affiliation with another app or copy its UI.

## Content and privacy
- Do not fabricate historical claims or research sources. Every traditional practice needs provenance and review status; clearly label original and modern interpretations. Distinguish Hoodoo, rootwork, Christian/Jewish Psalm traditions and astrology rather than treating them as interchangeable.
- Scripture must have verified license and attribution for the intended territories; no unlicensed translation import. Sample content is not a completed Sacred 150 library.
- Present spiritual and astrological guidance as symbolic and reflective, not factual predictions or guarantees of health, protection, love or wealth. Avoid coercive rituals and fear-based messages. Include candle/fire, ingredient and allergy precautions where appropriate.
- Private journal and birth information stay on device by default; do not log or upload personal data. Make notifications opt-in with discreet previews, configurable times and clear opt-out.
- Real lunar or birth-chart data must be validated against reliable ephemerides, with timezone and DST handling. Clearly label fixtures and unsupported calculations; don't invent personalized placements.
- Do not implement payment or launch before owner review, content review and required testing.

## Definition of done
Every pull request includes scope, screenshots if available, test results or explicit limitations, accessibility checks, unresolved questions, and confirmation that no paid services or unintended scope changes were introduced.
