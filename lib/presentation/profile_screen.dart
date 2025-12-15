import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voter_data_manage/injection_container.dart' as di;
import 'package:voter_data_manage/presentation/auth/bloc/auth_bloc.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_event.dart';
import 'package:voter_data_manage/presentation/auth/bloc/auth_state.dart';
import 'package:voter_data_manage/presentation/profile/bloc/profile_bloc.dart';
import 'package:voter_data_manage/presentation/profile/bloc/profile_event.dart';
import 'package:voter_data_manage/presentation/profile/bloc/profile_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<ProfileBloc>(),
      child: const ProfileView(),
    );
  }
}

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    final user = (context.read<AuthBloc>().state as AuthAuthenticated).user;
    _nameController = TextEditingController(text: user.name);
    _emailController = TextEditingController(text: user.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Settings'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<ProfileBloc, ProfileState>(
            listener: (context, state) {
              if (state is ProfileUpdateSuccess) {
                // Notify the central AuthBloc that the user has been updated.
                context.read<AuthBloc>().add(UserUpdated(state.user));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Profile updated successfully!')),
                );
              } else if (state is ProfileUpdateFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
              }
            },
          ),
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              // When the AuthBloc's user data changes, refresh the text controllers.
              if (state is AuthAuthenticated) {
                if (_nameController.text != state.user.name) {
                  _nameController.text = state.user.name;
                }
                if (_emailController.text != state.user.email) {
                  _emailController.text = state.user.email;
                }
              }
            },
          ),
        ],
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Manage your account information',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 24.0),
              Card(
                elevation: 4.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.person, color: Color(0xFF4F46E5)),
                          SizedBox(width: 8.0),
                          Text(
                            'Profile Information',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24.0),
                      _buildTextField('Full Name', _nameController),
                      const SizedBox(height: 16.0),
                      _buildTextField('Email Address', _emailController, isEnabled: false),
                      const SizedBox(height: 16.0),
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          final roleText = (state as AuthAuthenticated)
                              .user
                              .role
                              .toString()
                              .split('.')
                              .last;
                          return _buildTextField(
                            'Role',
                            TextEditingController(text: roleText),
                            isEnabled: false,
                          );
                        },
                      ),
                      const SizedBox(height: 24.0),
                      BlocBuilder<ProfileBloc, ProfileState>(
                        builder: (context, state) {
                          if (state is ProfileUpdateLoading) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          return SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              icon: const Icon(Icons.save, color: Colors.white),
                              label: const Text('Save Changes', style: TextStyle(color: Colors.white)),
                              onPressed: () {
                                final name = _nameController.text;
                                context.read<ProfileBloc>().add(UpdateProfileEvent(name));
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4F46E5),
                                padding: const EdgeInsets.symmetric(vertical: 16.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    {bool isEnabled = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 8.0),
        TextFormField(
          controller: controller,
          enabled: isEnabled,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            fillColor: isEnabled ? Colors.white : Colors.grey[200],
            filled: true,
          ),
        ),
      ],
    );
  }
}
