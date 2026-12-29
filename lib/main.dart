import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:task_1/repo/image_repo.dart';
import 'package:task_1/repo/image_repo_impl.dart';
import 'package:task_1/repo/product_repo.dart';
import 'package:task_1/repo/product_repo_imp.dart';
import 'package:task_1/repo/user_repo.dart';
import 'package:task_1/repo/user_repo_impl.dart';
import 'package:task_1/view/splash_screen.dart';
import 'package:task_1/viewmodel/image_view_model.dart';
import 'package:task_1/viewmodel/product_view_model.dart';
import 'package:task_1/viewmodel/user_view_model.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization error: $e");
  }

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<UserRepo>(create: (_) => UserRepoImpl()),
        ChangeNotifierProvider<UserViewModel>(
            create: (context) => UserViewModel(userRepo: context.read<UserRepo>()),
        ),
        Provider<ProductRepo>(create: (_) => ProductRepoImpl()),
        ChangeNotifierProvider<ProductViewModel>(
            create: (context) => ProductViewModel(productRepo: context.read<ProductRepo>()),
        ),
        Provider<ImageRepo>(create: (_) => ImageRepoImpl()),
        ChangeNotifierProvider(
            create: (context) =>
                ImageViewModel(imageRepo: context.read<ImageRepo>()),
        ),
      ],
      child: MaterialApp(

        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: SplashScreen(),
      ),
    );
  }
}

