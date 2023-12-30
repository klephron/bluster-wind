import 'dart:developer';

import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:bluster_mobile/features/authorization/presentation/ui/auth_page.dart';
import 'package:bluster_mobile/features/authorization/presentation/view_model/auth_view_model.dart';
import 'package:bluster_mobile/features/comments_list/presentation/ui/comments_list_screen.dart';
import 'package:bluster_mobile/features/comments_list/presentation/view_model/comments_list_view_model.dart';
import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/features/create_post/presentation/ui/create_post_screen.dart';
import 'package:bluster_mobile/features/feed/presentation/ui/feed_screen.dart';
import 'package:bluster_mobile/features/feed/presentation/view_model/feed_view_model.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/profile_screen.dart';
import 'package:bluster_mobile/features/profile/presentation/view_model/profile_view_model.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/registration_screen.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/registration_view_model.dart';
import 'package:bluster_mobile/features/search/presentation/ui/search_screen.dart';
import 'package:bluster_mobile/features/search/presentation/view_model/search_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    String token = spStorage.getToken() ?? "";
    String initialRoute = (token == "") ? "/auth" : "/feed";
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Evolventa',
        highlightColor: Colors.transparent,
      ),
      initialRoute: initialRoute,
      onGenerateInitialRoutes: (_) {
        if (initialRoute == '/auth') {
          return [
            MaterialPageRoute(
              builder: (context) => ChangeNotifierProvider(
                create: (_) => AuthorizationViewModel(),
                child: const AuthorizationScreen(),
              ),
            )
          ];
        }
        return [
          MaterialPageRoute(
            builder: (context) => ChangeNotifierProvider(
              create: (_) => FeedViewModel(feedType: "home"),
              child: const FeedScreen(),
            ),
          )
        ];
      },
      routes: {
        '/auth': (context) => ChangeNotifierProvider(
              create: (_) => AuthorizationViewModel(),
              child: const AuthorizationScreen(),
            ),
        '/registration': (context) => ChangeNotifierProvider(
              create: (_) => RegistrationViewModel(),
              child: const RegistrationScreen(),
            ),
        '/create_post': (context) => ChangeNotifierProvider(
              create: (_) => CreatePostViewModel(),
              child: const CreatePostScreen(),
            ),
        '/feed': (context, {feedType}) {
          final arguments = (ModalRoute.of(context)?.settings.arguments ??
              <String, String>{}) as Map;
          return ChangeNotifierProvider(
            create: (_) => FeedViewModel(feedType: arguments['feedType']),
            child: const FeedScreen(),
          );
        },
        '/profile': (context) => ChangeNotifierProvider(
              create: (_) => ProfileViewModel(),
              child: const ProfileScreen(
                  accountType: AccountType.mine, userId: null),
            ),
        '/search': (context) => ChangeNotifierProvider(
              create: (_) => SearchViewModel(),
              child: const SearchScreen(),
            ),
        '/comments': (context) => ChangeNotifierProvider(
          create: (context) => CommentsListViewModel(),
          child: const CommentsListScreen(discussionId: 1),
        )
      },
    );
  }
}
