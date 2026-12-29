# Mini-rapport : chiffre d'affaires par catégorie

Tennis est la première catégorie avec 2 646,00 $, soit 37,78 % du chiffre d'affaires. Fitness est marginale, avec 2 ventes seulement.

| Catégorie | Ventes | Articles vendus | Chiffre d'affaires ($) | Part |
|---|---:|---:|---:|---:|
| Tennis | 33 | 72 | 2 646,00 | 37,78 % |
| Rando | 33 | 41 | 2 345,00 | 33,48 % |
| Combat | 32 | 43 | 1 883,00 | 26,88 % |
| Fitness | 2 | 5 | 129,95 | 1,86 % |
| **Total** | **100** | **161** | **7 003,95** | **100 %** |

## Réponses aux questions de Mr Jhon

| Question | Réponse |
|---|---|
| 1. Chiffre d'affaires Tennis | 2 646,00 $ |
| 2. Articles « Rando » en stock | 812 |
| 3. Clients à Bukavu et à Matadi | 10 dans chaque ville |
| 4. Prix moyen des articles de combat entre 20 $ et 50 $ | 35,17 $ |
| 5. Transactions des clients de Lubumbashi inscrits avant 2025 | 16 |

## À savoir sur les données

- **Stock Rando :** la table `produits` n'indique pas de ville. Le chiffre de 812 est donc global, pas propre à Goma.
- **Lien ventes et clients :** la table `ventes` ne contient pas `id_client`. La jointure utilise la ville et la date d'inscription, un couple unique pour chacun des 50 clients.
- **Dates à vérifier :** 7 ventes sont datées avant l'inscription du client (ventes 2, 26, 30, 37, 58, 87 et 94).
