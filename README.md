# 🟣🔵 Flutter Circular Progress Indicator Demo

This Flutter project showcases the **CircularProgressIndicator** widget a simple yet powerful way to show users that something is happening in the background, like loading data or completing a task.

---

## 🧩 What This Widget Does

`CircularProgressIndicator` helps give **visual feedback** during operations that take time.
It comes in two styles:

* **Indeterminate:** Spins continuously when progress is unknown.
* **Determinate:** Gradually fills when progress can be measured.

![Indeterminate Spinner](assets/screenshots/first.png)

---

## ⚙️ Key Properties

| Property            | Description                                                                                                             | Example                                                 |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------- |
| **value**           | A number between `0.0` and `1.0` that indicates progress. If left `null`, it becomes indeterminate and spins endlessly. | `value: 0.5`                                            |
| **backgroundColor** | Sets the color of the circular track behind the moving progress.                                                        | `backgroundColor: Colors.purple[100]`                   |
| **valueColor**      | Defines the color (or animation) of the progress indicator itself.                                                      | `valueColor: AlwaysStoppedAnimation(Colors.deepPurple)` |

---

## ✨ Types of Indicators

### 🌀 Indeterminate — Continuous Spinner

When the system doesn’t know how long an operation will take (like loading from a server), this mode gives a visual signal that something’s in progress.

**Highlights:**

* Spins infinitely
* Bright blue accent (`#2196F3`)
* Common for async or loading states

![Indeterminate Spinner](assets/screenshots/spinner.png)

---

### ⭕ Determinate — Controlled Progress

If you know the progress (e.g., a file download), the **determinate mode** shows completion in percentages.
The circle gradually fills until the process is done.

**Highlights:**

* Smooth, progressive fill animation
* Deep indigo progress (`#673AB7`) with a soft lavender track (`#E1BEE7`)
* Optionally, a percentage label can be added

![Determinate Gauge](assets/screenshots/simulator_screenshot_28B961B4-21E8-4427-9E99-DE5F196E4699.png)

---

## 🚀 How to Run the App

1. **Clone this repo:**

   ```bash
   git clone https://github.com/Kodedbykenzie/CircularProgressIndicator.git
   cd CircularProgressIndicator
   ```

2. **Install dependencies:**

   ```bash
   flutter pub get
   ```

3. **Run it:**

   ```bash
   flutter run
   ```

Make sure you’ve installed Flutter SDK and have a connected emulator or physical device.

---

## 💡 What You’ll Learn

* Difference between **determinate** and **indeterminate** indicators
* How to **customize colors and track backgrounds**
* Why progress indicators are vital for **user experience and trust**

---

## 📘 Helpful Resources

* [Flutter CircularProgressIndicator Docs](https://api.flutter.dev/flutter/material/CircularProgressIndicator-class.html)
* [Material Design Progress Guidelines](https://m3.material.io/components/progress-indicators/overview)

---

## 🟣 Author

**[KodedbyKenzie 💜](https://github.com/Kodedbykenzie)**
A simple Flutter project built to explore Material Design widgets and create clean, intuitive UIs.

---

