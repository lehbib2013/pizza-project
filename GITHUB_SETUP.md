# Guide pour envoyer votre projet sur GitHub

## Étape 1 : Configurer Git (si pas déjà fait)

Exécutez ces commandes dans PowerShell (remplacez par vos informations) :

```powershell
git config --global user.name "Votre Nom"
git config --global user.email "votre.email@example.com"
```

## Étape 2 : Créer un dépôt sur GitHub

1. Allez sur https://github.com et connectez-vous
2. Cliquez sur le bouton **"+"** en haut à droite → **"New repository"**
3. Donnez un nom à votre dépôt (ex: "pizza-project")
4. **Ne cochez PAS** "Initialize with README" (le dépôt est déjà initialisé)
5. Cliquez sur **"Create repository"**

## Étape 3 : Connecter votre projet local à GitHub

Après avoir créé le dépôt, GitHub vous donnera une URL. Utilisez ces commandes :

```powershell
cd C:\pizza

# Ajouter le remote (remplacez VOTRE_USERNAME et VOTRE_REPO par vos valeurs)
git remote add origin https://github.com/VOTRE_USERNAME/VOTRE_REPO.git

# Pousser le code
git branch -M main
git push -u origin main
```

## Étape 4 : Récupérer sur votre portable à la maison

Sur votre portable, ouvrez PowerShell et exécutez :

```powershell
# Cloner le dépôt
git clone https://github.com/VOTRE_USERNAME/VOTRE_REPO.git

# Aller dans le dossier
cd VOTRE_REPO

# Installer les dépendances
cd frontend
npm install
cd ..

cd api
npm install
cd ..
```

## Commandes utiles pour les mises à jour

**Pour envoyer des modifications :**
```powershell
git add .
git commit -m "Description des changements"
git push
```

**Pour récupérer les dernières modifications :**
```powershell
git pull
```

