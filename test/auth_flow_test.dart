import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:task_1/dashboard_screen.dart';
import 'package:task_1/forget_password_screen.dart';
import 'package:task_1/login_screen.dart';
import 'package:task_1/model/user_model.dart';
import 'package:task_1/register_screen.dart';
import 'package:task_1/repo/user_repo.dart';
import 'package:task_1/viewmodel/user_view_model.dart';

void main() {
  for (final failPasswordReset in [false, true]) {
    testWidgets(
      failPasswordReset
          ? 'reset form shows a request error'
          : 'reset form requests an email through the repository',
      (tester) async {
        final repo = _TestUserRepo(failPasswordReset: failPasswordReset);
        await tester.pumpWidget(
          ChangeNotifierProvider(
            create: (_) => UserViewModel(userRepo: repo),
            child: const MaterialApp(home: ForgetPassword()),
          ),
        );
        await tester.enterText(find.byType(TextFormField), ' new-user@example.com ');
        final send = find.widgetWithText(ElevatedButton, 'Send Reset Link');
        await tester.ensureVisible(send);
        await tester.tap(send);
        await tester.pumpAndSettle();

        expect(repo.resetEmail, 'new-user@example.com');
        final message = failPasswordReset
            ? 'Exception: Reset unavailable'
            : 'If this email is registered, check your inbox and Spam for a reset link.';
        expect(find.text(message), findsOneWidget);
      },
    );
  }

  test('account creation still succeeds when the profile write is denied', () async {
    final repo = _TestUserRepo(denyProfileWrite: true);
    final vm = UserViewModel(userRepo: repo);
    addTearDown(vm.dispose);

    final success = await vm.register(
      'new-user@example.com',
      'test-password',
      'Test User',
    );

    expect(success, isTrue);
    expect(repo.signedIn, isFalse);
    expect(repo.profile, isNull);
    expect(vm.error, contains('permission-denied'));
  });

  testWidgets('signup, sign-in, and profile logout', (
    tester,
  ) async {
    final repo = _TestUserRepo();
    const email = 'new-user@example.com';
    const password = 'test-password';
    const toastChannel = MethodChannel('PonnamKarthik/fluttertoast');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(toastChannel, (_) async => true);
    addTearDown(() => messenger.setMockMethodCallHandler(toastChannel, null));
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(800, 1000);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => UserViewModel(userRepo: repo),
        child: MaterialApp(home: login_screen()),
      ),
    );
    await tester.tap(find.text("Don't have an account? Sign up"));
    await tester.pumpAndSettle();
    expect(find.byType(RegisterScreen), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Test User');
    await tester.enterText(fields.at(1), email);
    await tester.enterText(fields.at(2), password);
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register'));
    await tester.pumpAndSettle();

    expect(find.byType(login_screen), findsOneWidget);
    expect(find.byType(DashboardScreen), findsNothing);
    expect(repo.signedIn, isFalse);
    expect(repo.profile?.toMap(), {
      'id': _TestUserRepo.userId,
      'name': 'Test User',
      'email': email,
    });

    await tester.enterText(fields.at(0), email);
    await tester.enterText(fields.at(1), 'wrong-password');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();
    expect(find.byType(login_screen), findsOneWidget);
    expect(repo.signedIn, isFalse);

    await tester.enterText(fields.at(1), password);
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardScreen), findsOneWidget);
    expect(repo.signedIn, isTrue);

    await tester.tap(find.text('profile'));
    await tester.pumpAndSettle();
    expect(find.text('Logout'), findsNothing);
    await tester.tap(find.byIcon(Icons.more_horiz));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();

    final login = find.byType(login_screen);
    expect(login, findsOneWidget);
    expect(find.byType(DashboardScreen, skipOffstage: false), findsNothing);
    expect(tester.element(login).read<UserViewModel>().userId, isNull);
    expect(repo.signedIn, isFalse);
    await tester.pump(const Duration(seconds: 1));
  });
}

class _TestUserRepo implements UserRepo {
  _TestUserRepo({this.denyProfileWrite = false, this.failPasswordReset = false});

  static const userId = 'test-user';
  final bool denyProfileWrite;
  final bool failPasswordReset;
  String? resetEmail;
  String? _email;
  String? _password;
  bool signedIn = false;
  UserModel? profile;

  @override
  Future<String> register(String email, String password) async {
    _email = email;
    _password = password;
    signedIn = true;
    return userId;
  }

  @override
  Future<void> addUser(String id, UserModel model) async {
    expect(signedIn, isTrue);
    expect(id, userId);
    if (denyProfileWrite) throw Exception('permission-denied');
    profile = model;
  }

  @override
  Future<void> signOut() async {
    signedIn = false;
  }

  @override
  Future<void> forgetPassword(String email) async {
    resetEmail = email;
    if (failPasswordReset) throw Exception('Reset unavailable');
  }

  @override
  Future<String> login(String email, String password) async {
    if (email != _email || password != _password) {
      throw Exception('Invalid credentials');
    }
    signedIn = true;
    return userId;
  }

  @override
  Future<UserModel> getUserByiD(String id) async {
    return profile ?? UserModel(id: id, name: 'Test User', email: _email ?? '');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
