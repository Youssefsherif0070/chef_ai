# ChefAI — Google Play & Real-User Readiness Checklist

Status as of the redesign branch. Nothing below has been executed against
Google Play; this is the gap list.

## Blocking (must fix before any real users)

- [ ] **Groq API key ships inside the app.** `.env` is bundled as an asset,
      so anyone can extract the key from the APK and abuse the Groq quota.
      Real fix: a small backend proxy holding the key. Until then, do not
      distribute the APK publicly.
- [ ] **Auth is fake.** Login and sign-up navigate to the app without
      verifying anything, and there is no account system. Decide: real
      auth (Firebase Auth etc.) or remove the auth screens and keep guest
      mode only.
- [ ] **Upload signing key.** Generate the keystore (see
      android/key.properties.template), back it up safely, and stop using
      debug signing for release builds.
- [ ] **Privacy policy URL.** Play Console requires one; the app collects
      input (ingredients, chat) that is sent to Groq's API, so the policy
      must disclose that third-party processing.
- [ ] **Data safety form** in Play Console, consistent with the above.

## Important (quality gate)

- [ ] Build and test the release artifact: `flutter build apk --release`
      (minify + shrink are now enabled — verify AI chat, images and saved
      recipes on a real device).
- [ ] Add real tests (only the default widget test exists).
- [ ] App icon: confirm adaptive icons are set for Android 13+ themed
      icons.
- [ ] Store listing: screenshots per locale (EN + AR), short/full
      description, feature graphic 1024x500.
- [ ] Content rating questionnaire (IARC).
- [ ] Target a current Android API level (Play requires recent targetSdk).
- [ ] Decide on TheMealDB free key limits for production traffic.

## Nice to have

- [ ] CI (GitHub Actions: analyze + test + build).
- [ ] Crash reporting (Firebase Crashlytics) before launch.
- [ ] Analytics to see which AI features are actually used.
