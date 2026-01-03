import '../../functions/get_size.dart';

import 'package:flutter/material.dart';

import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../models/user_model.dart';

import '../../services/auth_services.dart';
import '../../statics/static_color.dart';
import '../../widgets/auth_head.dart';
import '../../widgets/custome_button.dart';
import '../../widgets/custome_text_filed.dart';
import '../../widgets/register_row.dart';

import '../fitness_expert_screens/fitness_home.dart';
import '../nutrition_expert_screens/nutarion_home.dart';
import '../user_screens/UserHome.dart';
import 'login.dart';

class RegisterPage extends StatefulWidget {
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  //TextEditingController rePinController = TextEditingController();
  List<String> list = <String>['Fitness Expert', 'Nutrition Expert', 'User'];
  String dropdownValue = 'User';

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passController.dispose();
    ageController.dispose();
    phoneController.dispose();
  }

  String? email;

  String? name;

  String? password;

  String? fatherCode;

  String? age;

  bool islodaing = false;

  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KprimaryColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: ModalProgressHUD(
          inAsyncCall: islodaing,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  AuthHead(name: ""),
                  CustumeTextField(
                    labelText: 'Name',
                    ispass: false,
                    validetor: (value) {
                      if (value.isEmpty) {
                        return 'enter valid name';
                      }
                      return null; // Validation passed
                    },
                    onchange: (data) {
                      name = data;
                      setState(() {});
                    },
                    hint: "John Smith",
                    textEditingController: nameController,
                    textInputType: TextInputType.name,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CustumeTextField(
                    labelText: "Email",
                    ispass: false,
                    validetor: (value) {
                      if (value.isEmpty) {
                        return 'Enter valid Email';
                      }
                      if (!RegExp(
                              r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$')
                          .hasMatch(value)) {
                        return 'please Enter valid Email';
                      }
                      return null; // Validation passed
                    },
                    onchange: (data) {
                      email = data;
                      setState(() {});
                    },
                    textEditingController: emailController,
                    textInputType: TextInputType.emailAddress,
                    hint: "example@gmial.com",
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CustumeTextField(
                    labelText: "Age",
                    validetor: (data) {
                      if (data.isEmpty) {
                        return 'Enter valid Age';
                      }
                      // Simple password length check
                      return null; // Validation passed
                    },
                    onchange: (data) {
                      password = data;
                      setState(() {});
                    },
                    hint: "22",
                    ispass: false,
                    textEditingController: ageController,
                    textInputType: TextInputType.number,
                  ),
                  const SizedBox(height: 10),
                  CustumeTextField(
                    labelText: "Phone",
                    validetor: (data) {
                      if (data.isEmpty) {
                        return 'Enter valid phone';
                      }
                      // Simple password length check
                      return null; // Validation passed
                    },
                    onchange: (data) {
                      password = data;
                      setState(() {});
                    },
                    hint: "0123456789",
                    ispass: false,
                    textEditingController: phoneController,
                    textInputType: TextInputType.phone,
                  ),
                  const SizedBox(height: 10),
                  CustumeTextField(
                    labelText: "password",
                    validetor: (data) {
                      if (data.isEmpty) {
                        return 'Enter valid Password';
                      }
                      // Simple password length check
                      if (data.length < 8) {
                        return 'Password must be at least 8 characters long';
                      }
                      return null; // Validation passed
                    },
                    onchange: (data) {
                      password = data;
                      setState(() {});
                    },
                    hint: "*********",
                    ispass: true,
                    textEditingController: passController,
                    textInputType: TextInputType.visiblePassword,
                  ),
                  Container(
                    width: GetSize.getWidth(context) * .9,
                    height: 70,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: KsecondColor)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: DropdownButton<String>(
                        value: dropdownValue,
                        icon: Icon(
                          Icons.arrow_downward,
                          color: KsecondColor,
                        ),
                        elevation: 16,
                        style: const TextStyle(color: Colors.black),
                        onChanged: (String? value) {
                          // This is called when the user selects an item.
                          setState(() {
                            dropdownValue = value!;
                          });
                        },
                        items:
                            list.map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  CustomeButton(
                    text: "Register",
                    ontab: () async {
                      UserModel usermodel = UserModel(
                        id: 'id',
                        name: nameController.text,
                        email: emailController.text,
                        password: passController.text,
                        phone: phoneController.text,
                        age: ageController.text,
                        rule: dropdownValue,
                        admin: false,
                      );

                      register(userModel: usermodel);
                    },
                  ),
                  const SizedBox(height: 20),
                  RegisterRow(
                      text1: 'Have an Account ?  ',
                      text2: 'Login',
                      screen: LoginPage()),
                  const SizedBox(
                    height: 50,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void register({userModel}) async {
    if (formKey.currentState!.validate()) {
      islodaing = true;
      setState(() {});
      await Auth.register(userModel: userModel, ctx: context);
      islodaing = false;
      setState(() {});
    }
  }
}
