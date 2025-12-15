import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/domain/search/usecases/search_voter.dart';
import 'package:voter_data_manage/presentation/search/bloc/search_event.dart';
import 'package:voter_data_manage/presentation/search/bloc/search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchVoter searchVoter;

  SearchBloc({required this.searchVoter}) : super(SearchInitial()) {
    on<GetVoterDataForSearch>((event, emit) async {
      emit(SearchLoading());
      final failureOrData = await searchVoter(Params(searchTerms: event.searchTerms.split(',').map((e) => e.trim()).toList()));
      failureOrData.fold(
        (failure) => emit(const SearchError(message: 'Search failed')),
        (data) => emit(SearchLoaded(voterData: data)),
      );
    });
  }
}
