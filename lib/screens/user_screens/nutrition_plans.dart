import 'package:flutter/material.dart';
import 'package:health_and_fitness_tracker/statics/static_color.dart';

class NutritionPlans {
  final String title;
  final String description;
  final int calories;
  final String mealType; // e.g., Breakfast, Lunch, Dinner
  final List<String> foods; // List of foods included in the plan
  final String imageUrl; // Image to represent the plan

  NutritionPlans({
    required this.title,
    required this.description,
    required this.calories,
    required this.mealType,
    required this.foods,
    required this.imageUrl,
  });

  // Method to render the UI for the Nutrition Plan post
  Widget renderPlan({required bool edit}) {
    return Card(
      margin: EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),

      ),
      elevation: 5,
      shadowColor: KsecondColor,
      child: Stack(

        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Display the image
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  imageUrl,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Display the title
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    // Display the meal type and calories
                    Text(
                      "$mealType - $calories Calories",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 8),
                    // Display the description
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 16),
                    // Display the list of foods
                    Text(
                      "Included Foods:",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    ...foods.map((food) => Text("- $food")).toList(),
                  ],
                ),
              ),
            ],
          ),
         edit? Align(
            alignment: Alignment(1, 1),
            child: PopupMenuButton<String>(
              onSelected: (value) {
                print('You selected: $value');
              },
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem(value: 'Item 1', child: Text('Edit')),
                  PopupMenuItem(value: 'Item 2', child: Text('Delete')),

                ];
              },
            ),
          ):SizedBox(),
        ],
      ),
    );
  }
}

// Example usage of the NutritionPlans class in a Flutter app
class NutritionPlanPost extends StatelessWidget {
  final bool edit;

  final NutritionPlans plan = NutritionPlans(
    title: "Healthy Breakfast",
    description: "Start your day with a nutritious and balanced breakfast.",
    calories: 350,
    mealType: "Breakfast",
    foods: ["Oatmeal", "Banana", "Almonds", "Green Tea"],
    imageUrl: "assets/images/food.jpg",
  );

  NutritionPlanPost({super.key, required this.edit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KsecondColor.withOpacity(0.2),
      body: ListView.builder(
        itemBuilder: (context,i){
          return plan.renderPlan(edit: edit);
        },
      ),
    );
  }
}


