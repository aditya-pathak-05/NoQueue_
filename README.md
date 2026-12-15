# NoQueue — Campus Food Delivery & Takeaway App

## 1. Introduction
**NoQueue** is a responsive Flutter frontend built to solve a daily campus bottleneck: standing in long canteen and food-court queues during short lecture breaks. Built as part of my contribution to **DevComm NSUT**, this interface prioritizes speed, scannability, and zero-fluff usability for college students.

---

## 2. Background
Between back-to-back classes, students often have a 10–15 minute window to grab food—most of which gets wasted waiting in line to order and pay. Existing commercial delivery apps are built for city-wide logistics rather than hyper-local campus workflows. 

**NoQueue** bridges this gap with two dedicated modes right on the landing screen:
* **Instant Takeaway:** Pre-order before the lecture ends and flash a live pickup token/QR at the express counter.
* **Hostel / Gate Drop:** Quick, student-friendly delivery for late-night hostel cravings.

---

## 3. Tools I Used
* **Framework & Language:** Flutter & Dart (Zero third-party dependencies for universal compatibility).
* **Prototyping & Live Testing:** DartPad & VS Code.
* **Version Control:** Git & GitHub.

---

## 4. The Analysis (Design & Architecture Decisions)
* **Color Psychology:** Replaced generic food-app reds/oranges with a high-contrast dark theme (`#0B0914` Obsidian Midnight) paired with **Electric Coral (`#FF2E63`)**, **Vibrant Purple (`#8338EC`)**, and **Cyber Mango Yellow (`#FFE600`)**. This creates a high-energy, Gen-Z aesthetic while keeping CTAs and live ETA tags immediately scannable.
* **Responsive Layout:** Used `LayoutBuilder` and constrained viewports (`maxWidth: 1100`) so the UI adapts seamlessly from narrow mobile screens to wide desktop/web previews without overflow.
* **Zero-Fluff Information Hierarchy:** Placed the interactive mode switcher (*Takeaway vs. Hostel Drop*), live pickup ETA preview, and trending campus items above the fold so users understand the app's value within seconds.
* **Complete Onboarding Flow (Bonus):** Added dedicated **Login** and **Sign-Up** screens with real-time form validation, password visibility toggles, and smooth slide transitions.

---

## 5. Conclusion
This frontend delivers a fast, responsive, and student-centric foundation ready to be wired into a live backend and payment gateway. 

### How to Run
1. **Zero-Setup (DartPad):** Open [dartpad.dev](https://dartpad.dev), switch to **Flutter** mode, paste the code from `App_Interface.dart`, and click **Run**.
2. **Local Flutter SDK:** Copy the contents of `App_Interface.dart` into `lib/main.dart` of any standard Flutter project and run `flutter run`.
---

# Some Insights
- [DART LINK](https://dartpad.dev/?sample=flutter&s=4)


- ![INTERFACE- 1](Assets/LandingPage.png)
- ![INTERFACE- 2](Assets/LandingPage2.png)
- ![SIGN IN PAGE](Assets/SignInPage.png)
- ![Login Page](Assets/LogInPage.png)

# CONNECT
- [LinkedIn](https://www.linkedin.com/in/aditya-pathak-5o7/)
