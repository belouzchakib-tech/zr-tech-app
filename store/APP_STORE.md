# App Store (Apple) – dossier de soumission

Console : https://appstoreconnect.apple.com

## Prérequis (à faire par le propriétaire)

1. **Compte Apple Developer** : 99 $/an, https://developer.apple.com/programs/enroll/
2. **Un Mac avec Xcode**, OU un service de build macOS dans le cloud (Codemagic gratuit pour 500 min/mois, ou le runner macOS de GitHub Actions). Windows ne peut pas produire d'IPA.
3. `GoogleService-Info.plist` (console Firebase, projet `zr-tech`, app iOS `com.zrtech.zrTechApp`) copié dans `zr_tech_app/ios/Runner/`.

## Identité de l'app

| Champ | Valeur |
|---|---|
| Nom | ZR Technologie |
| Bundle ID | `com.zrtech.zrTechApp` |
| SKU | zr-tech-app-001 |
| Version | 1.0.0 (build 1) |
| Langue principale | Arabe |
| Catégorie principale | Shopping |
| Prix | Gratuit |
| iOS minimum | 13.0 |
| Politique de confidentialité | https://belouzchakib-tech.github.io/zr-tech-app/privacy.html |
| URL d'assistance | https://github.com/belouzchakib-tech/zr-tech-app (à remplacer par un site ou une page contact si possible) |
| Chiffrement (export) | Déclaré dans Info.plist : `ITSAppUsesNonExemptEncryption = NO` |

## Textes de la fiche (arabe)

**Sous-titre (30 car.)** : تسوق التكنولوجيا بالجملة والتجزئة

**Mots-clés (100 car.)** : تكنولوجيا,إلكترونيات,جملة,تجزئة,تسوق,هواتف,إكسسوارات,الجزائر,توصيل,ولايات

**Texte promotionnel** : توصيل إلى جميع الولايات الـ 58 – تسوّق بالتجزئة بدون حساب.

**Description** : reprendre la description complète arabe de `GOOGLE_PLAY.md`.

## Captures d'écran requises

- iPhone 6,9" (1320×2868) ou 6,5" (1242×2688) : 3 à 10 captures. Obligatoire.
- iPad 13" (2064×2752) : obligatoire **seulement** si l'app est proposée sur iPad. Pour éviter ça, dans Xcode → Runner → General → Supported Destinations : garder iPhone uniquement.

## Confidentialité de l'app (étiquettes « nutrition »)

Données collectées, **liées à l'identité**, **non utilisées pour le suivi** :
- Coordonnées : nom, adresse e-mail, numéro de téléphone, adresse postale → Fonctionnalités de l'app
- Achats : historique d'achats → Fonctionnalités de l'app
- Identifiants : identifiant utilisateur (UID Firebase) → Fonctionnalités de l'app
- Contenu utilisateur : autre contenu utilisateur (commentaires, notes) → Fonctionnalités de l'app
- Données d'utilisation : interactions avec le produit (favoris, J'aime) → Fonctionnalités de l'app

Suivi (App Tracking Transparency) : **Non**.

## Informations pour la vérification (App Review)

- **Compte de démonstration obligatoire** : un compte grossiste déjà **approuvé** (email + mot de passe), sinon Apple ne peut pas tester la partie gros et rejette l'app (directive 2.1).
- Notes (en anglais) :
  > The app has two modes. "Retail" (بالتجزئة) is open without login. "Wholesale" (بالجملة) requires an account approved by the store admin; please use the demo account provided. Account deletion: Profile → "حذف الحساب نهائياً".
- Points déjà conformes : suppression de compte dans l'app (5.1.1(v)), politique de confidentialité dans l'app et en ligne, aucun achat intégré (les produits physiques n'ont pas besoin d'In-App Purchase).

## Build et envoi

Sur un Mac :
```bash
cd zr_tech_app
flutter build ipa --release
# puis ouvrir build/ios/archive/Runner.xcarchive dans Xcode → Distribute App → App Store Connect
```

Dans le cloud : le workflow `.github/workflows/build.yml` vérifie que le projet iOS compile (sans signature). Pour un IPA signé, connecter le dépôt GitHub à Codemagic et ajouter la clé API App Store Connect.

## Ordre des étapes

1. App Store Connect → Apps → « + » → Nouvelle app (plateforme iOS, nom, langue, bundle ID, SKU).
2. Renseigner : confidentialité, prix et disponibilité, classification par âge (aucun contenu sensible → 4+).
3. Remplir la version 1.0 : captures, textes, compte de démonstration, notes.
4. Envoyer le build (Xcode ou Codemagic), puis le sélectionner dans la version.
5. ⛔ Arrêt avant « Ajouter pour vérification / Soumettre ».
