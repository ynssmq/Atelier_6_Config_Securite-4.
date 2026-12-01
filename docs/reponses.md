# Réponses — Atelier 6

**Pourquoi séparer configuration et code ?**  
Pour déployer le même code sur développement, test et production sans modifier les fichiers applicatifs. On réduit les erreurs d'environnement et on centralise les paramètres.

**Pourquoi ne pas mettre un secret dans un fichier Angular ?**  
Le code Angular est téléchargé et exécuté dans le navigateur. Une valeur compilée dans le bundle peut être extraite ; la masquer dans un fichier d'environnement ne la rend donc pas secrète. Un secret serveur doit rester côté backend.

**Pourquoi valider et encoder les entrées ?**  
Pour réduire les risques XSS, injection et données invalides. La validation doit être faite côté serveur, même si le front effectue aussi une validation pour l'expérience utilisateur.

**Pourquoi HTTPS ?**  
Pour chiffrer les échanges, protéger l'intégrité des données et réduire les risques d'interception ou de modification pendant le transport.

**Que fait `npm audit --audit-level=moderate` ?**  
Il compare les dépendances installées à la base d'avis de sécurité npm et fait échouer la commande à partir du niveau de gravité indiqué. Le résultat doit être analysé : corriger ou mettre à jour avec contrôle de compatibilité.
