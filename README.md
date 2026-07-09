# Customer-Facing Booking & Gamified Loyalty App

A premium, feature-rich customer mobile application built using **Flutter** and **Dart**. This application delivers a flawless shopping and booking experience, integrated with a secure authentication flow, stunning micro-interactions, and a gamified loyalty points system to enhance customer retention.

---

## 🌟 Key Features & User Journey

### 1. 🔐 Frictionless Authentication & Animated OTP Flow
* **Smart Gateway:** Users can freely browse products, but are seamlessly prompted to authenticate before executing checkout or booking actions.
* **Animated OTP Verification:** Features a highly responsive and visually polished One-Time Password (OTP) screen, complete with input shake animations, countdown timers, and smooth state transitions upon successful verification.

### 2. 🛍️ Dynamic Product Exploration & Booking Engine
* **Interactive Catalog:** Modern grid and list layouts featuring categorized products, search filters, and smooth image loading (with Shimmer effects).
* **Seamless Checkout:** Instant booking workflow including dynamic price calculations, coupon applications, and multi-tenant company association.

### 3. 🎯 Customer Dashboard & Gamification
* **My Bookings:** A dedicated center to track current, completed, and cancelled bookings with real-time status badges.
* **Loyalty Points Ledger:** Displays earned points from previous purchases, driving customer engagement through visual milestones.
* **Transaction History:** A detailed, transparent receipt log of all historical payment operations, pricing breakdowns, and transaction references.

---

## 📐 Architectural Design & Code Standards

This app is engineered following industry-standard design principles, ensuring scalability, ease of maintenance, and high performance.

### 🏗️ Architecture: Layered / Clean Architecture Pattern
The project strictly isolates concerns by dividing code into distinct layers:
1. **Presentation Layer (UI):** Built entirely with reusable, atomic widgets (`BookingCard`, `OTPField`, etc.) that listen to state changes without hosting any business logic.
2. **Business Logic Layer (Bloc/Cubit):** Governs state management independently. States are clearly categorized (`Initial`, `Loading`, `Success`, `Error`) making the code completely predictable.
3. **Data Layer (Repository & Data Sources):** Abstracted using the Repository pattern. Network requests map complex JSON data safely into robust domain models.

### 💻 Development Philosophy & Coding Style
* **Functional Error Handling:** Leverages the **`dartz`** package to return `Either<String, SuccessType>`, forcing absolute type-safety for API failures at compile-time and removing risky `try-catch` leakage into presentation views.
* **SOLID & DRY Principles:** Built around highly cohesive, single-responsibility services and components to eliminate code duplication.
* **Type-Safe JSON Deserialization:** Financial records and values utilize Dart's `num` type to confidently parse integers and decimals fluidly, preventing crashes due to backend dynamic typing.
* **Micro-Animations:** Powered by native Flutter implicit/explicit animations to deliver organic motion for buttons, transitions, and verification layouts.

---

## 📁 Scalable Directory Structure

```text
lib/
│
├── core/                   # Utilities, Themes, & Shared Network Configs
│   ├── network/            # API Helper (getRequest, postRequest, etc.)
│   └── constants/          # App Assets, Colors, and Endpoints
│
├── business_logic/         # Application State Logic
│   ├── auth_cubit/         # Handles Login, Registration, and OTP
│   └── booking_cubit/      # Manages Booking listings & Loyalty points
│
├── data/                   # Data Abstraction Layer
│   ├── models/             # Null-safe data parsing structures
│   └── repositories/       # Single-source-of-truth repositories
│
└── presentation/           # UI Layouts & Components
    ├── screens/            # Full page views (Catalog, OTP, History)
    └── widgets/            # Modular custom UI inputs, cards, and animations