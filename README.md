# ZR Technologie

Application e-commerce (détail et gros) développée avec **Flutter** et **Firebase** (Auth + Realtime Database).
Interface en arabe (RTL). Cibles : Android, iOS et Web.

## Structure

| Dossier | Contenu |
|---|---|
| `zr_tech_app/` | Application Flutter (code dans `lib/`) |
| `zr_tech_app/lib/screens/` | Écrans : connexion, inscription, catégories, produits, panier, suivi des commandes, profil, panneau admin |
| `database.rules.json` | Règles de sécurité Firebase Realtime Database |
| `store/` | Fiches et checklists pour Google Play et l'App Store |
| `login/`, `signup/`, `categories/`, `detail_gros/` | Maquettes HTML d'origine |

## Lancer en local

```bash
cd zr_tech_app
flutter pub get
flutter run            # appareil Android/iOS ou émulateur
flutter run -d chrome  # version web
```

La configuration Firebase (projet `zr-technologie`) se trouve dans `zr_tech_app/lib/firebase_options.dart`
et fonctionne sur Android, iOS et Web. Ces identifiants sont publics par conception : la sécurité repose
sur les règles `database.rules.json`, à republier dans la console après chaque modification.

**Premier administrateur** : créez un compte dans l'app, puis dans la console Firebase → Realtime Database
→ `users/<uid>`, mettez `role` à `admin` et `status` à `approved`.

## Builds de publication

```bash
# Android (Google Play) : nécessite android/key.properties + le keystore d'upload
flutter build appbundle --release

# iOS (App Store) : nécessite un Mac avec Xcode, ou la CI macOS (voir store/)
flutter build ipa --release
```

## Web

Déployé sur Vercel avec `vercel.json` et `build.sh`.
