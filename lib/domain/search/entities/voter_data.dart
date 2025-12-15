import 'package:equatable/equatable.dart';

class VoterData extends Equatable {
  final String epicNo;
  final bool isDisabled; // Changed from status
  final String name;
  final String age;
  final String gender;
  final String fatherName;
  final String relationType;
  final String relationName;
  final String state;
  final String district;
  final String city;
  final String assemblyConstituency;
  final String parliamentaryConstituency;
  final String partNumber;
  final String partName;
  final String pollingStation;
  final String address;
  final String dataSource;
  final String addedOn;

  const VoterData({
    required this.epicNo,
    required this.isDisabled,
    required this.name,
    required this.age,
    required this.gender,
    required this.fatherName,
    required this.relationType,
    required this.relationName,
    required this.state,
    required this.district,
    required this.city,
    required this.assemblyConstituency,
    required this.parliamentaryConstituency,
    required this.partNumber,
    required this.partName,
    required this.pollingStation,
    required this.address,
    required this.dataSource,
    required this.addedOn,
  });

  @override
  List<Object?> get props => [
        epicNo,
        isDisabled, // Changed from status
        name,
        age,
        gender,
        fatherName,
        relationType,
        relationName,
        state,
        district,
        city,
        assemblyConstituency,
        parliamentaryConstituency,
        partNumber,
        partName,
        pollingStation,
        address,
        dataSource,
        addedOn,
      ];
}
