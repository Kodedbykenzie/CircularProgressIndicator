# 🟣🔵 Flutter CircularProgressIndicator Demo

A Flutter project demonstrating the **CircularProgressIndicator** — a Material Design widget used to visually represent the progress of a task or indicate that the app is busy.

---

## 🧩 Widget Overview

The `CircularProgressIndicator` provides visual feedback during long or background operations.
It can show progress that is either **unknown** (spinning indefinitely) or **measurable** (filling gradually).

---

## ⚙️ Key Attributes

| Attribute           | Description                                                                                                                                           | Example                                                 |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------- |
| **value**           | A `double` between `0.0` and `1.0` representing how much of the task is complete. When `null`, the indicator spins indefinitely (indeterminate mode). | `value: 0.7`                                            |
| **backgroundColor** | Sets the color of the circular track behind the progress indicator.                                                                                   | `backgroundColor: Colors.purple[100]`                   |
| **valueColor**      | Defines the color or animation for the moving progress segment.                                                                                       | `valueColor: AlwaysStoppedAnimation(Colors.deepPurple)` |

---

## ✨ Demonstrated Modes

### 🌀 Indeterminate Mode — Spinner

Used when the duration or completion of the task is **unknown**, such as fetching data from a network.
The spinner rotates endlessly until the task completes.

**Features:**

* Infinite spinning animation
* **Color:** Bright Royal Blue `#2196F3`
* Used to indicate background work or waiting state

**Screenshot Placeholder:**

< ![Indeterminate Spinner](assets/screenshots/first.png)

---

### ⭕ Determinate Mode — Progress Gauge

Used when the duration or completion percentage of a task is **known**, such as uploading a file or downloading data.
The circular progress fills up from 0% to 100% based on a set value.

**Features:**

* Fills progressively
* **Color:** Deep Violet / Indigo `#673AB7`
* **Track:** Light Lavender / Periwinkle `#E1BEE7`
* Displays the progress percentage below the circle

**Screenshot Placeholder:**

<![Determinate Gauge](assets/screenshots/simulator_screenshot_28B961B4-21E8-4427-9E99-DE5F196E4699.png) 

---


## 🚀 How to Run the Project

1. **Clone the repository:**

   ```bash
   git clone https://github.com/Kodedbykenzie/CircularProgressIndicator.git
   cd CircularProgressIndicator
   ```

2. **Get the dependencies:**

   ```bash
   flutter pub get
   ```

3. **Run the app:**

   ```bash
   flutter run
   ```

Make sure you have the Flutter SDK installed and an emulator or device connected.

---

## 💡 Summary

This demo highlights:

* The difference between **determinate** and **indeterminate** indicators
* How to customize the widget’s **color and background**
* The role of loading indicators in providing **user feedback and trust**



## 📘 Reference

* [Flutter Docs: CircularProgressIndicator](https://api.flutter.dev/flutter/material/CircularProgressIndicator-class.html)
* [Material Design Guidelines](https://m3.material.io/components/progress-indicators/overview)

---

## 🟣 Project By

* [KodedbyKenzie 💜](https://github.com/Kodedbykenzie)
Showcasing Flutter widgets with clean, modern UI.