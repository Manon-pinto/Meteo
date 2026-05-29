import 'package:flutter/material.dart';

const _accentColor = Color(0xFF1565C0);

const popularCities = ['Paris', 'New York', 'Rome'];

class CityChips extends StatelessWidget {
  final void Function(String city) onCitySelected;

  const CityChips({super.key, required this.onCitySelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Villes populaires',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: popularCities.map((city) {
            return ActionChip(
              label: Text(city),
              backgroundColor: Colors.white,
              labelStyle: const TextStyle(color: _accentColor, fontWeight: FontWeight.w600),
              side: BorderSide.none,
              onPressed: () => onCitySelected(city),
            );
          }).toList(),
        ),
      ],
    );
  }
}
