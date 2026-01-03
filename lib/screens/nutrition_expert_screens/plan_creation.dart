import 'package:flutter/material.dart';
import 'package:health_and_fitness_tracker/widgets/auth_head.dart';
import 'package:health_and_fitness_tracker/widgets/custome_button.dart';

import '../../functions/get_size.dart';
import '../../statics/static_color.dart';
import '../../widgets/custome_text_filed.dart';

class AddNutritionPlanForm  extends StatefulWidget {
  @override
  _AddNutritionPlanFormState  createState() => _AddNutritionPlanFormState ();
}

class _AddNutritionPlanFormState  extends State<AddNutritionPlanForm > {
  final _formKey = GlobalKey<FormState>();
  List<String> list =  ["Breakfast", "Lunch", "Dinner", "Snack"];
  String dropdownValue='Breakfast';
  // Form fields
  String title = '';
  String description = '';
  int calories = 0;
  String mealType = 'Breakfast';
  List<String> foods = [];
  String imageUrl = '';
  final _foodController = TextEditingController();

  @override
  void dispose() {
    _foodController.dispose();
    super.dispose();
  }

  void _addFood() {
    if (_foodController.text.isNotEmpty) {
      setState(() {
        foods.add(_foodController.text);
        _foodController.clear();
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();


      // Perform the action to save or send data
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Exercise Plan Added!")),
      );

      // Reset form after submission
      setState(() {
        foods.clear();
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
                  labelText: 'Calories',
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
                  "Foods",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _foodController,
                        decoration: InputDecoration(
                          hintText: "Add an Foods item",
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.add),
                      onPressed: _addFood,
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8.0,
                  children: foods
                      .map((exercise) => Chip(
                    label: Text(exercise),
                    deleteIcon: Icon(Icons.close),
                    onDeleted: () {
                      setState(() {
                        foods.remove(exercise);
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


