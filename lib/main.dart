import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/injection_container.dart' as di;
import 'package:voter_data_manage/presentation/auth/bloc/auth_bloc.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_event.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_state.dart';
import 'package:voter_data_manage/presentation/dashboard_screen.dart';
import 'package:voter_data_manage/presentation/login_screen.dart';
import 'package:voter_data_manage/presentation/search/bloc/search_bloc.dart';

// Global keys
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.sl<AuthBloc>()..add(AppStarted()),
        ),
        BlocProvider(
          create: (_) => di.sl<SearchBloc>(),
        ),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        title: 'Voter Data Management',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticated) {
              return const DashboardScreen();
            } else {
              // For AuthUnauthenticated, AuthLoading, AuthFailure, and AuthInitial
              return const LoginScreen();
            }
          },
        ),
      ),
    );
  }
}
