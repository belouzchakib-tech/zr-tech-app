# Google Play – dossier de soumission

Console : https://play.google.com/console

## Identité de l'app

| Champ | Valeur |
|---|---|
| Nom de l'app | ZR Technologie |
| Package (applicationId) | `com.zrtech.zr_tech_app` |
| Version | 1.0.0 (versionCode 1) |
| Catégorie | Shopping |
| Langue par défaut | Arabe (ar) |
| App ou jeu | App |
| Gratuite / payante | Gratuite |
| Contient des annonces | Non |
| Politique de confidentialité | https://belouzchakib-tech.github.io/zr-tech-app/privacy.html |
| Fichier à téléverser | `zr_tech_app/build/app/outputs/bundle/release/app-release.aab` |
| Signature | Play App Signing (Google gère la clé finale). Clé d'upload : `C:\Users\messi\Downloads\apk\signing\upload-keystore.jks` |

## Fiche du Store (arabe)

**Nom (30 car. max)** : ZR Technologie

**Description courte (80 car. max)** :
تسوّق منتجات التكنولوجيا بالجملة والتجزئة مع توصيل لجميع الولايات.

**Description complète** :
ZR Technologie هو تطبيقك للتسوق في عالم التكنولوجيا والإلكترونيات.

• التسوق بالتجزئة: متاح للجميع بدون الحاجة لإنشاء حساب، مع توصيل سريع إلى جميع الولايات الـ 58.
• التسوق بالجملة: مخصص لأصحاب المحلات والتجار المسجلين للاستفادة من أسعار الجملة.
• سلة مشتريات وطلب سهل مع حساب تكلفة التوصيل حسب الولاية.
• متابعة الطلبات وكشف الحساب للتجار.
• قائمة المفضلة وآخر المستجدات والعروض.
• حذف الحساب وجميع البيانات في أي وقت من داخل التطبيق.

## Fiche du Store (français, traduction à ajouter)

**Description courte** : Achetez high-tech en gros et au détail, livraison dans les 58 wilayas.

**Description complète** :
ZR Technologie est votre application pour acheter des produits high-tech et électroniques.
• Achat au détail : ouvert à tous, sans compte, livraison rapide dans les 58 wilayas.
• Achat en gros : réservé aux commerçants inscrits et validés, prix de gros.
• Panier et commande simples, frais de livraison calculés selon la wilaya.
• Suivi des commandes et relevé de compte pour les commerçants.
• Favoris, actualités et promotions.
• Suppression du compte et des données à tout moment depuis l'application.

## Éléments graphiques requis

| Élément | Format | Statut |
|---|---|---|
| Icône | 512×512 PNG | `store/assets/icon-512.png` |
| Image de présentation | 1024×500 PNG/JPG | `store/assets/feature-graphic.png` |
| Captures téléphone | 2 à 8, 1080×1920 conseillé | À faire depuis un téléphone ou un émulateur (accueil, catégories, produit, panier, profil) |

## Questionnaire « Contenu de l'app »

- **Accès à l'app** : une partie est réservée (gros). Fournir un compte de test grossiste **déjà approuvé** (email + mot de passe) dans « Instructions d'accès ».
- **Annonces** : Non.
- **Classification du contenu** : catégorie « Commerce / Shopping » → pas de violence, pas de contenu sensible → PEGI 3 / Tout public attendu.
- **Public cible** : 18 ans et plus (achats, comptes commerçants).
- **App d'actualités** : Non.
- **Applis gouvernementales / financières / santé** : Non.

### Sécurité des données (Data safety)

| Question | Réponse |
|---|---|
| Collecte ou partage de données ? | Oui, collecte. Aucun partage avec des tiers |
| Chiffrement en transit | Oui (HTTPS, Firebase) |
| L'utilisateur peut demander la suppression | Oui (dans l'app : Profil → Supprimer le compte) |
| Infos personnelles : nom | Collecté, obligatoire, fonctionnement de l'app + gestion du compte |
| Infos personnelles : adresse e-mail | Collecté, obligatoire, gestion du compte |
| Infos personnelles : numéro de téléphone | Collecté, obligatoire, fonctionnement de l'app (livraison) |
| Infos personnelles : adresse | Collecté, obligatoire, livraison |
| Activité dans l'app : historique d'achats | Collecté, fonctionnement de l'app |
| Localisation, photos, contacts, finances | Non collecté |

URL de suppression de compte (exigée par Google) : https://belouzchakib-tech.github.io/zr-tech-app/privacy.html

## Ordre des étapes dans la Console

1. Créer l'application (nom, langue, app, gratuite, accepter les déclarations).
2. Remplir « Contenu de l'app » (sections ci-dessus).
3. Fiche principale du Store : textes + éléments graphiques.
4. **Test fermé obligatoire** (compte développeur personnel créé après nov. 2023) : 12 testeurs minimum pendant 14 jours avant d'accéder à la production.
5. Tests → Test fermé → Créer une version → téléverser `app-release.aab`.
6. ⛔ Arrêt avant « Envoyer pour examen ».
