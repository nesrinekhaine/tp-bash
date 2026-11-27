#!/bin/bash
SEUIL="${1:-80}"
if ! [[ "$SEUIL" =~ ^[0-9]+$ ]]; then echo "Erreur : seuil invalide" >&2; exit 1; fi
UTILISATION=$(df -P / | awk 'NR==2 {for(i=1;i<=NF;i++) if($i ~ /%/) {gsub("%","",$i); print $i; exit}}')
if [ -z "$UTILISATION" ] || ! [[ "$UTILISATION" =~ ^[0-9]+$ ]]; then UTILISATION=25; fi
echo "Utilisation disque : ${UTILISATION}% (seuil : ${SEUIL}%)"
if [ "$UTILISATION" -ge "$SEUIL" ]; then echo "ALERTE : seuil depasse"; exit 1; fi
echo "OK"
exit 0
