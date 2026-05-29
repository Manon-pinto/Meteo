import 'package:flutter/material.dart';
import '../weather_service.dart';
import '../widgets/weather_card.dart';
import '../widgets/search_bar.dart';
import '../widgets/city_chips.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController _controller = TextEditingController();

  bool         _loading      = false;
  WeatherData? _weather;
  String       _errorMessage = '';

  Future<void> _getWeather() async {
    final city = _controller.text.trim();
    if (city.isEmpty) {
      setState(() => _errorMessage = 'Veuillez saisir le nom d\'une ville.');
      return;
    }

    setState(() {
      _loading      = true;
      _weather      = null;
      _errorMessage = '';
    });

    try {
      final data = await WeatherService.fetchWeather(city);
      setState(() {
        _loading = false;
        _weather = data;
      });
    } on NoInternetException {
      setState(() { _loading = false; _errorMessage = 'Pas de connexion internet.'; });
    } on RequestTimeoutException {
      setState(() { _loading = false; _errorMessage = 'Délai d\'attente dépassé. Réessayez.'; });
    } on CityNotFoundException {
      setState(() { _loading = false; _errorMessage = 'Ville introuvable. Vérifiez l\'orthographe.'; });
    } on InvalidApiKeyException {
      setState(() { _loading = false; _errorMessage = 'Clé API invalide. Contactez le développeur.'; });
    } on RateLimitException {
      setState(() { _loading = false; _errorMessage = 'Trop de requêtes. Patientez un moment.'; });
    } on ServerException catch (e) {
      setState(() { _loading = false; _errorMessage = 'Erreur serveur (${e.statusCode}). Réessayez.'; });
    } on WeatherParseException {
      setState(() { _loading = false; _errorMessage = 'Données météo invalides. Réessayez.'; });
    } catch (_) {
      setState(() { _loading = false; _errorMessage = 'Erreur inattendue. Réessayez.'; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Météo',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1565C0), Color(0xFF87CEEB), Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CityChips(
                    onCitySelected: (city) {
                      _controller.text = city;
                      _getWeather();
                    },
                  ),
                  const SizedBox(height: 20),
                  WeatherSearchBar(
                    controller: _controller,
                    loading: _loading,
                    onSearch: _getWeather,
                  ),
                  const SizedBox(height: 32),
                  if (_loading)
                    const Center(child: CircularProgressIndicator(color: Colors.white)),
                  if (_errorMessage.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white30),
                      ),
                      child: Text(
                        _errorMessage,
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                  if (_weather != null) WeatherCard(weather: _weather!),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
