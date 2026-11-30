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
• حذف الحساب وبيانات الملف الشخصي في أي وقت من داخل التطبيق، مع الاحتفاظ بسجل الطلبات لأغراض المحاسبة وحذفه عند الطلب.

## Fiche du Store (français, traduction à ajouter)

**Description courte** : Achetez high-tech en gros et au détail, livraison dans les 58 wilayas.

**Description complète** :
ZR Technologie est votre application pour acheter des produits high-tech et électroniques.
• Achat au détail : ouvert à tous, sans compte, livraison rapide dans les 58 wilayas.
• Achat en gros : réservé aux commerçants inscrits et validés, prix de gros.
• Panier et commande simples, frais de livraison calculés selon la wilaya.
• Suivi des commandes et relevé de compte pour les commerçants.
• Favoris, actualités et promotions.
• Suppression du compte et des données de profil à tout moment depuis l'application ; l'historique des commandes est conservé pour la comptabilité et supprimé sur demande.

## Éléments graphiques requis

| Élément | Format | Statut |
|---|---|---|
| Icône | 512×512 PNG | `store/assets/icon-512.png` |
| Image de présentation | 1024×500 PNG/JPG | `store/assets/feature-graphic.png` |
| Captures téléphone | 2 à 8, 1080×1920 conseillé | À faire depuis un téléphone ou un émulateur (accueil, catégories, produit, panier, profil) |

## Questionnaire « Contenu de l'app »

- **Accès à l'app** : une partie est réservée (gros). Fournir un compte de test grossiste **déjà approuvé** (email + mot de passe) dans « Instructions d'accès ».
- **Annonces** : Non.
- **Classification du contenu** : catégorie « Tous les autres types d'applications », contenu en ligne **Oui** → PEGI 3 / Tout public.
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
| Infos financières : historique des achats | Collecté, fonctionnement de l'app |
| Activité dans l'app : autre contenu généré par l'utilisateur (commentaires, notes) | Collecté, facultatif, fonctionnement de l'app |
| Activité dans l'app : autres actions (favoris, J'aime) | Collecté, facultatif, fonctionnement de l'app |
| Localisation, photos, contacts, finances | Non collecté |

URL de suppression de compte (exigée par Google) : https://belouzchakib-tech.github.io/zr-tech-app/privacy.html

## Statut au 30 novembre 2026 (compte développeur BOUALOUL ABDELOUAHAB)

Fait : app créée ; fiche Store (textes AR, icône, bannière, 3 captures) ; catégorie Shopping ;
email de contact `betzerrouki61@gmail.com` ; politique de confidentialité ; annonces (non) ;
identifiant publicitaire (non) ; applis gouvernementales / finance / santé (non) ;
classification IARC (tout public) ; sécurité des données (brouillon, 8 types de données).

Reste (à faire par le propriétaire) :
1. **Informations de connexion** : compte grossiste de test approuvé (email + mot de passe).
2. Puis **Cible et contenu** (18 ans et plus) et enregistrer la **Sécurité des données**.
3. **Tests → Test fermé** : téléverser `release/zr-technologie-1.0.0.aab`, ajouter 12 testeurs, 14 jours.
4. Demander l'accès à la production.

Commentaires publics sur les actualités : chaque commentaire a un bouton **signaler** (drapeau,
avec motif) qui le masque pour l'utilisateur ; l'admin voit les signalements dans le panneau
« actualités » et peut **supprimer** n'importe quel commentaire.

Questionnaire IARC refait le 30/11 à 01:17 (résultat : tout public, PEGI 3) : interaction **Oui**,
signalement **Oui**, modération **Oui**, blocage **Non**, contenu en ligne **Oui** (catalogue de
produits chargé depuis Firebase), tout le reste **Non**.

## Ordre des étapes dans la Console

1. Créer l'application (nom, langue, app, gratuite, accepter les déclarations).
2. Remplir « Contenu de l'app » (sections ci-dessus).
3. Fiche principale du Store : textes + éléments graphiques.
4. **Test fermé obligatoire** (compte développeur personnel créé après nov. 2023) : 12 testeurs minimum pendant 14 jours avant d'accéder à la production.
5. Tests → Test fermé → Créer une version → téléverser `app-release.aab`.
6. ⛔ Arrêt avant « Envoyer pour examen ».
