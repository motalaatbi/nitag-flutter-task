import 'package:equatable/equatable.dart';

enum TaskStatus { newTask, inProgress, completed, cancelled }

class TaskEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime dueDate;
  final TaskStatus status;
  final String? projectId;

  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.status,
    this.projectId,
  });

  @override
  List<Object?> get props => [id, title, description, dueDate, status, projectId];
}

