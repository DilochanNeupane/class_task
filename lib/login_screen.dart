
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:task_1/register_screen.dart';
import 'package:task_1/forget_password_screen.dart';
import 'package:task_1/viewmodel/user_view_model.dart';

import 'dashboard_screen.dart';

class login_screen extends StatefulWidget {
  const login_screen({super.key});

  @override
  State<login_screen> createState() => _login_screenState();
}

class _login_screenState extends State<login_screen> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  bool visibility = true;

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final vm = context.watch<UserViewModel>();

    return Scaffold(
      resizeToAvoidBottomInset: true,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: SafeArea(

        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          padding: const EdgeInsets.symmetric(horizontal: 15),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,


            mainAxisSize: MainAxisSize.min,

            children: [


              Center(
                child: Text(
                  'Sign In',
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Welcome Text
              Center(
                child: Text(
                  'Welcome Back',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),

              const SizedBox(height: 15),


              Row(
                children: [

                  const SizedBox(width: 30),

                  Row(
                    children: [

                      Image.asset(
                        'assets/images/images.png',
                        width: 30,
                        height: 30,
                        fit: BoxFit.cover,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        'Facebook',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 40),

                  Row(
                    children: [

                      Image.asset(
                        'assets/images/google.jpg',
                        width: 30,
                        height: 30,
                        fit: BoxFit.cover,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        'Google',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),


              Row(
                children: [

                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                      thickness: 1,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                    ),
                    child: Text(
                      'OR',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                      thickness: 1,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),


              TextFormField(
                key: const Key("loginEmail"),
                controller: emailController,

                keyboardType: TextInputType.emailAddress,

                decoration: InputDecoration(

                  hint: Text('abc@gmail.com'),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Colors.grey,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Colors.blue,
                    ),
                  ),

                  filled: true,
                  fillColor: Colors.grey.shade200,
                ),
              ),

              const SizedBox(height: 30),


              TextFormField(
                key: const Key("loginPassword"),
                controller: passController,

                obscureText: visibility,

                decoration: InputDecoration(

                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        visibility = !visibility;
                      });
                    },

                    icon: Icon(
                      visibility
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),

                  hint: const Text('********'),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Colors.grey,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1,
                      color: Colors.blue,
                    ),
                  ),

                  fillColor: Colors.grey.shade100,
                  filled: true,
                ),
              ),

              const SizedBox(height: 15),


              Row(
                mainAxisAlignment: MainAxisAlignment.end,

                children: [

                  TextButton(
                    onPressed: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                          const ForgetPassword(),
                        ),
                      );

                    },

                    child: const Text(
                      'Forgot Password?',

                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 5),


              vm.loading == true

                  ? const Center(
                child: CircularProgressIndicator(),
              )

                  : SizedBox(
                height: 50,
                width: double.infinity,

                child: ElevatedButton(
                  key: const Key("btnLogin"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),

                  onPressed: () async {

                    final success = await vm.login(
                      emailController.text,
                      passController.text,
                    );

                    if (!context.mounted) return;

                    if (success) {


                      Fluttertoast.showToast(
                        msg: "login success",
                      );


                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DashboardScreen(),
                        ),
                      );

                    } else {

                      Fluttertoast.showToast(
                        msg: vm.error.toString(),
                      );

                    }
                  },

                  child: const Text("Sign In"),
                ),
              ),

              const SizedBox(height: 15),


              Center(
                child: TextButton(
                  key: const Key("btnGoToRegister"),
                  onPressed: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RegisterScreen(
                          name: 'dilochan',
                        ),
                      ),
                    );

                  },

                  child: const Text(
                    "Don't have an account? Sign up",
                  ),
                ),
              ),

              const SizedBox(height: 20),

            ],
          ),
        ),
      ),
    );
  }
}
