# مُلّاك (Mullak)

An AI-supported Android mobile application that connects business owners with commercial property owners in Riyadh. Business owners can find suitable commercial properties and land based on their business requirements, and property owners can list their properties and estimate suitable rental prices.

**IT 496 Graduation Project, King Saud University, College of Computer and Information Sciences, IT Department**
Group 26, supervised by Dr. Lama Alsudias

| Team member | Student ID |
|---|---|
| Alhanouf Almusnad | 445202268 |
| Latifah Almousa | 445200360 |
| Ghala Almshegheh | 445202218 |
| Salam Alqahtani | 445202246 |

---

## Features

Completed in Release 1:
- User registration and logout
- Exploring and filtering commercial properties
- Property details, saving, and side-by-side comparison
- Interactive map and heat map with filtering options
- Live chat between business owners and property owners
- Adding, editing, and deleting property listings (property owners)
- Reviews and issue reporting

Planned for Release 2:
- Login with OTP verification (in progress)
- Property recommendations ranked by a Location Suitability Score
- AI-based rental price estimation
- Smart alerts and notifications

---

## Technology stack

| Component | Technology |
|---|---|
| Mobile app | Flutter (Dart SDK ^3.11.1), Android |
| Authentication | Firebase Authentication |
| Main database | PostgreSQL (Cloud SQL) accessed through Firebase SQL Connect |
| Chat | Cloud Firestore |
| Images | Cloudinary |
| Maps | flutter_map with OpenStreetMap tiles |
| Data preparation and AI models | Python, Google Colab |

---

## Repository structure

```
2026-GP1-26/
├── QI_Neighborhood_Data.xlsx     Suhail neighborhood dataset (3 districts)
├── commercial-services-by-category-sub-municipality-and-district-2024.xlsx
│                                 RCRC commercial locations dataset
├── Mullak_Heatmap_Data_Preparation.ipynb
│                                 Data cleaning and integration notebook (Google Colab)
├── mullak_locations_integrated.csv
│                                 Cleaned and integrated dataset (2,655 locations)
└── mullak/                       Flutter application
    ├── lib/
    │   ├── main.dart             App entry point
    │   ├── screens/              UI screens (authentication, chat, map,
    │   │                         notifications, property_discovery,
    │   │                         property_management)
    │   ├── services/             Business logic and Firebase services
    │   ├── repositories/         Data access layer
    │   ├── models/               Data models
    │   ├── dataconnect_generated/  Generated SQL Connect SDK
    │   ├── widgets/, theme/, constants/, utils/, data/
    ├── dataconnect/              SQL Connect schema, queries, and seed data
    ├── firestore.rules           Security rules for the chat collections
    ├── assets/                   Images and heat map data
    └── test/                     Unit tests
```

---

## Prerequisites

- A recent [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart 3.12 or later (run `flutter upgrade` if the build reports an older version). The Android build uses Gradle 9.5.0 and Android Gradle Plugin 9.1.1.
- Android Studio with the Android SDK, and an Android emulator or a physical Android device
- [Firebase CLI](https://firebase.google.com/docs/cli), installed with `npm install -g firebase-tools` (requires Node.js); only needed to deploy the database schema or Firestore rules
- Visual Studio Code with the Firebase SQL Connect extension (optional, for editing the database schema)

---

## Setup and running

1. **Clone the repository**
   ```bash
   git clone https://github.com/AlhanoufIB/2026-GP1-26.git
   cd 2026-GP1-26/mullak
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase configuration**
   The app is already connected to the team's Firebase project (`mullak-gp26`) through `lib/firebase_options.dart` and `android/app/google-services.json`, so no extra configuration is needed to run it.

4. **Start an emulator or connect a device**, then check it is detected:
   ```bash
   flutter devices
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

6. **Run the tests**
   ```bash
   flutter test
   ```

---

## Data sources

- **Suhail:** real estate market and rental data for selected Riyadh neighborhoods, provided at the team's request for academic use
- **RCRC Open Data Portal:** commercial activity and land-use data for Riyadh

The data is used for academic, non-commercial purposes only.



## Generative AI Disclosure

In accordance with the IT496 Generative AI policy, this section discloses the use of generative AI in the development of the Mullak source code. A complete declaration covering both the report and the code is provided in the *Generative AI Use Disclosure* section of the Release 1 project report.

**Tools:** Claude Opus 5.5 (Anthropic) for code assistance and debugging; ChatGPT (OpenAI, GPT-6) for explanations and guidance only (no code is listed for it below).

**Purpose:** Routine code assistance for changes requested by the team, including user interface improvements, input validation, database schema changes, build configuration, unit tests, and help with debugging errors.

### Components affected

| Area | Files | What AI assisted with |
|---|---|---|
| Input validation | `lib/utils/validators.dart`, `lib/screens/authentication/widgets/` (`field_label.dart`, `labeled_field.dart`, `text_area_field.dart`, `password_rules_checklist.dart`), `signup_screen.dart`, `login_screen.dart` | Phone number, name, password and free-text rules; live password checklist; required-field markers |
| Report, rating, account and contact screens | `report_problem_screen.dart`, `rate_experience_screen.dart`, `account_screen.dart`, `contact_us_screen.dart`, `lib/widgets/status_banner.dart` | Form validation, unified success and error banners, shared back link |
| OTP screen (interface only) | `otp_screen.dart`, `lib/services/firebase_auth_service.dart` | Note showing the default test code, and checking the entered code |
| Property location | `lib/services/reverse_geocode_service.dart`, `lib/screens/property_management/property_form_screen.dart` | Filling the street name from the map pin and checking that the pin is inside the selected district |
| Saved properties | `dataconnect/schema/schema.gql`, `dataconnect/example/mullak.gql`, `lib/repositories/saved_properties_repository.dart`, `lib/dataconnect_generated/` (saved-property and delete-property files) | Moving saved properties into a separate SAVED_PROPERTY table to match the ER diagram |
| Schema cleanup | `dataconnect/schema/schema.gql`, `dataconnect/example/mullak.gql`, `lib/dataconnect_generated/generated.dart` | Removing the unused SQL Connect Chat and Message tables (chat is stored in Cloud Firestore) |
| Build configuration | `android/gradle/wrapper/gradle-wrapper.properties`, `android/settings.gradle.kts` | Upgrading Gradle and the Android Gradle Plugin for the current Flutter version |
| Unit tests | `test/` | Tests requested by the team |
| Debugging | Firebase CLI, Flutter, Gradle and VS Code errors | Explaining error messages and suggesting fixes |

**Extent of use:** AI suggested code for specific changes requested by the team. The team reviewed, adapted and integrated all suggested code, deployed the database changes, and tested the affected features on Android emulators and physical devices.

### Team Responsibility

The project team defined all requirements and design decisions, and reviewed every AI-assisted change before it was merged. The team remains fully responsible for the accuracy, correctness, and originality of the submitted code, and every team member is able to explain the implementation of the components listed above.
