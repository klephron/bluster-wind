import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/discussion_args.dart';
import 'package:bluster_mobile/core/navigation/arguments/edit_profile_args.dart';
import 'package:bluster_mobile/core/navigation/arguments/followers_args.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:bluster_mobile/core/utils/token_type.dart';
import 'package:bluster_mobile/features/authorization/presentation/ui/auth_page.dart';
import 'package:bluster_mobile/features/authorization/presentation/view_model/auth_view_model.dart';
import 'package:bluster_mobile/features/comments_list/presentation/ui/comments_list_screen.dart';
import 'package:bluster_mobile/features/comments_list/presentation/view_model/comments_list_view_model.dart';
import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/features/create_post/presentation/ui/create_post_screen.dart';
import 'package:bluster_mobile/features/discussion/presentation/ui/discusson_screen.dart';
import 'package:bluster_mobile/features/discussion/presentation/view_model/discussion_view_model.dart';
import 'package:bluster_mobile/features/feed/presentation/resources/feed_type_enum.dart';
import 'package:bluster_mobile/features/feed/presentation/ui/feed_screen.dart';
import 'package:bluster_mobile/features/feed/presentation/view_model/feed_view_model.dart';
import 'package:bluster_mobile/features/followers/presentation/ui/followers_screen.dart';
import 'package:bluster_mobile/features/followers/presentation/view_model/followers_view_model.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/edit_profile_screen.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/profile_screen.dart';
import 'package:bluster_mobile/features/profile/presentation/view_model/profile_view_model.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/registration_screen.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/registration_view_model.dart';
import 'package:bluster_mobile/features/settings/presentation/ui/settings_screen.dart';
import 'package:bluster_mobile/features/settings/presentation/view_model/settings_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    String token = spStorage.getToken(TokenType.ACCESS_TOKEN) ?? "";
    String initialRoute =
        (token == "") ? NavRoute.auth.name : NavRoute.feed.name;
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Bluster',
      theme: ThemeData(
        useMaterial3: false,
        primarySwatch: Colors.red,
        fontFamily: 'Evolventa',
        highlightColor: Colors.transparent,
      ),
      initialRoute: initialRoute,
      onGenerateInitialRoutes: (_) {
        if (initialRoute == NavRoute.auth.name) {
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
              create: (_) => FeedViewModel(feedType: FeedTypeEnum.HOME),
              child: const FeedScreen(),
            ),
          )
        ];
      },
      onUnknownRoute: (RouteSettings settings) {
        return MaterialPageRoute(
          builder: (_) => ChangeNotifierProvider(
            create: (_) => FeedViewModel(feedType: FeedTypeEnum.HOME),
            child: const FeedScreen(),
          ),
        );
      },
      onGenerateRoute: (RouteSettings settings) {
        if (settings.name == NavRoute.profile.name) {
          return MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider(
                  create: (_) => ProfileViewModel(),
                  child: ProfileScreen(
                      arguments: settings.arguments as ProfileArgs)));
        } else if (settings.name == NavRoute.editProfile.name) {
          return MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider(
                  create: (_) => ProfileViewModel(),
                  child: EditProfileScreen(
                      arguments: settings.arguments as EditProfileArgs)));
        } else if (settings.name == NavRoute.discussion.name) {
          return MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider(
                  create: (_) => DiscussionViewModel(),
                  child: DiscussionScreen(
                      arguments: settings.arguments as DiscussionArgs)));
        } else if (settings.name == NavRoute.followers.name) {
          return MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider(
                  create: (_) => FollowersViewModel(),
                  child: FollowersScreen(
                      arguments: settings.arguments as FollowersArgs)));
        }
        return null;
      },
      routes: {
        NavRoute.auth.name: (context) => ChangeNotifierProvider(
              create: (_) => AuthorizationViewModel(),
              child: const AuthorizationScreen(),
            ),
        NavRoute.registration.name: (context) => ChangeNotifierProvider(
              create: (_) => RegistrationViewModel(),
              child: const RegistrationScreen(),
            ),
        NavRoute.createPost.name: (context) => ChangeNotifierProvider(
              create: (_) => CreatePostViewModel(),
              child: const CreatePostScreen(),
            ),
        NavRoute.feed.name: (context, {feedType}) {
          final arguments = (ModalRoute.of(context)?.settings.arguments ??
              <String, FeedTypeEnum>{}) as Map;
          return ChangeNotifierProvider(
            create: (_) => FeedViewModel(feedType: arguments['feedType']),
            child: const FeedScreen(),
          );
        },
        NavRoute.comments.name: (context) => ChangeNotifierProvider(
              create: (context) => CommentsListViewModel(),
              child: const CommentsListScreen(),
            ),
        NavRoute.settings.name: (context) => ChangeNotifierProvider(
          create: (_) => SettingsViewModel(),
          child: const SettingsScreen(),
        ),
      },
    );
  }
}
