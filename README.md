# Weather App

Application météo Flutter utilisant l'API OpenWeatherMap.

## Structure du projet

```
lib/
├── main.dart                    # Point d'entrée : initialisation dotenv + runApp
│
├── weather_service.dart         # Couche données
│                                # - WeatherData : modèle de données
│                                # - WeatherService : appel API OpenWeatherMap
│                                # - Exceptions typées (CityNotFoundException, etc.)
│
├── pages/
│   └── weather_page.dart        # Page principale
│                                # - Gestion de l'état (loading, erreur, résultat)
│                                # - Appel WeatherService + dispatch des erreurs
│
├── widgets/
│   ├── weather_card.dart        # Card affichant les infos météo
│   │                            # (icône, température, description, vent, humidité, ressenti)
│   ├── search_bar.dart          # Champ de recherche + bouton "Rechercher"
│   └── city_chips.dart          # Chips des villes populaires (Paris, New York, Rome)
│
└── utils/
    └── weather_colors.dart      # Dégradés de couleurs selon la condition météo
                                 # (jour/nuit, ensoleillé, pluie, orage, neige, etc.)
```

## Variables d'environnement

Créer un fichier `.env` à la racine du projet (jamais commité) :

```
OPENWEATHER_API_KEY=ta_clé_ici
```

Obtenir une clé gratuite sur [openweathermap.org](https://openweathermap.org/api).

## Lancer le projet

```bash
flutter pub get
flutter run
```

## Erreurs gérées

| Situation | Message affiché |
|---|---|
| Ville introuvable | Ville introuvable. Vérifiez l'orthographe. |
| Pas de réseau | Pas de connexion internet. |
| Délai dépassé | Délai d'attente dépassé. Réessayez. |
| Clé API invalide | Clé API invalide. Contactez le développeur. |
| Trop de requêtes | Trop de requêtes. Patientez un moment. |
| Erreur serveur | Erreur serveur (code). Réessayez. |
| Réponse invalide | Données météo invalides. Réessayez. |
