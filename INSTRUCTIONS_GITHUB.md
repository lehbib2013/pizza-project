# 📦 Instructions pour envoyer votre projet sur GitHub

## ✅ Vérification de la structure

Votre projet est correctement structuré :
- ✅ Un seul dépôt Git à la racine (`C:\pizza\.git`)
- ✅ Pas de dépôts Git dans `frontend/` ou `api/`
- ✅ Un seul `.gitignore` à la racine
- ✅ Tous les fichiers sont prêts à être commités

---

## 🚀 ÉTAPE 1 : Configurer Git (une seule fois)

Ouvrez PowerShell dans `C:\pizza` et exécutez :

```powershell
# Ajouter Git au PATH
$env:Path += ";C:\Program Files\Git\bin"

# Configurer votre identité (remplacez par vos informations)
git config --global user.name "Votre Nom"
git config --global user.email "votre.email@example.com"
```

---

## 🚀 ÉTAPE 2 : Créer le commit initial

```powershell
cd C:\pizza
$env:Path += ";C:\Program Files\Git\bin"

# Vérifier que tout est prêt
git status

# Créer le commit
git commit -m "Initial commit: Pizza project with frontend and API"
```

---

## 🚀 ÉTAPE 3 : Créer un dépôt sur GitHub

1. **Allez sur https://github.com** et connectez-vous
2. Cliquez sur le bouton **"+"** en haut à droite
3. Sélectionnez **"New repository"**
4. **Nom du dépôt** : `pizza-project` (ou un autre nom de votre choix)
5. **Description** (optionnel) : "Pizza ordering app with React frontend and Fastify API"
6. **Visibilité** : Choisissez Public ou Private
7. ⚠️ **IMPORTANT** : **NE COCHEZ PAS** "Add a README file", "Add .gitignore", ou "Choose a license"
8. Cliquez sur **"Create repository"**

---

## 🚀 ÉTAPE 4 : Connecter et envoyer votre code

Après avoir créé le dépôt, GitHub affichera une page avec des instructions. 

**Copiez l'URL de votre dépôt** (elle ressemble à : `https://github.com/VOTRE_USERNAME/pizza-project.git`)

Puis exécutez ces commandes dans PowerShell :

```powershell
cd C:\pizza
$env:Path += ";C:\Program Files\Git\bin"

# Ajouter le dépôt GitHub (remplacez par VOTRE URL)
git remote add origin https://github.com/VOTRE_USERNAME/pizza-project.git

# Renommer la branche en "main" (standard GitHub)
git branch -M main

# Envoyer votre code
git push -u origin main
```

**Si GitHub vous demande vos identifiants :**
- **Username** : Votre nom d'utilisateur GitHub
- **Password** : Utilisez un **Personal Access Token** (pas votre mot de passe)
  - Pour créer un token : GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic) → Generate new token

---

## 📱 Récupérer sur votre portable à la maison

Sur votre portable, ouvrez PowerShell et exécutez :

```powershell
# Cloner le dépôt
git clone https://github.com/VOTRE_USERNAME/pizza-project.git

# Aller dans le dossier
cd pizza-project

# Installer les dépendances du frontend
cd frontend
npm install
cd ..

# Installer les dépendances de l'API
cd api
npm install
cd ..
```

---

## 🔄 Commandes utiles pour les futures mises à jour

### Envoyer des modifications :
```powershell
cd C:\pizza
$env:Path += ";C:\Program Files\Git\bin"
git add .
git commit -m "Description de vos changements"
git push
```

### Récupérer les dernières modifications :
```powershell
cd C:\pizza
$env:Path += ";C:\Program Files\Git\bin"
git pull
```

---

## ❓ Problèmes courants

### Erreur : "fatal: not a git repository"
→ Vous n'êtes pas dans le bon dossier. Exécutez `cd C:\pizza`

### Erreur : "git: command not found"
→ Ajoutez Git au PATH : `$env:Path += ";C:\Program Files\Git\bin"`

### Erreur : "remote origin already exists"
→ Supprimez-le d'abord : `git remote remove origin`, puis réessayez

### Erreur d'authentification GitHub
→ Utilisez un Personal Access Token au lieu de votre mot de passe

---

## ✅ Checklist finale

- [ ] Git configuré avec votre nom et email
- [ ] Commit initial créé
- [ ] Dépôt GitHub créé
- [ ] Code envoyé avec `git push`
- [ ] Testé le clone sur un autre ordinateur

**Votre projet est maintenant sauvegardé sur GitHub ! 🎉**

