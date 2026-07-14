class Todo {
  final int id;
  final String title;
  final String description;
  bool isDone;

  Todo({required this.id, required this.title, required this.description, required this.isDone});

  static final List<Todo> dummyTodos = [
    Todo(id: 1, title: 'Buy groceries', description: 'Milk, eggs, bread, and vegetables for the week', isDone: false),
    Todo(
      id: 2,
      title: 'Finish Flutter project',
      description: 'Complete the todo app UI and connect it to local storage',
      isDone: false,
    ),
    Todo(id: 3, title: 'Morning workout', description: '30 minutes cardio and stretching', isDone: true),
    Todo(id: 4, title: 'Read a book', description: 'Read at least 20 pages of "Atomic Habits"', isDone: false),
    Todo(id: 5, title: 'Call mom', description: 'Check in and catch up on the weekend', isDone: true),
    Todo(
      id: 6,
      title: 'Clean the house',
      description: 'Vacuum living room and clean the kitchen counters',
      isDone: false,
    ),
    Todo(id: 7, title: 'Pay electricity bill', description: 'Due by the end of this week', isDone: false),
    Todo(id: 8, title: 'Plan weekend trip', description: 'Book hotel and check weather forecast', isDone: true),
  ];
}
