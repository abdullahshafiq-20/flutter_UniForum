import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/firebase_auth_service.dart';
import '../services/firestore_forum_service.dart';
import '../services/repositories/auth_repository.dart';
import '../services/repositories/forum_repository.dart';

import '../features/auth/bloc/auth_bloc.dart';
import '../features/forums/bloc/forum_bloc.dart';

// ─── App BLoC Providers ────────────────────────────────────────
// Wires together all services, repositories, and blocs.
// Wrapped around the app widget in main.dart.

class AppBlocProviders extends StatelessWidget {
  final Widget child;

  const AppBlocProviders({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        // Provides AuthRepository with Firebase Auth instance
        RepositoryProvider<AuthRepository>(
          create: (_) => AuthRepository(
            FirebaseAuthService(FirebaseAuth.instance),
          ),
        ),
        // Provides ForumRepository with Firestore instance
        RepositoryProvider<ForumRepository>(
          create: (_) => ForumRepository(
            FirestoreForumService(FirebaseFirestore.instance),
          ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(
              context.read<AuthRepository>(),
            ),
          ),
          BlocProvider<ForumBloc>(
            create: (context) => ForumBloc(
              context.read<ForumRepository>(),
            ),
          ),
        ],
        child: child,
      ),
    );
  }
}
