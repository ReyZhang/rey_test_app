// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'living_style_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LivingStyleModel _$LivingStyleModelFromJson(Map<String, dynamic> json) =>
    LivingStyleModel(
      json['name'] as String,
      json['image'] as String,
      (json['rented_props_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LivingStyleModelToJson(LivingStyleModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'image': instance.image,
      'rented_props_count': instance.rented_props_count,
    };
