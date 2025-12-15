import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';
import 'package:voter_data_manage/injection_container.dart' as di;
import 'package:voter_data_manage/presentation/auth/bloc/auth_bloc.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_state.dart';
import 'package:voter_data_manage/presentation/search/widgets/voter_details_dialog.dart';
import 'package:voter_data_manage/presentation/voter_list/bloc/voter_list_bloc.dart';
import 'package:voter_data_manage/presentation/voter_list/bloc/voter_list_event.dart';
import 'package:voter_data_manage/presentation/voter_list/bloc/voter_list_state.dart';
import 'package:voter_data_manage/presentation/voter_list/widgets/voter_filter_panel.dart';

class ManageVoterDataScreen extends StatelessWidget {
  const ManageVoterDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<VoterListBloc>()..add(const FetchVoters()),
      child: const ManageVoterDataView(),
    );
  }
}

class ManageVoterDataView extends StatelessWidget {
  const ManageVoterDataView({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the current user to check their role
    final user = (context.read<AuthBloc>().state as AuthAuthenticated).user;
    final bool isAdmin = user.role == UserRole.admin;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Voter Data'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            VoterFilterPanel(onApplyFilters: (filters) {
              final bloc = context.read<VoterListBloc>();
              bloc.add(FetchVoters(
                sortBy: filters['sortBy']!,
                sortOrder: filters['sortOrder']!,
                state: filters['state']!,
                gender: filters['gender']!,
                limit: int.parse(filters['limit']!),
              ));
            }),
            const SizedBox(height: 16.0),
            Expanded(
              child: BlocBuilder<VoterListBloc, VoterListState>(
                builder: (context, state) {
                  if (state is VoterListLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is VoterListLoaded) {
                    if (state.voters.isEmpty) {
                      return const Center(child: Text('No voter data found.'));
                    }
                    return ListView.builder(
                      itemCount: state.voters.length,
                      itemBuilder: (context, index) {
                        final voter = state.voters[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          elevation: 2.0,
                          child: ListTile(
                              title: Text(
                                voter.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4.0),
                                  Text('Gender: ${voter.gender}'),
                                  Text('Age: ${voter.age}'),
                                  Text('Relation: ${voter.relationName}'),
                                ],
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.visibility),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (_) =>
                                            VoterDetailsDialog(voter: voter),
                                      );
                                    },
                                  ),
                                  if (isAdmin)
                                    PopupMenuButton<String>(
                                      onSelected: (value) {
                                        final bloc = context.read<VoterListBloc>();
                                        if (value == 'delete') {
                                          _showDeleteConfirmDialog(context, voter.name, () {
                                            bloc.add(DeleteVoterEvent(voter.epicNo));
                                          });
                                        } else if (value == 'status') {
                                          if (voter.isDisabled) {
                                            bloc.add(EnableVoterEvent(voter.epicNo));
                                          } else {
                                            bloc.add(DisableVoterEvent(voter.epicNo));
                                          }
                                        }
                                      },
                                      itemBuilder: (BuildContext context) {
                                        return <PopupMenuEntry<String>>[
                                          PopupMenuItem<String>(
                                            value: 'status',
                                            child: Text(voter.isDisabled
                                                ? 'Set Active'
                                                : 'Set In-Active'),
                                          ),
                                          const PopupMenuItem<String>(
                                            value: 'delete',
                                            child: Text('Delete', style: TextStyle(color: Colors.red)),
                                          ),
                                        ];
                                      },
                                    ),
                                ],
                              )),
                        );
                      },
                    );
                  } else if (state is VoterListError) {
                    return Center(child: Text(state.message));
                  } else {
                    return const Center(child: Text('No voter data found.'));
                  }
                },
              ),
            ),
            BlocBuilder<VoterListBloc, VoterListState>(
              builder: (context, state) {
                if (state is VoterListLoaded) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: state.currentPage > 1
                            ? () {
                                context.read<VoterListBloc>().add(
                                    FetchVoters(page: state.currentPage - 1));
                              }
                            : null,
                      ),
                      Text('Page ${state.currentPage}'),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward),
                        onPressed: () {
                          context.read<VoterListBloc>().add(
                              FetchVoters(page: state.currentPage + 1));
                        },
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            )
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmDialog(BuildContext context, String voterName, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content: Text('Are you sure you want to delete the voter "$voterName"?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Dismiss the dialog
              },
            ),
            TextButton(
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
              onPressed: () {
                onConfirm();
                Navigator.of(dialogContext).pop(); // Dismiss the dialog
              },
            ),
          ],
        );
      },
    );
  }
}
