import 'package:equatable/equatable.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object> get props => [];
}

class GetVoterDataForSearch extends SearchEvent {
  final String searchTerms;

  const GetVoterDataForSearch(this.searchTerms);

  @override
  List<Object> get props => [searchTerms];
}
