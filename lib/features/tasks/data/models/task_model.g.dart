// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TaskModelAdapter extends TypeAdapter<TaskModel> {
  @override
  final int typeId = 1;

  @override
  TaskModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TaskModel(
      modelId: fields[0] as String,
      modelTitle: fields[1] as String,
      modelDescription: fields[2] as String,
      modelDueDate: fields[3] as int,
      modelStatus: fields[4] as String,
      modelProjectId: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, TaskModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.modelId)
      ..writeByte(1)
      ..write(obj.modelTitle)
      ..writeByte(2)
      ..write(obj.modelDescription)
      ..writeByte(3)
      ..write(obj.modelDueDate)
      ..writeByte(4)
      ..write(obj.modelStatus)
      ..writeByte(5)
      ..write(obj.modelProjectId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TaskModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
