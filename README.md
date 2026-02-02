# Dart CLI Task Manager

A **Command Line Interface (CLI) Task Manager** built using **Dart**, designed as a pre-Flutter learning project to practice core programming fundamentals without using any UI frameworks.

This project focuses on understanding **program flow, data structures, and state management** through a simple but complete terminal-based application.

---

## 🚀 Features

- Add tasks via terminal input
- View all tasks with status (**Pending / Done**)
- Mark tasks as completed by task name
- Delete tasks by task name
- Interactive looping menu
- Safe user input handling with Dart null safety

---

## 🧠 Learning Objectives

This project was created to strengthen understanding of:

- Variables and data types
- Functions and program structure
- Conditional logic (`if / else`)
- Loops (`while`, `for`)
- Collections (`List`)
- Classes and objects
- Basic state management without UI
- Terminal input/output
- Dart null safety

No Flutter, async programming, or external frameworks are used.

---

## 🛠️ Technologies Used

- **Dart SDK**
- Command Line Interface (CLI)

---

## 📂 Project Structure

console_full_project/
│
├── bin/
│ └── main.dart # Application entry point
│
├── pubspec.yaml # Dart project configuration
└── README.md

---

## ▶️ How to Run

### 1. Make sure Dart is installed
Check with:
```bash
dart --version
If Dart is not installed, install it from:
https://dart.dev/get-dart

2. Navigate to the project folder

cd dartprojects/console_full_project
Make sure pubspec.yaml is present.

3. Run the application

dart run
📋 Menu Options

1. Add Task
2. Show Tasks
3. Delete Task
4. Mark Task as Done
5. Exit
Follow the on-screen prompts to interact with the app.

📌 Notes & Limitations
Tasks are identified internally by IDs, but user interaction is done by task name.

If multiple tasks have the same name, only the first match will be affected.

Task data is stored in memory and will reset when the program exits.

🎯 Future Improvements
Reassign task IDs after deletion

Handle duplicate task names

Save tasks to a file (persistent storage)

Improve menu UX

Refactor logic into separate service functions

📖 Purpose
This project is part of a Dart Fundamental – Pre-Flutter learning phase, intended to build strong foundational programming skills before moving on to Flutter and UI-based applications.

👤 Author
Built as a learning project using Dart.