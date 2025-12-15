import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/domain/voter_list/usecases/delete_voter.dart';
import 'package:voter_data_manage/domain/voter_list/usecases/disable_voter.dart';
import 'package:voter_data_manage/domain/voter_list/usecases/enable_voter.dart';
import 'package:voter_data_manage/domain/voter_list/usecases/get_voters.dart';
import 'package:voter_data_manage/presentation/voter_list/bloc/voter_list_event.dart';
import 'package:voter_data_manage/presentation/voter_list/bloc/voter_list_state.dart';

class VoterListBloc extends Bloc<VoterListEvent, VoterListState> {
  final GetVoters getVoters;
  final DisableVoter disableVoter;
  final EnableVoter enableVoter;
  final DeleteVoter deleteVoter;

  VoterListBloc({
    required this.getVoters,
    required this.disableVoter,
    required this.enableVoter,
    required this.deleteVoter,
  }) : super(VoterListInitial()) {
    on<FetchVoters>((event, emit) async {
      emit(VoterListLoading());
      final failureOrVoters = await getVoters(VoterListParams(
        page: event.page,
        limit: event.limit,
        sortBy: event.sortBy,
        sortOrder: event.sortOrder,
        state: event.state,
        gender: event.gender,
        name: event.name,
      ));
      failureOrVoters.fold(
        (failure) => emit(const VoterListError(message: 'Failed to fetch voters.')),
        (voters) =>
            emit(VoterListLoaded(voters: voters, currentPage: event.page)),
      );
    });

    on<DisableVoterEvent>((event, emit) async {
      final failureOrSuccess = await disableVoter(event.epicNo);
      failureOrSuccess.fold(
        (failure) => emit(const VoterListError(message: 'Failed to disable voter.')),
        (_) => add(const FetchVoters()),
      );
    });

    on<EnableVoterEvent>((event, emit) async {
      final failureOrSuccess = await enableVoter(event.epicNo);
      failureOrSuccess.fold(
        (failure) => emit(const VoterListError(message: 'Failed to enable voter.')),
        (_) => add(const FetchVoters()),
      );
    });

    on<DeleteVoterEvent>((event, emit) async {
      final failureOrSuccess = await deleteVoter(event.epicNo);
      failureOrSuccess.fold(
        (failure) => emit(const VoterListError(message: 'Failed to delete voter.')),
        (_) => add(const FetchVoters()),
      );
    });
  }
}
