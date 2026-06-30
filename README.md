                BADWALLET - APPLICATION MOBILE FLUTTER
===============================================================================

                                DESCRIPTION
===============================================================================

Application mobile Flutter pour la gestion de portefeuilles electroniques (wallets) et les transactions financieres.

Cette application consomme les endpoints de la BadWallet API et du Payment Service exposes sur http://localhost:8080.

Technologies utilisees : Flutter, Dart, Provider, HTTP/Dio

FONCTIONNALITES IMPLEMENTEES
================================================================================

Authentification et Onboarding

Ecran de demarrage (Splash Screen) avec le logo BadWallet

Saisie du numero de telephone pour l'identification

Connexion automatique via l'API

Tableau de Bord (Dashboard)

Affichage du solde en grand format

Masquage du solde via une icone oeil

Boutons d'actions rapides : Transfert, Payer, Historique

Liste des 5 dernieres transactions

Transfert d'argent

Saisie du numero du destinataire (9 ou 10 chiffres)

Saisie du montant

Confirmation de l'operation

Paiement de factures

Liste des fournisseurs : ISM, WOYAFAL, SENELEC, RAPIDO

Selection multiple via checkboxes

Paiement en lot

Historique des transactions

Liste complete des transactions

Filtres par type : Tous, Depots, Retraits, Transferts, Paiements

Codes couleurs : rouge pour les sorties, vert pour les entrees

ARCHITECTURE DU PROJET
================================================================================

Structure des dossiers (Feature-First) :

lib/
├── core/
│ ├── constants/ # Couleurs, themes, constantes
│ ├── services/ # ApiService, StorageService
│ └── utils/ # Formatters, helpers
├── models/ # Classes de donnees (Wallet, Transaction, Bill)
├── providers/ # State management (WalletProvider)
├── features/ # Pages de l'application
│ ├── auth/ # SplashScreen, LoginScreen
│ ├── dashboard/ # DashboardScreen
│ ├── transfers/ # TransferScreen
│ ├── bills/ # BillsScreen, ProvidersScreen
│ └── history/ # HistoryScreen
├── widgets/ # Composants reutilisables
└── main.dart # Point d'entree

COMMUNICATION AVEC LE BACKEND
================================================================================

Configuration de l'API

Pour communiquer avec le backend Spring Boot, nous avons cree un service
dedie (ApiService) qui centralise tous les appels HTTP.

Le fichier lib/core/services/api_service.dart contient :

L'URL de base du backend

Toutes les methodes d'appel aux endpoints

La gestion des requetes HTTP avec Dio

Endpoints utilises

Les principaux endpoints consommes sont :

POST /api/wallets/seed : Initialisation des donnees de test

POST /api/wallets : Creation d'un wallet

GET /api/wallets : Liste paginee des wallets

GET /api/wallets/{phone} : Details d'un wallet

GET /api/wallets/{phone}/balance : Solde

POST /api/wallets/{id}/deposit : Depot

POST /api/wallets/withdraw : Retrait

POST /api/wallets/transfer : Transfert

POST /api/wallets/pay : Paiement de facture

GET /api/wallets/{phone}/transactions : Historique

GET /api/bills/unpaid/{phone} : Factures impayees

Recuperation des donnees

Les donnees sont recuperees via des requetes HTTP asynchrones :

Le WalletProvider gere l'etat global de l'application

Les methodes du provider appellent ApiService

Les reponses JSON sont converties en objets Dart (models)

Les donnees sont exposees aux widgets via Provider

Gestion d'etat

Nous avons utilise Provider comme solution de state management :

WalletProvider : gere le solde, les transactions, les factures

Les widgets ecoutent les changements via Consumer ou Provider.of

Les donnees se mettent a jour en temps reel

Gestion du CORS

Le backend Spring Boot a ete configure pour accepter les requetes depuis
l'application Flutter via CorsConfig.java :

Autorisation de toutes les origines

Autorisation de toutes les methodes HTTP

Autorisation de tous les headers

CONFIGURATION POUR DIFFERENTS ENVIRONNEMENTS
================================================================================

Selon l'environnement d'execution, l'URL de l'API change :

Emulateur Android : http://10.0.2.2:8080/api

Chrome (Navigateur) : http://localhost:8080/api

Appareil physique : http://[IP_DU_PC]:8080/api

Pour modifier l'URL, editer le fichier :
lib/core/services/api_service.dart

DIFFICULTES RENCONTREES ET SOLUTIONS
================================================================================

Probleme CORS

Problème : Flutter bloque par CORS sur localhost:8080

Solution : Configuration CORS dans Spring Boot (CorsConfig.java)
avec autorisation des origines et methodes

Probleme de connexion sur emulateur

Problème : localhost n'est pas accessible sur l'emulateur Android

Solution : Utiliser 10.0.2.2 au lieu de localhost

Probleme des numeros de telephone

Problème : Les wallets ont 10 chiffres mais le transfert demande 9

Solution : Modifier la validation pour accepter 9 ou 10 chiffres

Probleme d'endpoint /unpaid

Problème : L'endpoint n'existait pas dans payment-service

Solution : Ajout de l'endpoint dans BillController

Probleme H2 - month mot reserve

Problème : "month" est un mot reserve dans H2

Solution : Renommer la colonne en "billMonth" dans l'entite Bill

INSTALLATION ET LANCEMENT
================================================================================

Cloner le projet
git clone https://github.com/Hadja24/badwallet_mobile.git
cd badwallet_mobile

Installer les dependances
flutter pub get

Lancer l'application
flutter run

Generer l'APK
flutter build apk --release

BACKEND REQUIS
================================================================================

L'application necessite que les deux services backend soient en cours d'execution :

badwallet-api : Port 8080

payment-service : Port 8081

Démarrer le backend :

Terminal 1 - badwallet-api
cd badwallet-api
mvn spring-boot:run

Terminal 2 - payment-service
cd payment-service
mvn spring-boot:run

Initialiser les donnees :
POST http://localhost:8080/api/wallets/seed

TEST DE L'APPLICATION
================================================================================

Pour se connecter, utiliser le numero :
7700000001

Ce wallet a ete cree par le seeder avec un solde de 110000 FCFA.

APK INSTALLABLE
================================================================================

Le fichier APK se trouve dans :
build/app/outputs/flutter-apk/app-release.apk