# Variables GitHub Actions

Dans Settings → Secrets and variables → Actions → Variables, ajouter :

| Nom | Valeur | Nature |
|---|---|---|
| `VITE_SUPABASE_URL` | URL du projet Supabase | Publique dans le bundle navigateur |
| `VITE_SUPABASE_ANON_KEY` | Clé anon/publishable Supabase | Publique dans le bundle ; protéger les données avec RLS |
| `API_URL` | URL publique de l'API, si utilisée | Publique |

Les véritables secrets serveur doivent rester dans GitHub **Secrets** et être consommés uniquement par un backend. Angular est du code envoyé au navigateur : aucune valeur injectée dans `environment.prod.ts` ne peut être considérée comme secrète.
