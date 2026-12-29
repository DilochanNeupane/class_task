import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:task_1/viewmodel/user_view_model.dart';

class RegisterScreen extends StatefulWidget {
  final String name;

  const RegisterScreen({super.key, required this.name});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController inputController = TextEditingController();

  bool visibility = true;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Center(child: Text("Register")),
          SizedBox(height: 100),

          // Text("Email"),
          SizedBox(height: 10),

          Text(widget.name),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  key: const Key("registerName"),
                  controller: nameController,
                  decoration: InputDecoration(
                    hint: Text("Full name"),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.transparent,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(width: 1, color: Colors.blue),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                  ),
                ),
              ),
              SizedBox(width: 10),
            ],
          ),

          SizedBox(height: 10),
          TextFormField(
            key: const Key("registerEmail"),
            controller: emailController,
            decoration: InputDecoration(
              hint: Text("abc@gmail.com"),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.blue),
              ),
              filled: true,
              fillColor: Colors.grey.shade200,
            ),
          ),
          SizedBox(height: 20),
          TextFormField(
            key: const Key("registerPassword"),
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
                  visibility == true ? Icons.visibility_off : Icons.visibility,
                ),
              ),
              hint: Text("*******"),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(width: 1, color: Colors.blue),
              ),
              filled: true,
              fillColor: Colors.grey.shade200,
            ),
          ),

          vm.loading == true? CircularProgressIndicator() :
          SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              key: const Key("btnRegister"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final success = await vm.register(
                  emailController.text,
                  passController.text,
                  nameController.text,
                );
                if (!context.mounted) return;
                if (success) {
                  Navigator.pop(context);
                  Fluttertoast.showToast(
                    msg: vm.error ?? "Registration successful",
                  );
                } else {
                  Fluttertoast.showToast(msg: vm.error.toString());
                }
              },
              child: Text("Register"),
            ),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Already have an account? Sign In"),
          ),
        ],
      ),
    );
  }
}
