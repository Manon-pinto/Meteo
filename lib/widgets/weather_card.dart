import 'package:flutter/material.dart';
import '../weather_service.dart';
import '../utils/weather_colors.dart';

class WeatherCard extends StatelessWidget {
  final WeatherData weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final gradient = gradientForIcon(weather.iconCode);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: gradient[0].withValues(alpha: 0.5),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      child: Column(
        children: [
          Image.network(
            'https://openweathermap.org/img/wn/${weather.iconCode}@2x.png',
            width: 100,
            height: 100,
          ),
          const SizedBox(height: 4),
          Text(
            weather.city,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            '${weather.temp.toStringAsFixed(1)}°C',
            style: const TextStyle(fontSize: 56, fontWeight: FontWeight.w200, color: Colors.white),
          ),
          const SizedBox(height: 2),
          Text(
            weather.description,
            style: TextStyle(fontSize: 16, color: Colors.white.withValues(alpha: 0.85)),
          ),
          const SizedBox(height: 20),
          Divider(color: Colors.white.withValues(alpha: 0.3)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _StatItem(icon: Icons.air,        label: 'Vent',     value: '${weather.wind} m/s'),
              _StatItem(icon: Icons.water_drop, label: 'Humidité', value: '${weather.humidity.toInt()}%'),
              _StatItem(icon: Icons.thermostat, label: 'Ressenti', value: '${weather.feelsLike.toStringAsFixed(1)}°C'),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String   label;
  final String   value;

  const _StatItem({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.white.withValues(alpha: 0.75))),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    );
  }
}
