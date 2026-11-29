# docs

Dépôt utilitaire pour publier rapidement des pages publiques (politiques de
confidentialité, mentions légales, CGU...) pour n'importe lequel de mes
projets, via GitHub Pages. Basé sur [Astro](https://astro.build) pour un
rendu propre, rapide et moderne — build et déploiement automatiques via
GitHub Actions à chaque push sur `main`.

**Volontairement pas d'index listant tous les projets** : chaque page est
autonome, sans navigation vers les autres. Un lien direct est nécessaire
pour l'atteindre.

## Convention

Un dossier par projet dans `src/pages/`, une page Markdown par page finale,
avec le layout partagé (`src/layouts/Legal.astro`) déjà stylé :

```markdown
---
layout: ../../layouts/Legal.astro
title: Politique de confidentialité — Nom du projet
project: Nom du projet
published: 16 septembre 2026
updated: 16 septembre 2026
description: Courte description pour le <meta>.
---

## Un titre de section

Contenu en Markdown normal...
```

`published` (date de première publication) et `updated` (date de dernière
mise à jour) s'affichent tous les deux sous le titre, sur toutes les pages
— y compris les pages `.astro` (passés dans `frontmatter={{ ... }}`, voir
`src/pages/deliv/index.astro`). Ne change `updated` que le jour où le
contenu change réellement ; `published` ne bouge jamais.

Placé dans `src/pages/nom-du-projet/privacy.md`, ça donne
`https://novenopatch.github.io/docs/nom-du-projet/privacy/`.

## Développement local

```bash
npm install
npm run dev
```

## Docker

### Variables d'environnement

| Variable | Défaut | Description |
|---|---|---|
| `DOCS_PORT` | `4321` | Port exposé sur l'hôte |
| `ASTRO_BASE` | `/docs` | Préfixe d'URL (`/docs` pour GitHub Pages, `/` pour un domaine racine) |
| `ASTRO_SITE` | `https://bluetech-tg.github.io` | URL publique du site |
| `ASTRO_ALLOWED_HOSTS` | `true` | Hôtes autorisés pour Vite (`true` = tous, ou liste séparée par des virgules) |

Aucun fichier `.env` requis pour le dev local — la seule variable est optionnelle.

### Lancer en développement (hot-reload)

```bash
docker compose up
# Ouvrir http://localhost:4321
```

### Lancer en production (build statique)

```bash
docker compose -f compose.prod.yml up --build -d
```

Ou avec des variables personnalisées (ex. domaine racine) :

```bash
ASTRO_BASE=/ ASTRO_SITE=https://docs.228007.xyz docker compose -f compose.prod.yml up --build -d
```

## Déploiement

Automatique : push sur `main`, le workflow `.github/workflows/deploy.yml`
build avec Astro et déploie sur GitHub Pages (source réglée sur "GitHub
Actions" dans les réglages du dépôt, pas sur une branche).

## Pages en ligne

- [Deliv](https://novenopatch.github.io/docs/deliv/)
- [Deliv — politique de confidentialité](https://novenopatch.github.io/docs/deliv/privacy/)
- [HotelPilot Suite](https://novenopatch.github.io/docs/hotelpilot/)
- [HotelPilot Suite — politique de confidentialité](https://novenopatch.github.io/docs/hotelpilot/privacy/)
