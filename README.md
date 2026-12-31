# Privora

## Application Name
**Privora — Digital Privacy & Legal Awareness App**

## Application Features
- **Privacy-First Authentication**
  - Login page with username, email, password, confirm password, and **Get started** button.
  - Registration page with full name, email, username, and password.
- **Attractive Homepage**
  - Privora logo, welcome banner, and quick-access grid of digital privacy options.
- **Privacy & Legal Awareness Dashboard**
  - Categorized view across `All`, `Rights`, `Safety`, `Security`, `Awareness`, and `Legal`.
- **14 Core Educational Guides**
  - Basic Digital Privacy Rights (in simple language)
  - Tips to Protect Personal Information Online
  - Important Cyber Laws in India (IT Act 2000 & Sections 43, 66, 66C, 66D)
  - Simple Internet Safety Guidelines
  - Common Cybercrimes & Prevention Methods
  - How to Identify & Avoid Online Fraud
  - Creating Strong Passwords
  - Protecting Privacy on Social Media
  - Identifying Fake Links & Phishing Messages
  - Identity Theft & Prevention
  - India's Digital Personal Data Protection (DPDP) Act 2023
  - Why Permission (Consent) Matters Before Collecting Personal Data
  - Basic Legal Rights Related to Digital Privacy (Article 21)
  - Step-by-Step Guidance on Reporting Cybercrime (`1930` / `cybercrime.gov.in`)
- **Interactive Tools & Learning**
  - Interactive Digital Privacy Checklist with live progress bar.
  - Multiple-Choice Digital Privacy Quiz with instant explanations and score summary.
  - Educational Articles & Reading Materials.
  - Daily Privacy & Security Reminders.
- **Support, Settings & About**
  - FAQ & Support page with helpline information.
  - Settings for Profile, Password, and Notifications.
  - About Privora page with project details and **Secure Logout**.

## End Users
- **Everyday Smartphone & Internet Users** looking to protect personal data and avoid online scams.
- **Students & Young Adults** learning safe social media habits, password hygiene, and digital rights.
- **Senior Citizens & First-Time Digital Users** needing simple, plain-language guidance against UPI/phishing fraud.
- **Educators, Volunteers & Awareness Programs** teaching digital privacy and Indian cyber law fundamentals.

## Technical Flow
```mermaid
flowchart TD
    A["App Launch (PrivoraApp)"] --> B{"Signed In?"}
    B -- No --> C["Login Screen / Register Screen"]
    C -- "Validate & Get Started" --> D["Main Navigation Shell"]
    B -- Yes --> D
    D --> E["Home Screen (Logo, Welcome, Quick Options)"]
    D --> F["Dashboard (Categorized Privacy & Legal Topics)"]
    D --> G["Interactive Privacy Checklist"]
    D --> H["Digital Privacy MCQ Quiz"]
    D --> I["Settings (Profile, Password, Notifications)"]
    E --> J["Topic Detail Screens / Articles / Reminders / FAQ"]
    F --> J
    I --> K["About Privora & Secure Logout"]
    K -- "Logout" --> C
```

### Project Structure
- `Source-Code/lib/app.dart` — Root `PrivoraApp`, theme mode, auth state, and bottom navigation.
- `Source-Code/lib/theme/app_theme.dart` — Light & dark Material 3 themes.
- `Source-Code/lib/data/privacy_data.dart` — Structured privacy, cyber law, checklist, quiz, article, reminder, and FAQ data.
- `Source-Code/lib/screens/` — Login, Register, Home, Dashboard, Topic Detail, Checklist, Quiz, Articles, Reminders, FAQ, Settings, and About screens.
- `Source-Code/lib/widgets/` — Reusable UI components (`PrivoraLogo`, `SectionHeader`, `HelplineBanner`).
- `Source-Code/lib/utils/` — Validators and app constants.
- `docs/` — Individual markdown guides for each privacy, cyber law, and safety topic.

## How to Run
1. Install [Flutter](https://docs.flutter.dev/get-started/install) and Android Studio (Android SDK).
2. Copy the files from `Source-Code/lib/` into a Flutter project's `lib/` directory.
3. Run the app:
   ```powershell
   flutter pub get
   flutter run
   ```
4. Build a release APK:
   ```powershell
   flutter build apk --release
   ```
