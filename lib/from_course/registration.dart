import 'package:flutter/material.dart';

void main() {
  runApp(RegisterForm());
}

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  bool _hidePass = true;

  final _nameController = TextEditingController();

  final _phoneController = TextEditingController();

  final _emailController = TextEditingController();

  final _lifsController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _lifsController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Register Form")),
        body: Form(
          child: ListView(
            padding: EdgeInsets.all(16),
            children: [
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "Full Name *",
                  hintText: "Klichka tvoya?",
                  prefixIcon: Icon(Icons.person_3),
                  suffixIcon: Icon(Icons.delete),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    borderSide: BorderSide(color: Colors.grey, width: 2),
                  ),
                ),
              ),

              Padding(padding: EdgeInsets.symmetric(vertical: 10)),

              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(
                  labelText: "Phone Number *",
                  hintText: "Cifry tvoyi",
                  prefixIcon: Icon(Icons.phone),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                ),
                keyboardType: TextInputType.phone,
              ),

              Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: "Email Address *",
                    hintText: "example@xmail.com",
                    icon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
              ),

              Padding(padding: EdgeInsets.symmetric(vertical: 10)),

              TextFormField(
                controller: _lifsController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: "Life Story *",
                  border: OutlineInputBorder(),
                ),
              ),

              Padding(padding: EdgeInsets.symmetric(vertical: 10)),

              TextFormField(
                obscureText: _hidePass,
                maxLength: 10,
                decoration: InputDecoration(
                  labelText: "Password *",
                  icon: Icon(Icons.security),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _hidePass = !_hidePass;
                      });
                    },
                    icon: Icon(
                      _hidePass ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
              ),
              Padding(padding: EdgeInsets.all(10)),

              TextFormField(
                obscureText: _hidePass,
                maxLength: 10,
                decoration: InputDecoration(
                  labelText: "Confirm Password *",
                  icon: Icon(Icons.border_color),
                ),
              ),

              Padding(padding: EdgeInsetsGeometry.only(top: 20)),

              FloatingActionButton(
                onPressed: _submitForm,
                backgroundColor: Colors.blue,
                child: Text(
                  "Submit Form",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    print('Name: ${_nameController.text}');
    print('Phone: ${_phoneController.text}');
    print('Email address: ${_emailController.text}');
    print('Life Story: ${_lifsController.text}');
  }
}
