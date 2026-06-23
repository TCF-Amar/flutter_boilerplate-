// lib/features/home/data/models/home_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_model.freezed.dart';
part 'home_model.g.dart';

@freezed
class HomeModel with _$HomeModel {
  const factory HomeModel({
    required String id,
    required String title,
    required String description,
    required String? imageUrl,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson) required DateTime createdAt,
    required List<String> tags,
  }) = _HomeModel;

  factory HomeModel.fromJson(Map<String, dynamic> json) => _$HomeModelFromJson(json);
}

DateTime _dateTimeFromJson(dynamic json) {
  if (json is int) {
    return DateTime.fromMillisecondsSinceEpoch(json);
  } else if (json is String) {
    return DateTime.parse(json);
  }
  throw ArgumentError('Invalid date format: $json');
}

dynamic _dateTimeToJson(DateTime dateTime) => dateTime.toIso8601String();
