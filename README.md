# Atelier 4 — Déploiement continu et rollback automatisé

Projet Angular autonome avec workflow GitHub Pages, health check HTTP et job de rollback qui redéploie le commit associé au tag Git `stable` en cas d'échec du déploiement/health check. Le squelette cible Angular 21.2 / Node.js 22.12+.

## 1. Préparer le dépôt GitHub
1. Pousser le projet sur GitHub et commiter `package-lock.json` (voir installation ci-dessous).
2. Settings → Pages : choisir **GitHub Actions** comme source.
3. Settings → Secrets and variables → Actions → Variables : créer `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY` et éventuellement `API_URL`.
4. Les variables Supabase côté navigateur sont publiques une fois intégrées au bundle. La clé `anon` n'est pas une clé serveur secrète : activer RLS et des policies restrictives dans Supabase. Ne jamais placer `service_role` ou un mot de passe dans Angular.

## 2. Première installation locale
```bash
npm install
# Commiter le package-lock.json généré
npm run lint
npm test
npm run build
```

Le sujet demande une base Supabase et une table `note`. Le script SQL est dans `supabase/schema.sql`. Exécuter ce SQL dans le SQL Editor de Supabase. Le projet fournit la configuration nécessaire pour injecter les variables publiques au build ; il ne crée pas automatiquement le projet Supabase distant.

## 3. Déploiement
- Toute PR vers `main` exécute lint, tests et build mais ne déploie pas.
- Un push sur `main` exécute les mêmes contrôles, publie l'artifact et le déploie sur GitHub Pages.
- Le health check attend 15 secondes puis vérifie un statut HTTP 200.

L'URL sera de la forme `https://OWNER.github.io/REPOSITORY/`.

## 4. Préparer le rollback stable
Après avoir validé une version en production, positionner/déplacer le tag `stable` sur le commit correspondant :
```bash
git fetch origin
git switch main
git pull origin main
git tag -f stable
git push origin refs/tags/stable --force
```
Le job `rollback` utilise ce tag comme dernière version connue stable. Le push forcé sert ici à déplacer intentionnellement le pointeur du tag ; appliquer cette pratique uniquement au tag de déploiement dédié `stable`, jamais à des tags de release immuables comme `v1.0.0`.

## 5. Simulation d'échec demandée
Créer une branche `bug-deploy`, introduire volontairement une commande de build invalide, pousser et vérifier que le pipeline bloque l'artifact/deploy. Corriger ensuite. Pour tester le mécanisme de rollback réel, provoquer un échec du job `deploy`/health-check après avoir préparé le tag `stable`.

## Note de correction technique
Le sujet mentionne un chemin `dist/demo/browser`, `--prod`, Node 20 et actions v3. Cette copie utilise le nom de projet réel `atelier-angular`, le dossier `dist/atelier-angular`, la syntaxe `--configuration production`, Node 22 et les actions v4/v3 correspondantes. Le chemin de l'artifact correspond ainsi au `angular.json` de ce projet.
