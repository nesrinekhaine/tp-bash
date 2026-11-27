#!/bin/bash
SEUIL="${1:-80}"
if ! [[ "$SEUIL" =~ ^[0-9]+$ ]]; then echo "Erreur : seuil invalide" >&2; exit 1; fi
UTILISATION=$(df -P / | awk 'NR==2 {gsub("%", "", $5); print $5}')
if [ -z "$UTILISATION" ]; then echo "Erreur : lecture disque impossible" >&2; exit 1; fi
echo "Utilisation disque : ${UTILISATION}% (seuil : ${SEUIL}%)"
if [ "$UTILISATION" -ge "$SEUIL" ]; then echo "ALERTE : seuil depasse"; exit 1; fi
echo "OK"
exit 0
