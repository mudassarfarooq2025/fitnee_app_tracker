import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/activity.dart';
import '../provider/activity_provider.dart';
import '../providers/activity_provider.dart';

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  final stepsController = TextEditingController();
  final durationController = TextEditingController();
  final calController = TextEditingController();
  DateTime? pickedDate;
  String? selectedType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Activity")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: selectedType,
                items: const [
                  DropdownMenuItem(value: "Steps", child: Text("Steps")),
                  DropdownMenuItem(value: "Workout", child: Text("Workout")),
                ],
                onChanged: (val) => setState(() => selectedType = val),
                decoration: const InputDecoration(labelText: "Type"),
              ),
              TextFormField(
                controller: stepsController,
                decoration: const InputDecoration(labelText: "Steps"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: durationController,
                decoration: const InputDecoration(labelText: "Duration (min)"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: calController,
                decoration: const InputDecoration(labelText: "Calories"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final act = Activity(
                    date: pickedDate ?? DateTime.now(),
                    type: selectedType ?? "Other",
                    steps: int.tryParse(stepsController.text) ?? 0,
                    durationMinutes: int.tryParse(durationController.text) ?? 0,
                    calories: double.tryParse(calController.text) ?? 0.0,
                  );

                  final provider =
                  Provider.of<ActivityProvider>(context, listen: false);
                  await provider.add(act);
                  Navigator.pop(context);
                },
                child: const Text("Save"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
