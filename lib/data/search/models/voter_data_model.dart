import 'package:voter_data_manage/domain/search/entities/voter_data.dart';

class VoterDataModel extends VoterData {
  const VoterDataModel({
    required String epicNo,
    required bool isDisabled,
    required String name,
    required String age,
    required String gender,
    required String fatherName,
    required String relationType,
    required String relationName,
    required String state,
    required String district,
    required String city,
    required String assemblyConstituency,
    required String parliamentaryConstituency,
    required String partNumber,
    required String partName,
    required String pollingStation,
    required String address,
    required String dataSource,
    required String addedOn,
  }) : super(
          epicNo: epicNo,
          isDisabled: isDisabled,
          name: name,
          age: age,
          gender: gender,
          fatherName: fatherName,
          relationType: relationType,
          relationName: relationName,
          state: state,
          district: district,
          city: city,
          assemblyConstituency: assemblyConstituency,
          parliamentaryConstituency: parliamentaryConstituency,
          partNumber: partNumber,
          partName: partName,
          pollingStation: pollingStation,
          address: address,
          dataSource: dataSource,
          addedOn: addedOn,
        );

  factory VoterDataModel.fromJson(Map<String, dynamic> json) {
    return VoterDataModel(
      // Fields from the API response:
      isDisabled: json['isDisabled'] as bool? ?? false,
      name: json['name'] as String? ?? '',
      relationName: json['relation_name'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      epicNo: json['epic_no'] as String? ?? '',
      dataSource: json['dataSource'] as String? ?? '',
      addedOn: json['createdAt'] as String? ?? '',
      address: json['address_line'] as String? ?? '',
      age: json['age'] as String? ?? 'N/A',
      partNumber: json['serial_number'] as String? ?? 'N/A',

      // Default values for fields not in the list response:
      fatherName: 'N/A',
      relationType: 'N/A',
      state: 'N/A',
      district: 'N/A',
      city: 'N/A',
      assemblyConstituency: 'N/A',
      parliamentaryConstituency: 'N/A',
      partName: 'N/A',
      pollingStation: 'N/A',
    );
  }

   Map<String, dynamic> toJson() {
    return {
        'isDisabled': isDisabled,
        'name': name,
        // ... other fields
    };
  }
}
