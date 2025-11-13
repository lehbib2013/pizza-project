# Script pour configurer Git et envoyer sur GitHub
# Exécutez ce script avec: .\setup-github.ps1

# Ajouter Git au PATH
$env:Path += ";C:\Program Files\Git\bin"

Write-Host "=== Configuration Git ===" -ForegroundColor Green

# Vérifier si Git est configuré
$gitName = git config --global user.name 2>$null
$gitEmail = git config --global user.email 2>$null

if (-not $gitName -or -not $gitEmail) {
    Write-Host "`nGit n'est pas encore configuré." -ForegroundColor Yellow
    Write-Host "Veuillez entrer vos informations :`n" -ForegroundColor Yellow
    
    $name = Read-Host "Votre nom"
    $email = Read-Host "Votre email"
    
    git config --global user.name $name
    git config --global user.email $email
    
    Write-Host "`nGit configuré avec succès !" -ForegroundColor Green
} else {
    Write-Host "Git est déjà configuré :" -ForegroundColor Green
    Write-Host "  Nom: $gitName" -ForegroundColor Cyan
    Write-Host "  Email: $gitEmail" -ForegroundColor Cyan
}

Write-Host "`n=== Préparation du commit ===" -ForegroundColor Green

# Ajouter tous les fichiers
git add .

# Faire le commit
Write-Host "Création du commit initial..." -ForegroundColor Yellow
git commit -m "Initial commit: Pizza project with frontend and API"

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nCommit créé avec succès !" -ForegroundColor Green
    Write-Host "`n=== Prochaines étapes ===" -ForegroundColor Green
    Write-Host "1. Allez sur https://github.com et créez un nouveau dépôt" -ForegroundColor Yellow
    Write-Host "2. Copiez l'URL du dépôt (ex: https://github.com/votre-username/pizza-project.git)" -ForegroundColor Yellow
    Write-Host "3. Exécutez ces commandes :" -ForegroundColor Yellow
    Write-Host "   git remote add origin VOTRE_URL_GITHUB" -ForegroundColor Cyan
    Write-Host "   git branch -M main" -ForegroundColor Cyan
    Write-Host "   git push -u origin main" -ForegroundColor Cyan
} else {
    Write-Host "`nErreur lors de la création du commit." -ForegroundColor Red
}

