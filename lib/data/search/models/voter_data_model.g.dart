// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voter_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoterDataModel _$VoterDataModelFromJson(Map<String, dynamic> json) =>
    VoterDataModel(
      name: json['name'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      age: json['age'] as String? ?? '',
      relationName: json['relation_name'] as String? ?? '',
    );

Map<String, dynamic> _$VoterDataModelToJson(VoterDataModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'gender': instance.gender,
      'age': instance.age,
      'relation_name': instance.relationName,
    };
