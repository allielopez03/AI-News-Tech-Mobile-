import 'package:flutter/material.dart';

class PersonalizedContentScreen extends StatefulWidget {
  const PersonalizedContentScreen({super.key});

  @override
  State<PersonalizedContentScreen> createState() =>
      _PersonalizedContentScreenState();
}

class _PersonalizedContentScreenState extends State<PersonalizedContentScreen> {
  final List<String> _interests = [
    'Machine Learning',
    'Natural Language Processing',
    'Computer Vision',
    'Robotics',
    'Deep Learning',
    'Reinforcement Learning',
    'AI Ethics',
    'AI in Healthcare',
    'Generative AI',
    'Expert Systems',
  ];

  final Set<String> _selectedInterests = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personalize Your Feed'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose your interests',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16.0),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: _interests.map((interest) {
                final isSelected = _selectedInterests.contains(interest);
                return ChoiceChip(
                  label: Text(interest),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedInterests.add(interest);
                      } else {
                        _selectedInterests.remove(interest);
                      }
                    });
                  },
                  selectedColor: Theme.of(context).colorScheme.primary,
                  labelStyle: TextStyle(
                    color: isSelected
                        ? Theme.of(context).colorScheme.onPrimary
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  shape: StadiumBorder(
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32.0),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // In a real app, you'd save this to a user profile
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Preferences saved!'),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                    ),
                  );
                },
                icon: const Icon(Icons.save),
                label: const Text('Save Preferences'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
