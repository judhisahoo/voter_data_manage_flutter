import 'package:equatable/equatable.dart';
import 'package:voter_data_manage/domain/search/entities/voter_data.dart';

abstract class VoterListState extends Equatable {
  const VoterListState();

  @override
  List<Object> get props => [];
}

class VoterListInitial extends VoterListState {}

class VoterListLoading extends VoterListState {}

class VoterListLoaded extends VoterListState {
  final List<VoterData> voters;
  final int currentPage;

  const VoterListLoaded({required this.voters, required this.currentPage});

  @override
  List<Object> get props => [voters, currentPage];
}

class VoterListError extends VoterListState {
  final String message;

  const VoterListError({required this.message});

  @override
  List<Object> get props => [message];
}
