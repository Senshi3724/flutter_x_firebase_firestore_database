# 🏥 Patient Manager - Flutter & Firebase (Clean Architecture)

Ce projet est une application de gestion de patients démontrant l'implémentation de la **Clean Architecture** avec Flutter, utilisant **Firebase Firestore** comme base de données en temps réel et **GetX** pour la gestion d'état.

---

## 🚀 Comment connecter Flutter à Firebase

Pour reproduire ce projet ou connecter votre propre application :

1.  **Créer un projet Firebase** : Allez sur la [Console Firebase](https://console.firebase.google.com/).
2.  **Installer Firebase CLI** : `npm install -g firebase-tools`.
3.  **Configurer FlutterFire** :
    ```bash
    dart pub global activate flutterfire_cli
    flutterfire configure
    ```
    *Cette commande générera automatiquement le fichier `lib/firebase_options.dart`.*
4.  **Initialisation dans `main.dart`** :
    ```dart
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    ```

---

## 🏗️ Clean Architecture

Le projet est divisé en 3 couches principales pour assurer la maintenabilité et la testabilité :

### 1. Domain (La Logique Métier)
C'est le cœur de l'application, indépendant de toute bibliothèque externe.
- **Entities** : Objets simples (`Patient`, `Observation`).
- **Repositories (Interfaces)** : Contrats définissant ce que l'application peut faire.
- **Use Cases** : Actions spécifiques de l'utilisateur (`AddPatient`, `GetPatients`).

### 2. Data (L'Infrastructure)
Réalise la communication avec le monde extérieur (Firebase).
- **Models** : Extensions des entités avec conversion JSON/Firestore.
- **DataSources** : Appels directs à l'instance `FirebaseFirestore`.
- **Repository Implementations** : Implémente les interfaces du Domain en utilisant les DataSources.

### 3. Presentation (L'Interface Utilisateur)
Tout ce que l'utilisateur voit et touche.
- **Pages** : Écrans UI (Tableau de bord, Détails).
- **Controllers (GetX)** : Gère l'état de la vue et appelle les Use Cases.

---

## ⚙️ Logique du Projet & Code

### Flux de données (Data Flow)
`UI (Page)` ➡️ `Controller` ➡️ `Use Case` ➡️ `Repository` ➡️ `DataSource (Firebase)`

### Exemple : Ajout d'un patient
1.  **L'UI** appelle `controller.addNewPatient(patient)`.
2.  **Le Controller** utilise le Use Case `AddPatient`.
3.  **Le Use Case** demande au `PatientRepository` d'ajouter les données.
4.  **L'implémentation du Repository** convertit l'entité en modèle et l'envoie au `RemoteDataSource`.
5.  **Firestore** enregistre le document.

---

## 🛠️ Dépendances principales

- `firebase_core` & `cloud_firestore` : Backend et Base de données.
- `get` : Gestion d'état (State Management) et Injection de dépendances.
- `intl` : Formatage des dates.

---

## 📝 Installation

1. Clonez le dépôt :
   ```bash
   git clone https://github.com/Senshi3724/flutter_x_firebase_firestore_database.git
   ```
2. Installez les packages :
   ```bash
   flutter pub get
   ```
3. Lancez l'application :
   ```bash
   flutter run
   ```

---
*Ce projet a été conçu pour servir de base d'apprentissage sur l'architecture logicielle avec Flutter.*
