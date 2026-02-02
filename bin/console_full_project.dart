import 'package:console_full_project/console_full_project.dart' as console_full_project;
import 'dart:io';


List<Task> tasks = [];
void main() {
  showWelcome();

  while (true) { 
showMenu();

print('Choose Menu: ');
String? input = stdin.readLineSync();

int choice = int.tryParse(input ?? '') ?? -1;

if (choice == 1) {
  print('Enter task title: ');
  String? title = stdin.readLineSync();

  if (title == null || title.trim().isEmpty) {
    print('Task title cannot be empty.');
  } else {
    tasks.add(Task(tasks.length + 1, title.trim(), false));
    print('Task added successfully.');
  }
} else if (choice == 2) {
  print('Your Tasks:');
  for (var task in tasks) {
    print('{$task.id}. ${task.title} - ${task.isDone ? "Done" : "Pending"}');
  } 
} else if (choice == 3) {
  if (tasks.isEmpty) {
    print('No tasks to delete.');
    return;
  }

  print('Enter task ID to delete:');
  String? input = stdin.readLineSync();
  int id = int.tryParse(input ?? '') ?? -1;

  Task? taskToRemove;

  for (var task in tasks) {
    if (task.id == id) {
      taskToRemove = task;
      break;
    }
  }

  if (taskToRemove == null) {
    print('Task not found.');
  } else {
    tasks.remove(taskToRemove);
    print('Task removed successfully.');
  }
} else if (choice == 4) {
  if (tasks.isEmpty) {
print('No task to mark.');
  } else {
    print('Enter a task title to mark as done:');
    String? inputTitle= stdin.readLineSync();

    if (inputTitle == null || inputTitle.trim().isEmpty) {
      print('Task title cannot be empty.');
    } else {
      String titleToMark = inputTitle.trim().toLowerCase();
      Task? taskToMark;

      for (var task in tasks) {
        if (task.title.toLowerCase() == titleToMark) {
          taskToMark = task;
          break;
        }
      }

      if (taskToMark == null) {
        print('Task not found.');
      } else if (taskToMark.isDone) {
        print('Task is already marked as done.');
      } else {
        taskToMark.isDone = true;
        print('Task marked as done.');
      }
    }
  }
} else if (choice == 5) {
  print('Exiting app...');
  break;
} else {
  print('Invalid choice');
}
  } 
}

void showWelcome () {
  print('===============================');
  print('Welcome to Task Manager CLI App');
  print('===============================');
}

void showMenu() {
    print('\n1. Add Task');
    print('2. Show Tasks');
    print('3. Delete a Task');
    print('4. Mark Task as Done');
    print('5. Exit');
}

class Task {
  int id;
  String title;
  bool isDone;

  Task(this.id, this.title, this.isDone);
}