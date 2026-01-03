import 'package:flutter/material.dart';

import '../../statics/static_color.dart';

class ExercisePlans {
  final String title;
  final String description;
  final int duration; // Duration in minutes
  final String difficulty; // e.g., Beginner, Intermediate, Advanced
  final List<String> exercises; // List of exercises included in the plan
  final String imageUrl; // Image to represent the plan

  ExercisePlans({
    required this.title,
    required this.description,
    required this.duration,
    required this.difficulty,
    required this.exercises,
    required this.imageUrl,
  });

  // Method to render the UI for the Exercise Plan post
  Widget renderPlan({required bool edit}) {
    return Card(
      margin: EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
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
                  fit: BoxFit.fill,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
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
                    // Display the duration and difficulty level
                    Text(
                      "Duration: $duration min | Difficulty: $difficulty",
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
                    // Display the list of exercises
                    Text(
                      "Exercises:",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    ...exercises.map((exercise) => Text("- $exercise")).toList(),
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

// Example usage of the ExercisePlans class in a Flutter app
class ExercisePlanPost extends StatelessWidget {
  final bool edit;
  final ExercisePlans plan = ExercisePlans(
    title: "Full Body Workout",
    description:
    "A balanced workout plan to target all major muscle groups and improve overall fitness.",
    duration: 45,
    difficulty: "Intermediate",
    exercises: [
      "Jumping Jacks",
      "Push-ups",
      "Squats",
      "Lunges",
      "Plank",
      "Burpees"
    ],
    imageUrl: "assets/images/full-body-workout.avif",
  );

   ExercisePlanPost({super.key, required this.edit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KsecondColor.withOpacity(0.2),
      body: ListView.builder(
        itemBuilder: (context,i){
          return plan.renderPlan(edit: edit);
        },
      )
    );
  }
}


