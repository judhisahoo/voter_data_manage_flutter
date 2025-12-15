import 'package:equatable/equatable.dart';

abstract class VoterListEvent extends Equatable {
  const VoterListEvent();

  @override
  List<Object> get props => [];
}

class FetchVoters extends VoterListEvent {
  final int page;
  final String sortBy;
  final String sortOrder;
  final String state;
  final String gender;
  final String name;
  final int limit;

  const FetchVoters({
    this.page = 1,
    this.sortBy = 'createdAt',
    this.sortOrder = 'desc',
    this.state = '',
    this.gender = '',
    this.name = '',
    this.limit = 10,
  });

  @override
  List<Object> get props => [page, sortBy, sortOrder, state, gender, name, limit];
}

class DisableVoterEvent extends VoterListEvent {
  final String epicNo;
  const DisableVoterEvent(this.epicNo);
  @override
  List<Object> get props => [epicNo];
}

class EnableVoterEvent extends VoterListEvent {
  final String epicNo;
  const EnableVoterEvent(this.epicNo);
  @override
  List<Object> get props => [epicNo];
}

class DeleteVoterEvent extends VoterListEvent {
  final String epicNo;
  const DeleteVoterEvent(this.epicNo);
  @override
  List<Object> get props => [epicNo];
}
