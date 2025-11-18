import 'package:freezed_annotation/freezed_annotation.dart';

part 'rfid_tag.freezed.dart';
part 'rfid_tag.g.dart';

@freezed
abstract class RfidTag with _$RfidTag {
  const factory RfidTag({required String epc}) = _RfidTag;

  factory RfidTag.fromJson(Map<String, Object?> json) =>
      _$RfidTagFromJson(json);
}

typedef RfidTagList = List<RfidTag>;

@freezed
abstract class RfidBatchRequest with _$RfidBatchRequest {
  const factory RfidBatchRequest({
    @JsonKey(name: 'data') required RfidTagList tagList,
    required String sender,
    required int count,
  }) = _RfidBatchRequest;

  factory RfidBatchRequest.fromJson(Map<String, Object?> json) =>
      _$RfidBatchRequestFromJson(json);
}
