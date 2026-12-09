// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeResponse _$NoticeResponseFromJson(Map<String, dynamic> json) =>
    _NoticeResponse(
      notices: (json['notices'] as List<dynamic>)
          .map((e) => NoticeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoticeResponseToJson(_NoticeResponse instance) =>
    <String, dynamic>{'notices': instance.notices};

_NoticeModel _$NoticeModelFromJson(Map<String, dynamic> json) => _NoticeModel(
  id: json['id'] as String,
  category: json['category'] as String,
  titleEn: json['title_en'] as String,
  titleBn: json['title_bn'] as String,
  bodyEn: json['body_en'] as String,
  bodyBn: json['body_bn'] as String,
  minutesAgo: (json['minutes_ago'] as num).toInt(),
  isRead: json['is_read'] as bool? ?? false,
  link: json['link'] as String?,
);

Map<String, dynamic> _$NoticeModelToJson(_NoticeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'title_en': instance.titleEn,
      'title_bn': instance.titleBn,
      'body_en': instance.bodyEn,
      'body_bn': instance.bodyBn,
      'minutes_ago': instance.minutesAgo,
      'is_read': instance.isRead,
      'link': instance.link,
    };
