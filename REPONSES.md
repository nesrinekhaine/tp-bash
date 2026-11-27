# Réponses TP N° 2
- **Ex 2.1 (chmod 644) :** lecture/écriture pour le propriétaire, lecture seule pour le groupe et les autres ; **non exécutable** sans +x.
- **Ex 2.2 (guillemets) :** évite les erreurs de syntaxe si la variable est vide et empêche le découpage/globbing.
- **Ex 2.3 (sans set -Eeuo pipefail) :** si tar échoue, le script continue à tort au lieu de s'arrêter immédiatement.
- **Ex 2.4 (cron et chemins absolus) :** cron s'exécute avec un environnement minimal et un répertoire courant différent du terminal, d'où l'usage de chemins absolus.
- **Ex 2.5 (pipeline CI) :** ajouter dépendances, lint, tests et build, en vérifiant les codes de retour de chaque étape.
