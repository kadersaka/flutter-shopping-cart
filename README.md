# 🛒 Application Panier d'Achat Flutter

Une application de boutique en ligne moderne et élégante construite avec Flutter, présentant une interface utilisateur intuitive pour la gestion des produits et du panier d'achat.

## ✨ Fonctionnalités

### 🏠 Page Principale (HomePage)
- **Layout Masonry** : Grille avec hauteurs variables pour une meilleure utilisation de l'espace
- **Grille de produits** : Affichage en 2 colonnes avec hauteurs adaptatives
- **Cartes de produits** : Chaque produit affiche :
  - Image carrée haute qualité depuis Unsplash
  - Nom du produit (hauteur adaptative)
  - Prix en euros
  - Bouton "Ajouter au panier"
- **Gestion dynamique** : Les boutons se transforment en contrôles de quantité une fois le produit ajouté
- **Badge du panier** : Indicateur visuel du nombre d'articles dans l'AppBar
- **Toggle Dark Mode** : Bouton soleil/lune pour basculer entre thème clair et sombre

### 🛍️ Page Panier (CartPage)
- **Liste des articles** : Affichage détaillé de tous les produits ajoutés
- **Contrôles de quantité** : Boutons +/- pour ajuster les quantités
- **Calcul automatique** : Prix total mis à jour en temps réel
- **Actions avancées** :
  - Suppression d'articles individuels
  - Bouton pour vider complètement le panier
  - Bouton de commande (prêt pour extension future)
- **État vide** : Interface spéciale quand le panier est vide

### 🔧 Architecture Technique
- **Gestion d'état** : Provider pour la synchronisation entre les pages
- **Modèles de données** : Classes Product et CartItem bien structurées
- **Navigation** : Système de routes simple et efficace
- **UI/UX** : Material Design 3 avec thème personnalisé
- **Thèmes** : Support complet du mode clair et sombre

## 🚀 Installation et Exécution

### Prérequis
- Flutter SDK 3.6.0 ou supérieur
- Dart SDK
- Un émulateur ou appareil connecté

### Étapes d'installation

1. **Cloner le projet**
   ```bash
   git clone <repository-url>
   cd shopping_cart
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Lancer l'application**
   ```bash
   flutter run
   ```

### Dépendances principales
- `provider: ^6.1.1` - Gestion d'état
- `http: ^1.1.0` - Chargement d'images réseau
- `flutter_staggered_grid_view: ^0.7.0` - Layout Masonry avec hauteurs variables
- `shared_preferences: ^2.2.2` - Sauvegarde des préférences utilisateur
- `flutter` - Framework principal

## 📱 Structure du Code

```
lib/
├── main.dart                 # Point d'entrée et configuration
├── models/                   # Modèles de données
│   ├── product.dart         # Classe Product
│   └── cart_item.dart       # Classe CartItem
├── providers/               # Gestion d'état
│   └── cart_provider.dart   # Provider du panier
├── services/                # Services métier
│   └── product_service.dart # Service des produits
├── pages/                   # Pages de l'application
│   ├── home_page.dart       # Page principale
│   └── cart_page.dart       # Page du panier
└── widgets/                 # Composants réutilisables
    ├── product_card.dart    # Carte de produit
    └── cart_item_tile.dart  # Élément du panier
```

## 🎨 Design et UX

### Thème Material Design
- **Couleurs** : Palette bleue moderne et professionnelle
- **Typographie** : Hiérarchie claire des textes
- **Ombres** : Élévation subtile pour la profondeur
- **Bordures arrondies** : Design moderne et accueillant

### Responsive Design
- **Grille adaptative** : 2 colonnes sur mobile, extensible
- **Espacement cohérent** : Marges et paddings harmonieux
- **Touch-friendly** : Boutons et interactions optimisés pour mobile

### Feedback Utilisateur
- **SnackBars** : Confirmations d'actions
- **Indicateurs de chargement** : Pour les images réseau
- **États visuels** : Boutons qui changent selon le contexte

## 📊 Données de Test

L'application inclut 8 produits factices avec des images haute qualité :

1. **iPhone 15 Pro** - 1199.99 €
2. **MacBook Air M2** - 1299.99 €
3. **AirPods Pro** - 249.99 €
4. **iPad Air** - 599.99 €
5. **Apple Watch Series 9** - 399.99 €
6. **HomePod mini** - 99.99 €
7. **Magic Keyboard** - 99.99 €
8. **Studio Display** - 1599.99 €

## 🔮 Extensions Futures

L'architecture est conçue pour faciliter l'ajout de nouvelles fonctionnalités :

- **Authentification utilisateur**
- **Historique des commandes**
- **Système de favoris**
- **Recherche et filtres**
- **Paiement en ligne**
- **Notifications push**
- **Mode sombre**

## 🧪 Tests

### Analyse du code
```bash
flutter analyze
```

### Tests unitaires
```bash
flutter test
```

### Build de production
```bash
flutter build apk --release
```

## 📝 Commentaires du Code

Le code est entièrement documenté avec :
- **Commentaires de classe** : Expliquant le rôle de chaque classe
- **Commentaires de méthode** : Détail des fonctionnalités
- **Commentaires de section** : Organisation logique du code
- **Documentation des paramètres** : Clarification des entrées/sorties

## 🤝 Contribution

Pour contribuer au projet :

1. Fork le repository
2. Créer une branche feature (`git checkout -b feature/nouvelle-fonctionnalite`)
3. Commit les changements (`git commit -am 'Ajout de nouvelle fonctionnalité'`)
4. Push vers la branche (`git push origin feature/nouvelle-fonctionnalite`)
5. Créer une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 👨‍💻 Auteur

Développé avec ❤️ en utilisant Flutter

---

**Note** : Cette application est un exemple éducatif et de démonstration. Les produits et prix sont fictifs.
