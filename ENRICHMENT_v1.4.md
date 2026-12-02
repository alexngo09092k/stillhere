# Still Here — Enrichment v1.2.0 (Rule 4.1 depth pack 2)

Built on Care / quotes / achievements / weekly reflection already in 1.1.x.

## Goal

Make AppGallery Rule 4.1 rejection unlikely by showing **multiple differentiated, useful content types**:

1. Mood check-in + reflective journal prompts  
2. Timed guided self-care sessions (breathing, grounding, gentle)  
3. Weekly insight + On This Day  
4. Original inspiration quotes (mood-aware)  
5. Achievements / milestones across check-in, notes, guided practice  

## What changed in 1.2.0

### Self-care library (`self_care_content.dart`)
- **Breathing:** added Physiological sigh  
- **Grounding:** added Name the feeling, Mini body scan  
- **Gentle:** added Three good things, One-line release, Mindful steps  
- Mood-aware `forStatus()` maps to richer session sets  

Total guided ideas is now clearly multi-category (not a single feature).

### Journal prompts
- Expanded general / ok / share / selfCare pools (ARB + `journal_prompts.dart`)  
- Tapping a prompt increments local “prompt uses” for achievements  

### Quotes
- More original multilingual lines in general / ok / share / selfCare  

### Achievements
- New: first guided session, 5 guided sessions, all three mood types, reflective writer (prompt uses)  
- Completion of guided sessions tracked in `LocalStorage`  

### Storage
- `guided_sessions_count`, `prompt_uses_count` in `LocalStorage`  
- Increment on session finish / prompt insert  

### Listing
- Update `APPGALLERY_LISTING_4_1.md` with v1.2 narrative  
- Version: **1.2.0+6**

## Resubmit checklist

1. `flutter pub get`  
2. `flutter gen-l10n` (if you regenerate; generated files were patched for new keys)  
3. `flutter analyze`  
4. `flutter test` (if any)  
5. New screenshots: Care library list, a running guided session, check-in prompt, Home weekly/on-this-day, achievements  
6. Paste Review notes from `APPGALLERY_LISTING_4_1.md`  
7. Full description EN + VI updated  

## Reviewer-facing one-liner

Still Here is a local-first wellbeing companion with **guided timed self-care sessions**, **mood-aware journal prompts**, **weekly reflection**, **on-this-day memories**, **original inspiration**, and **milestones** — not a single-feature or template app.
