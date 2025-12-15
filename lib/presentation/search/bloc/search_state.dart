import 'package:equatable/equatable.dart';
import 'package:voter_data_manage/domain/search/entities/voter_data.dart';

abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<VoterData> voterData;

  const SearchLoaded({required this.voterData});

  @override
  List<Object> get props => [voterData];
}

class SearchError extends SearchState {
  final String message;

  const SearchError({required this.message});

  @override
  List<Object> get props => [message];
}
