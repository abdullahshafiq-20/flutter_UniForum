import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'app/app_bloc_providers.dart';
import 'app/theme.dart';
import 'features/auth/ui/login_page.dart';
import 'features/auth/ui/signup_page.dart';
import 'features/forums/ui/forum_list_page.dart';
import 'features/forums/ui/forum_detail_page.dart';
import 'features/forums/ui/create_topic_page.dart';
import 'features/forums/models/forum_topic_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set system UI overlay style for immersive dark experience
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.background,
    systemNavigationBarIconBrightness: Brightness.light,
  ));

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const UniForumApp());
}

class UniForumApp extends StatelessWidget {
  const UniForumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBlocProviders(
      child: MaterialApp(
        title: 'UniForum',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        initialRoute: '/login',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/login':
              return FadeScalePageRoute(page: const LoginPage());
            case '/signup':
              return SlidePageRoute(page: const SignUpPage());
            case '/forums':
              return FadeScalePageRoute(page: const ForumListPage());
            case '/topic-detail':
              final topic = settings.arguments as ForumTopic;
              return SlidePageRoute(
                page: ForumDetailPage(topic: topic),
              );
            case '/create-topic':
              return SlidePageRoute(page: const CreateTopicPage());
            default:
              return FadeScalePageRoute(page: const LoginPage());
          }
        },
      ),
    );
  }
}
