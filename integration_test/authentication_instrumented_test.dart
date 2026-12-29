import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:provider/provider.dart';
import 'package:task_1/dashboard_screen.dart';
import 'package:task_1/login_screen.dart';
import 'package:task_1/repo/product_repo.dart';
import 'package:task_1/repo/product_repo_imp.dart';
import 'package:task_1/repo/user_repo.dart';
import 'package:task_1/repo/user_repo_impl.dart';
import 'package:task_1/viewmodel/product_view_model.dart';
import 'package:task_1/viewmodel/user_view_model.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  group("Login register flow test", () {
    testWidgets(
      'GIVEN login screen WHEN user registers a new account and then logs in THEN dashboard screen is shown',
      (WidgetTester tester) async {
        final mockAuth = MockFirebaseAuth();
        final fakeFirestore = FakeFirebaseFirestore();

        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider<UserRepo>(
                create: (_) => UserRepoImpl(
                  firebaseAuth: mockAuth,
                  db: fakeFirestore,
                ),
              ),
              ChangeNotifierProvider<UserViewModel>(
                create: (context) =>
                    UserViewModel(userRepo: context.read<UserRepo>()),
              ),
              Provider<ProductRepo>(
                create: (_) => ProductRepoImpl(db: fakeFirestore),
              ),
              ChangeNotifierProvider<ProductViewModel>(
                create: (context) => ProductViewModel(
                  productRepo: context.read<ProductRepo>(),
                ),
              ),
            ],
            child: const MaterialApp(home: login_screen()),
          ),
        );

        // go to register screen
        await tester.tap(find.byKey(const Key("btnGoToRegister")));
        await tester.pumpAndSettle();

        // fill register form
        await tester.enterText(find.byKey(const Key("registerName")), "Sita");
        await tester.enterText(
            find.byKey(const Key("registerEmail")), "sita@gmail.com");
        await tester.enterText(
            find.byKey(const Key("registerPassword")), "sita12345");

        // close keyboard, then press register
        FocusManager.instance.primaryFocus?.unfocus();
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key("btnRegister")));
        await tester.pumpAndSettle();

        // back on login screen, now login
        await tester.enterText(
            find.byKey(const Key("loginEmail")), "sita@gmail.com");
        await tester.enterText(
            find.byKey(const Key("loginPassword")), "sita12345");

        FocusManager.instance.primaryFocus?.unfocus();
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key("btnLogin")));
        await tester.pumpAndSettle();

        expect(find.byType(DashboardScreen), findsOneWidget);
      },
    );
  });
}
