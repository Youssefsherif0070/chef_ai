🍳 ChefAI — Your AI Cooking Companion

A smart Flutter mobile application that combines global recipe discovery with AI-powered recipe generation. Cook smarter with personalized suggestions from your available ingredients.

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.x-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## ✨ Features

- 🤖 **AI Kitchen** — Chat with AI or add ingredients to get personalized recipes
- 🌍 **Global Recipes** — Explore 26 international cuisines
- 📊 **Nutrition Info** — Complete nutritional analysis for every recipe
- 💾 **Save Favorites** — Store your favorite recipes locally
- 🌐 **Bilingual** — Full English + Egyptian Arabic support with RTL
- 🎨 **Dark/Light Mode** — Beautiful themes for any preference

📱 Screenshots

<p align="center">
  <img src="screenshots/home.png" width="200" />
  <img src="screenshots/explore.png" width="200" />
  <img src="screenshots/ai_kitchen1.png" width="200" />
  <img src="screenshots/ai_kitchen2.png" width="200" />
  <img src="screenshots/saved_1.png" width="200" />
  <img src="screenshots/saved_2.png" width="200" />
  <img src="screenshots/profile.png" width="200" />
   <img src="screenshots/ai_arabic.png" width="200" />
  <img src="screenshots/light_mode.png" width="200" />
  <img src="screenshots/recipe_1.png" width="200" />
    <img src="screenshots/recipe_2.png" width="200" />
</p>

🛠️ Tech Stack

- **Framework:** Flutter (Dart)
- **State Management:** Provider
- **Navigation:** GoRouter
- **AI:** Groq API (Llama 3.3 70B)
- **Recipes API:** TheMealDB
- **Local Storage:** SharedPreferences
- **Architecture:** Feature-based Clean Architecture

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or later)
- Dart SDK (3.0.0 or later)
- Android Studio / VS Code
- A physical device or emulator

### Installation

1. **Clone the repository**
   \`\`\`bash
   git clone https://github.com/YOUR_USERNAME/chef_ai.git
   cd chef_ai
   \`\`\`

2. **Install dependencies**
   \`\`\`bash
   flutter pub get
   \`\`\`

3. **Set up environment variables**

   Create a `.env` file in the root directory:
   \`\`\`env
   GROQ_API_KEY=your_groq_api_key_here
   \`\`\`

   Get your free Groq API key from: [Groq Console](https://console.groq.com/keys)

4. **Run the app**
   \`\`\`bash
   flutter run
   \`\`\`

## 📂 Project Structure

\`\`\`
lib/
├── core/
│ ├── constants/ # Colors, text styles
│ ├── localization/ # EN + AR translations
│ ├── network/ # API client
│ ├── routing/ # GoRouter setup
│ ├── theme/ # Dark/Light themes
│ ├── utils/ # Helpers
│ └── widgets/ # Reusable widgets
│
└── features/
├── splash/
├── onboarding/
├── auth/
├── home/
├── explore/
├── ai_kitchen/
├── saved/
└── profile/
\`\`\`

## 🎨 Design System

- **Primary:** #FF8A3D (Orange - Food accent)
- **Secondary:** #22D3EE (Cyan - AI accent)
- **Background:** #0F1115 (Dark)
- **Font:** Inter (Google Fonts)

## 🤖 AI Integration

ChefAI uses **Groq API** with the **Llama 3.3 70B** model for:

- Recipe generation from ingredients
- Cooking advice and Q&A
- Nutritional information
- Multi-language support

## 🌍 Localization

Currently supports:

- 🇬🇧 English
- 🇪🇬 Egyptian Arabic (with full RTL support)

## 📈 Roadmap

- [ ] Firebase Authentication
- [ ] Search functionality
- [ ] Meal planning feature
- [ ] Shopping list auto-generation
- [ ] Push notifications
- [ ] Social sharing
- [ ] Offline mode

## 🎓 About This Project

This project was developed as part of my graduation project at **National Telecommunication Institute (NTI)** — Mobile App Development track.

## 👨‍💻 Author

**[Youssef Sherif]**

- LinkedIn: [Youssef Sherif](https://www.linkedin.com/in/youssef-sherif007/)
- GitHub: [@Youssefsherif0070](https://github.com/Youssefsherif0070)

---

⭐ If you like this project, give it a star!
