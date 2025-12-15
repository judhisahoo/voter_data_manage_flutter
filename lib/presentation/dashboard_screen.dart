import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/domain/auth/entities/user.dart';
import 'package:voter_data_manage/presentation/admin_drawer.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_bloc.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_state.dart';
import 'package:voter_data_manage/presentation/dashboard/widgets/recent_activity_list.dart';
import 'package:voter_data_manage/presentation/dashboard/widgets/stats_card.dart';
import 'package:voter_data_manage/presentation/search_data_screen.dart';
import 'package:voter_data_manage/presentation/support_drawer.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        // Ensure we only build the dashboard when authenticated
        if (state is! AuthAuthenticated) {
          // This is a fallback and should ideally not be reached
          // if the navigation in main.dart is correct.
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Now we can safely access the user from the current state.
        final User user = state.user;

        return Scaffold(
          backgroundColor: const Color(0xFFF0F2F5),
          appBar: AppBar(
            title: const Text('Dashboard'),
            backgroundColor: Colors.white,
            elevation: 1,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 32.0),
                child: IconButton(
                  icon: const Icon(Icons.search, size: 30),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SearchDataScreen()),
                    );
                  },
                ),
              ),
            ],
          ),
          drawer: user.role == UserRole.admin
              ? const AdminDrawer()
              : const SupportDrawer(),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back,\n${user.name}',
                  style: const TextStyle(
                    fontSize: 28.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  'Role: ${user.role.toString().split('.').last}',
                  style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.grey[700],
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  'Total: 240', // Placeholder
                  style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 24.0),
                DashboardStatsCard(
                  title: 'My Searches',
                  value: '84',
                  iconWidget: Container(
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4F46E5),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: const Icon(Icons.search, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 16.0),
                DashboardStatsCard(
                  title: 'Records Found',
                  value: '156',
                  iconWidget: Container(
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: const Icon(Icons.people, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 24.0),
                const RecentActivityList(),
              ],
            ),
          ),
        );
      },
    );
  }
}
