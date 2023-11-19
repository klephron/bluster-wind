import 'package:bluster_mobile/features/authorization/presentation/ui/auth_page.dart';
import 'package:bluster_mobile/features/authorization/presentation/view_model/auth_view_model.dart';
import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/features/create_post/presentation/ui/create_post_screen.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/registration_screen.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/registration_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Evolventa'
      ),
      home: ChangeNotifierProvider(
        create: (_) => RegistrationViewModel(),
        child: const RegistrationScreen())
    );
  }
}