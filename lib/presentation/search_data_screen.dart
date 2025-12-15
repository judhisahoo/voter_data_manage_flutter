import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/presentation/search/bloc/search_bloc.dart';
import 'package:voter_data_manage/presentation/search/bloc/search_event.dart';
import 'package:voter_data_manage/presentation/search/bloc/search_state.dart';
import 'package:voter_data_manage/presentation/search/widgets/voter_details_dialog.dart';

class SearchDataScreen extends StatefulWidget {
  const SearchDataScreen({super.key});

  @override
  State<SearchDataScreen> createState() => _SearchDataScreenState();
}

class _SearchDataScreenState extends State<SearchDataScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Voter Data'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter search terms (comma-separated)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final searchTerms = _controller.text;
                  if (searchTerms.isNotEmpty) {
                    context
                        .read<SearchBloc>()
                        .add(GetVoterDataForSearch(searchTerms));
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                ),
                child: const Text('Search'),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<SearchBloc, SearchState>(
                builder: (context, state) {
                  if (state is SearchLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SearchLoaded) {
                    if (state.voterData.isEmpty) {
                      return const Center(child: Text('No results found.'));
                    }
                    return ListView.builder(
                      itemCount: state.voterData.length,
                      itemBuilder: (context, index) {
                        final voter = state.voterData[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          elevation: 2.0,
                          child: ListTile(
                            title: Text(
                              voter.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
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
                            trailing: IconButton(
                              icon: const Icon(Icons.visibility),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (_) => VoterDetailsDialog(voter: voter),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is SearchError) {
                    return Center(
                        child: Text(
                            'Error: ${state.message}. Please try again.'));
                  } else {
                    return const Center(
                        child: Text('Enter search terms to begin.'));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
