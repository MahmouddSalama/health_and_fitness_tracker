import 'package:flutter/material.dart';
import 'package:health_and_fitness_tracker/widgets/auth_head.dart';
import 'package:health_and_fitness_tracker/widgets/custome_button.dart';

import '../../functions/get_size.dart';
import '../../statics/static_color.dart';
import '../../widgets/custome_text_filed.dart';

class AddExercisePlanForm extends StatefulWidget {
  @override
  _AddExercisePlanFormState createState() => _AddExercisePlanFormState();
}

class _AddExercisePlanFormState extends State<AddExercisePlanForm> {
  final _formKey = GlobalKey<FormState>();
  List<String> list = ["Beginner", "Intermediate", "Advanced"];
  String dropdownValue='Beginner';
  // Form fields
  String title = '';
  String description = '';
  int duration = 0;
  String difficulty = 'Beginner';
  List<String> exercises = [];
  String imageUrl = '';
  final _exerciseController = TextEditingController();

  @override
  void dispose() {
    _exerciseController.dispose();
    super.dispose();
  }

  void _addExercise() {
    if (_exerciseController.text.isNotEmpty) {
      setState(() {
        exercises.add(_exerciseController.text);
        _exerciseController.clear();
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();
      print("Title: $title");
      print("Description: $description");
      print("Duration: $duration");
      print("Difficulty: $difficulty");
      print("Exercises: $exercises");
      print("Image URL: $imageUrl");

      // Perform the action to save or send data
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Exercise Plan Added!")),
      );

      // Reset form after submission
      setState(() {
        exercises.clear();
      });
      _formKey.currentState?.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    logo,
                    height: 100,
                  ),
                ),
                // Title field
                CustumeTextField(
                  validetor: (v){},
                  ispass: false,
                  labelText: 'Title',
                ),
                SizedBox(height: 10),
                CustumeTextField(
                  validetor: (v){},
                  ispass: false,
                  labelText: 'Description',
                ),
                SizedBox(height: 10),
                CustumeTextField(
                  validetor: (v){},
                  ispass: false,
                  labelText: 'Duration (minutes)',
                ),

                // Description field
                SizedBox(height: 16),

                // Difficulty Dropdown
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
                SizedBox(height: 16),
                CustumeTextField(
                  validetor: (v){},
                  ispass: false,
                  labelText: 'Image URL',
                ),
                // Exercises list
                Text(
                  "Exercises",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _exerciseController,
                        decoration: InputDecoration(
                          hintText: "Add an exercise",
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.add),
                      onPressed: _addExercise,
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8.0,
                  children: exercises
                      .map((exercise) => Chip(
                    label: Text(exercise),
                    deleteIcon: Icon(Icons.close),
                    onDeleted: () {
                      setState(() {
                        exercises.remove(exercise);
                      });
                    },
                  ))
                      .toList(),
                ),

                SizedBox(height: 24),

                // Submit button
                Center(child: CustomeButton(ontab: (){}, text: 'Add Plan'))
              ],
            ),
          ),
        ),
      ),
    );
  }
}


