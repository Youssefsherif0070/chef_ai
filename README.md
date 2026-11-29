# 🍳 ChefAI — AI Cooking Companion

A Flutter app that pairs global recipe browsing with an AI chef. Browse dishes from 26 cuisines, ask for a recipe made from the ingredients you already have, and keep the ones you like, in English or Egyptian Arabic, light or dark.

<p align="center">
  <img src="screenshots/home.jpeg" width="200" alt="Home screen" />
  <img src="screenshots/explore.jpeg" width="200" alt="Explore cuisines" />
  <img src="screenshots/ai_kitchen1.jpeg" width="200" alt="AI Kitchen" />
  <img src="screenshots/recipe_1.jpeg" width="200" alt="Recipe details" />
  <img src="screenshots/saved_1.jpeg" width="200" alt="Saved recipes" />
  <img src="screenshots/light_mode.jpeg" width="200" alt="Light theme" />
</p>

## 🎨 Design

![Dark theme overview](screenshots/overview_dark.jpeg)

![Light theme overview](screenshots/overview_light.jpeg)

## ✨ Features

- **AI Kitchen**: chat with the AI chef, or give it a list of ingredients and get a full recipe back in the language you picked.
- **Global recipes**: 26 cuisines from TheMealDB, with ingredients, measures and step-by-step instructions.
- **Search**: find recipes by name from the home screen.
- **Saved recipes**: explored and AI-generated recipes kept on the device.
- **Bilingual**: English and Egyptian Arabic with full RTL layout.
- **Light and dark themes**, remembered between launches.

## 🛠 Tech stack

| Area | Choice |
| --- | --- |
| Framework | Flutter (Dart 3) |
| State management | Provider |
| Navigation | go_router |
| AI | Groq API, `openai/gpt-oss-120b` |
| Recipes | TheMealDB (free tier) |
| Local storage | shared_preferences |
| Architecture | Feature-first: `core/` shared code, one folder per feature |

## 🚀 Getting started

**Prerequisites:** Flutter SDK 3.x, Dart 3.x, Android Studio or VS Code, a device or emulator.

```bash
# 1. Clone
git clone https://github.com/Youssefsherif0070/chef_ai.git
cd chef_ai

# 2. Create your .env file in the project root
#    GROQ_API_KEY=your_groq_api_key_here

# 3. Install packages and run
flutter pub get
flutter run
```

Get a free Groq key at [console.groq.com/keys](https://console.groq.com/keys).

> `.env` is declared as an asset in `pubspec.yaml`, so the build stops with a missing-asset error if the file is not there. Create it before `flutter pub get`.

## 📦 Download

A release APK is available under [Releases](https://github.com/Youssefsherif0070/chef_ai/releases). The AI features need an internet connection.

## 🔐 API key notes

- `.env` is git-ignored; only `.env.example` is committed.
- If a key ever leaks, rotate it in the Groq console. Removing it from a commit is not enough.
- Anything bundled into a release APK can be extracted, including a key in an asset file. For a production release, put the key behind a small proxy (for example a Cloudflare Worker) instead of shipping it inside the app. This repository is a portfolio build, not a production deployment.

## 📂 Project structure

```
lib/
├── core/
│   ├── constants/      colors, text styles
│   ├── localization/   English + Arabic strings
│   ├── network/        API client, endpoints, exceptions
│   ├── routing/        go_router setup
│   ├── theme/          light and dark themes
│   ├── utils/          helpers, snackbars
│   └── widgets/        shared widgets
├── features/
│   ├── splash/
│   ├── onboarding/
│   ├── auth/
│   ├── home/
│   ├── explore/
│   ├── ai_kitchen/
│   ├── saved/
│   ├── recipe_details/
│   └── profile/
└── main.dart
```

## 🧪 Tests

```bash
flutter analyze
flutter test
```

## ⚠️ What is real and what is demo

- Sign-in and sign-up are local demo screens: they validate the form, then open the app. No account is created and nothing is sent to a server.
- Recipe data (ingredients, measures, steps) comes from TheMealDB. Nothing on a recipe card is invented.
- Nutrition numbers in AI-generated recipes are model estimates, not lab values.
- The release APK is built and tested on an Android device, but it is not published on Google Play.

## 🗺 Roadmap

- [x] Search across recipes
- [ ] Real authentication (Firebase Auth) so saved recipes follow the account
- [ ] Meal planning and a generated shopping list
- [ ] Push notifications and offline caching
- [ ] Google Play listing

## 👨‍💻 Author

**Youssef Sherif**, Flutter developer, Tanta, Egypt

- GitHub: [@Youssefsherif0070](https://github.com/Youssefsherif0070)
- LinkedIn: [Youssef Sherif](https://www.linkedin.com/in/youssefsheriff0/)

This project was the final project of the NTI Flutter mobile development training program.

---

⭐ If you like the project, give it a star.
