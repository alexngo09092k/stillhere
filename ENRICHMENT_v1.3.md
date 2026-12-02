# Still Here — Enrichment v1.1.3 (Rule 4.1 depth pack)

Built on top of Care / quotes / achievements already in 1.1.x.

## What changed in this pack

1. **Weekly Reflection** — Home weekly card now includes a rotating reflection question (5 prompts, week-based).
2. **On This Day** — Home shows past check-ins on the same month-day (uses existing `CheckInService.getOnThisDay()`).
3. **Tappable journal prompts** — On Check-in, after choosing a mood, the prompt can be tapped to insert into the note field.
4. **Care tab order** — Mood-aware “Suggestions for today” is shown before generic breathing list; subtitle adapts when today has a check-in.

## Files touched

- `lib/features/home/data/weekly_insight.dart`
- `lib/features/home/presentation/home_page.dart`
- `lib/features/checkin/presentation/checkin_page.dart`
- `lib/features/care/presentation/care_page.dart`
- `pubspec.yaml` → `1.1.3+5`
- `APPGALLERY_LISTING_4_1.md`

## Resubmit checklist

1. `flutter pub get && flutter analyze && flutter test`
2. Build release AAB/APK with upload signing
3. New screenshots: weekly reflection, on this day, tappable prompt, guided session
4. Paste Review notes from `APPGALLERY_LISTING_4_1.md`
5. Update What’s New / full description
