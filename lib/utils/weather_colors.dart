import 'package:flutter/material.dart';

List<Color> gradientForIcon(String icon) {
  final isNight = icon.endsWith('n');
  final id      = icon.replaceAll(RegExp(r'[nd]$'), '');

  if (isNight) {
    if (id == '01') return [const Color(0xFF0D1B3E), const Color(0xFF1A3A6E)];
    if (id == '02') return [const Color(0xFF152742), const Color(0xFF2A4A7A)];
    if (id == '03' || id == '04') return [const Color(0xFF1E2A3A), const Color(0xFF3A4A5A)];
    if (id == '09' || id == '10') return [const Color(0xFF0F2030), const Color(0xFF1E3D55)];
    if (id == '11') return [const Color(0xFF0A0A20), const Color(0xFF2A2A4A)];
    if (id == '13') return [const Color(0xFF2A3A4A), const Color(0xFF6A8A9A)];
    if (id == '50') return [const Color(0xFF1A2530), const Color(0xFF3A4A55)];
    return [const Color(0xFF152742), const Color(0xFF2A4A7A)];
  }

  if (id == '01') return [const Color(0xFF2980B9), const Color(0xFF6DD5FA)];
  if (id == '02') return [const Color(0xFF4A90D9), const Color(0xFF9BBFD4)];
  if (id == '03' || id == '04') return [const Color(0xFF6A8A9A), const Color(0xFFB0C4D8)];
  if (id == '09' || id == '10') return [const Color(0xFF3A5F8A), const Color(0xFF6A9EC0)];
  if (id == '11') return [const Color(0xFF2A2A4C), const Color(0xFF5A5A8A)];
  if (id == '13') return [const Color(0xFFABC4D8), const Color(0xFFDDEEF8)];
  if (id == '50') return [const Color(0xFF7A8E9A), const Color(0xFFBBCDD8)];
  return [const Color(0xFF4A90D9), const Color(0xFF87CEEB)];
}
