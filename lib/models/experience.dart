import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

String _dateToJson(DateTime date) =>
  '${date.year.toString().padLeft(4, '0')}-'
  '${date.month.toString().padLeft(2, '0')}-'
  '${date.day.toString().padLeft(2, '0')}';

String? _nullableDateToJson(DateTime? date) =>
  date == null ? null : _dateToJson(date);

/// Portfolio experience synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.thumbnail = '',
    required this.started_at,
    this.ended_at,
    
  });

  factory Experience.fromJson(Map<String, dynamic> json) => _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String description;
  final String category;

  @JsonKey(defaultValue: '')
  final String thumbnail;

  @JsonKey(toJson: _dateToJson)
  final DateTime started_at;

  @JsonKey(toJson: _nullableDateToJson)
  final DateTime? ended_at;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}