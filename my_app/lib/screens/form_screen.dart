import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({Key? key}) : super(key : key);

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailControler = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedGender = 'Male';

  @override
  void dispose(){
    _nameController.dispose();
    _emailControler.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if(_formKey.currentState!.validate()){
      final userData = UserData.fromController(
        name: _nameController.text,
        email: _emailControler.text,
        phone: _phoneController.text,
        gender: _selectedGender,
      );
      ResultDialog.show(context, userData);
    }
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please Enter your Name: ';
    }
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please Enter your Email: ';
    }
    if (!value.contains('@')) {
      return 'Please Enter valid Email Address: ';
    }
    return null;
  }

  String? _validatePhone (String? value) {
    if (value == null || value.isEmpty) {
      return 'Please Enter your Phone Number: ';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text ('User Registration Form'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all (16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextFormField(
                  controller: _nameController,
                  labelText: 'Full Name',
                  prefixIcon: Icons.person,
                  validator: _validateName
              ),
              const SizedBox (height: 16),

              CustomTextFormField(
                  controller: _emailControler,
                  labelText: 'Email Address',
                  prefixIcon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: _validateEmail
              ),
              const SizedBox (height: 16),

              CustomTextFormField(
                  controller: _phoneController,
                  labelText: 'Phone Number',
                  prefixIcon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: _validatePhone
              ),
              const SizedBox (height: 16),

              GenderRadioGroup (
                selectedGender: _selectedGender,
                onChanged: (value) {
                  setState(() {
                    _selectedGender = value;
                  });
                },
              ),
              const SizedBox (height: 16),
              ElevatedButton (
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text (
                    'submit',
                    style: TextStyle (fontSize: 16),
                  )
              )
            ],
          ),
        ),
      ),
    );
  }
}