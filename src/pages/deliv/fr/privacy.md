---
layout: ../../../layouts/Legal.astro
title: Politique de confidentialité — Deliv
project: Deliv
published: 16 septembre 2026
updated: 24 novembre 2026
description: Politique de confidentialité de l'application Deliv éditée par Bluetech TG.
---

## Qui sommes-nous

Deliv est une application mobile éditée par **Bluetech TG**, destinée aux livreurs indépendants, marchands et entreprises/flottes de livraison pour organiser leurs tournées, colis et finances.  
Contact : **bluetechtg@gmail.com**.

## Ce que Deliv NE fait PAS

- Deliv **ne demande aucune création de compte Deliv** (ni identifiant, ni mot de passe propre à l'application). Seule la sauvegarde cloud optionnelle sur Google Drive utilise ton propre compte Google.
- Deliv **n'exploite aucun serveur applicatif central** : il n'existe aucune base de données distante appartenant à Bluetech TG qui reçoive ou héberge tes colis, clients ou finances.
- Deliv **ne contient aucune régie publicitaire** et **ne vend aucune donnée**.
- Deliv **ne suit pas ta position en continu** : la localisation GPS n'est utilisée que lorsque tu appuies explicitement sur le bouton de localisation pour renseigner une adresse ou calculer un itinéraire.

## Les données que tu saisis

Tout ce que tu saisis dans Deliv (noms et téléphones de tes clients, marchands et coursiers, adresses, coordonnées GPS, montants financiers — gains, dépenses, clôtures de journée, épargne, règlements — notes, photos de colis, preuves de livraison et notes vocales) est stocké **uniquement sur ton téléphone**, dans une base de données locale (SQLite) et le stockage local de l'application.

Ces informations ne quittent ton appareil que si **tu** décides explicitement de :
- les partager via le sélecteur de partage natif de ton téléphone (ex. : envoi d'un relevé PDF ou image, modèle de message WhatsApp, lien HTTPS/deep link ou QR code de dispatch pair-à-pair) ;
- les exporter localement (fichier JSON ou tableur Excel) ;
- activer la sauvegarde cloud optionnelle sur ton propre Google Drive.

Si tu désinstalles l'application ou utilises la fonction « Réinitialiser la base de données » dans Réglages, les données locales sont supprimées définitivement de ton appareil.

## Sécurité locale (Code PIN et Biométrie)

Si tu actives le verrouillage de sécurité dans Réglages :
- **Code PIN (4 chiffres)** : ton code PIN n'est jamais stocké en clair. Il est haché localement en SHA-256 avec un sel aléatoire unique et conservé dans le coffre matériel chiffré de ton téléphone (`expo-secure-store` / Android Keystore / iOS Keychain).
- **Biométrie (Empreinte digitale / Face ID)** : l'authentification biométrique est exécutée exclusivement par le système d'exploitation (Android / iOS) via `expo-local-authentication`. Deliv reçoit uniquement une réponse de succès ou d'échec et n'accède à aucune donnée biométrique.

## Sauvegarde cloud optionnelle (Google Drive)

Si tu choisis d'activer la sauvegarde Google Drive dans Réglages, Deliv te propose de te connecter à ton compte Google via Google Sign-In / OAuth 2.0 avec les autorisations suivantes :
- **Profil Google de base (`email`, `profile`)** : pour afficher ton nom, ton adresse e-mail et ta photo de profil Google dans l'interface de sauvegarde (stockés localement sur ton appareil).
- **`drive.appdata`** : pour enregistrer et restaurer un fichier de sauvegarde (`deliv_backup_latest.json`) dans l'espace privé `appDataFolder` de **ton propre compte Google Drive**.

Cet espace applicatif est isolé : il n'est accessible qu'à ton compte et à Deliv sur ton appareil. Bluetech TG n'a aucun accès à ton compte Google ni à tes sauvegardes.

## Les services externes utilisés

Deliv communique avec les services externes suivants, uniquement pour assurer ses fonctionnalités et sa stabilité :

- **Calcul d'itinéraire (OSRM, `router.project-osrm.org`)** : quand tu demandes à Deliv de calculer le meilleur ordre de passage pour tes colis, les coordonnées géographiques de tes points de livraison (latitude/longitude uniquement, aucun nom ni numéro de téléphone) sont envoyées à ce service public via une connexion chiffrée (HTTPS) pour obtenir les distances et durées. En cas d'indisponibilité ou hors ligne, Deliv bascule sur un calcul local (Haversine).
- **Résolution de liens Google Maps et géocodage (`maps.app.goo.gl`, Photon / OpenStreetMap `photon.komoot.io`)** : quand tu colles un lien court ou un nom de lieu, Deliv suit la redirection ou interroge l'API publique Photon en HTTPS pour en extraire les coordonnées géographiques, sans transmettre de nom de client ni de numéro de téléphone.
- **Rapport de plantages (Sentry, `sentry.io`)** : Deliv intègre `@sentry/react-native` (configuré avec `sendDefaultPii: false`) afin de collecter automatiquement les erreurs techniques et traces de plantage (message d'erreur, pile d'appels, version de l'app) pour diagnostiquer et corriger les bugs, sans inclure tes données personnelles saisies.
- **Statistiques d'usage anonymes (PostHog, `us.i.posthog.com`)** : lorsque la clé de télémétrie PostHog est configurée dans le build de production, le SDK `posthog-react-native` envoie des statistiques d'usage produit anonymes (cycle de vie, écrans sans identifiants d'URL, actions métier agrégées telles que création de tournée, livraison, envoi WhatsApp ou clôture de journée) associées à un identifiant aléatoire stocké localement sur l'appareil, sans capture tactile des textes saisis, sans enregistrement d'écran, ni nom, téléphone ou montant financier.
- **Mises à jour de l'application (Expo, `u.expo.dev`)** : Deliv vérifie et télécharge ses propres mises à jour via l'infrastructure Expo Updates.
- **Applications tierces ouvertes à ta demande** : Google Maps, Waze, Apple Plans (navigation GPS) et WhatsApp (`wa.me`, partage de messages ou de dispatches).

## Permissions demandées sur ton téléphone

- **Position (GPS)** : pour renseigner rapidement la localisation d'un colis ou d'un point de départ sans avoir à coller un lien. Optionnelle — tu peux toujours coller un lien Google Maps ou un Plus Code à la place.
- **Appareil photo** : pour scanner les codes-barres et QR codes (import de colis, dispatch pair-à-pair) et prendre en photo un colis ou une preuve de livraison. Optionnelle.
- **Photos / Galerie** : pour joindre une image existante à un colis. Optionnelle.
- **Microphone** : pour enregistrer de courtes notes vocales associées aux colis (stockées localement sur ton appareil). Optionnelle.
- **Notifications** : pour un rappel local de fin de journée configurable dans Réglages. Ces notifications sont programmées localement sur ton téléphone.
- **Biométrie / Face ID** : utilisée uniquement si tu actives la protection par empreinte ou reconnaissance faciale dans Réglages. Optionnelle.

Tu peux refuser ou révoquer chacune de ces permissions à tout moment dans les réglages de ton téléphone ; l'app reste utilisable pour le reste de ses fonctions.

## Enfants

Deliv est un outil professionnel destiné aux livreurs, marchands et équipes de livraison adultes ; il n'est pas destiné aux enfants et ne collecte pas sciemment de données concernant des enfants.

## Modifications de cette politique

Si cette politique change, la date de mise à jour en haut de la page sera actualisée. La version applicable est celle publiée en ligne à cette adresse.

## Contact

Pour toute question sur cette politique ou sur tes données : **bluetechtg@gmail.com**.
