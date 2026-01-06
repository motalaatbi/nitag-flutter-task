import 'package:equatable/equatable.dart';

enum ProjectStatus { inProgress, completed, cancelled }

class ProjectEntity extends Equatable {
  final String id;
  final String title;
  final ProjectStatus status;
  final DateTime createdAt;

  const ProjectEntity({
    required this.id,
    required this.title,
    required this.status,
    required this.createdAt,
  });

  @override
  List<Object> get props => [id, title, status, createdAt];
}

