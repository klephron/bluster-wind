import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/core/utils/sp_storage.dart';
import 'package:bluster_mobile/features/authorization/presentation/ui/auth_page.dart';
import 'package:bluster_mobile/features/authorization/presentation/view_model/auth_view_model.dart';
import 'package:bluster_mobile/features/comments_list/presentation/ui/comments_list_screen.dart';
import 'package:bluster_mobile/features/comments_list/presentation/view_model/comments_list_view_model.dart';
import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/features/create_post/presentation/ui/create_post_screen.dart';
import 'package:bluster_mobile/features/feed/presentation/ui/feed_screen.dart';
import 'package:bluster_mobile/features/feed/presentation/view_model/feed_view_model.dart';
import 'package:bluster_mobile/features/profile/domain/entity/edit_profile_entity.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/edit_profile_screen.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/profile_screen.dart';
import 'package:bluster_mobile/features/profile/presentation/view_model/profile_view_model.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/registration_screen.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/registration_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    String token = spStorage.getToken() ?? "";
    //String initialRoute = (token == "") ? NavRoute.auth.name : NavRoute.feed.name;
    String initialRoute = "/edit";
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Evolventa',
        highlightColor: Colors.transparent,
      ),
      initialRoute: initialRoute,
      onGenerateRoute: (RouteSettings settings) {
        if (settings.name == NavRoute.profile.name) {
          return MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider(
                  create: (_) => ProfileViewModel(),
                  child: ProfileScreen(arguments: settings.arguments as ProfileArgs)));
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
        NavRoute.feed.name: (context) => ChangeNotifierProvider(
              create: (_) => FeedViewModel(),
              child: const FeedScreen(),
            ),
        NavRoute.comments.name: (context) => ChangeNotifierProvider(
              create: (context) => CommentsListViewModel(),
              child: const CommentsListScreen(),
            ),
        "/edit":(context) => EditProfileScreen(profileEntity: EditProfileEntity(
          firstname: "Roma",
          lastname: "Kreeaat",
          aboutMe: "ASfknl fskla fjsakljkjf aksfj k.",
          email: "rewjfp@fdl;as.com",
          birthDate: DateTime.now(),
          sex: GenderEnum.MALE,
          location: "Moscow",
          accountPrivacy: AccountPrivacy.PRIVATE
        ))  // TODO убрать
      },
    );
  }
}
