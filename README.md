================================================================================
                     BADWALLET - APPLICATION MOBILE FLUTTER
================================================================================

📱 DESCRIPTION
================================================================================
Application mobile Flutter pour la gestion de portefeuilles électroniques.

Consomme les endpoints BadWallet API sur http://localhost:8080.

Technologies : Flutter, Dart, Provider, HTTP/Dio


📂 STRUCTURE
================================================================================
lib/
├── core/               # Thème, constantes, services
├── models/             # Classes de données
├── providers/          # State management (Provider)
├── features/           # Pages de l'application
│   ├── auth/           # Splash + Login
│   ├── dashboard/      # Tableau de bord
│   ├── transfers/      # Transfert d'argent
│   ├── bills/          # Paiement de factures
│   └── history/        # Historique
└── widgets/            # Composants réutilisables


📋 FONCTIONNALITÉS
================================================================================
✅ Splash Screen avec logo
✅ Authentification par téléphone
✅ Solde en temps réel (masquable)
✅ Transfert d'argent
✅ Paiement de factures (ISM, WOYAFAL)
✅ Paiement multiple
✅ Historique des transactions
✅ Filtres par type


🚀 INSTALLATION
================================================================================

1. Prérequis
--------------------------------------------------------------------------------
- Flutter SDK installé
- Android Studio / VS Code
- Émulateur Android ou appareil physique

2. Cloner
--------------------------------------------------------------------------------
git clone https://github.com/Hadja24/badwallet_mobile.git
cd badwallet_mobile

3. Installer
--------------------------------------------------------------------------------
flutter pub get

4. Lancer
--------------------------------------------------------------------------------
flutter run

5. Générer APK
--------------------------------------------------------------------------------
flutter build apk --release


🔧 BACKEND REQUIS
================================================================================
L'application nécessite badwallet-api sur http://localhost:8080.

Sur émulateur Android : localhost = 10.0.2.2


🎨 DESIGN
================================================================================
- Interface inspirée de Wave / Orange Money
- Dégradé Bleu (#0057FF) → Vert (#00C48C)
- Glassmorphism
- Animations fluides
- Typographie Poppins


👤 AUTEUR
================================================================================
Hadja Oumou Koultoumi Bah

📅 DATE
================================================================================
Juin 2026

🏫 COURS
================================================================================
Flutter - L3 S2