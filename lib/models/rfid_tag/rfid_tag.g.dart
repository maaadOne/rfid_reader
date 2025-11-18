// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rfid_tag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RfidTag _$RfidTagFromJson(Map<String, dynamic> json) =>
    _RfidTag(epc: json['epc'] as String);

Map<String, dynamic> _$RfidTagToJson(_RfidTag instance) => <String, dynamic>{
  'epc': instance.epc,
};

_RfidBatchRequest _$RfidBatchRequestFromJson(Map<String, dynamic> json) =>
    _RfidBatchRequest(
      tagList: (json['data'] as List<dynamic>)
          .map((e) => RfidTag.fromJson(e as Map<String, dynamic>))
          .toList(),
      sender: json['sender'] as String,
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$RfidBatchRequestToJson(_RfidBatchRequest instance) =>
    <String, dynamic>{
      'data': instance.tagList,
      'sender': instance.sender,
      'count': instance.count,
    };
