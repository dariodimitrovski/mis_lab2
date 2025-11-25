import 'package:flutter/material.dart';
import '../services/api_service.dart';

class MealDetailScreen extends StatelessWidget {
  final String id;
  const MealDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final ApiService api = ApiService();

    return Scaffold(
      appBar: AppBar(title: const Text("Meal Detail")),
      body: FutureBuilder(
        future: api.fetchMealDetail(id),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final meal = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(meal.thumbnail),
                const SizedBox(height: 10),
                Text(meal.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),

                const Text("Ingredients:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ...meal.ingredients.entries.map((e) => Text("${e.key}: ${e.value}")),

                const SizedBox(height: 20),
                const Text("Instructions:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(meal.instructions),

                if (meal.youtube.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Text("YouTube: ${meal.youtube}", style: const TextStyle(color: Colors.blue)),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
