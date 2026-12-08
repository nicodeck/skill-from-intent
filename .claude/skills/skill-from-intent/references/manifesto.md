# Skills en trois couches

Un manifeste pour écrire des skills qu'on comprend, qu'on trace et qu'on améliore.

## Le problème

- Un skill vibecodé perd l'intention. Elle reste dans le prompt de départ. Git ne garde que du texte écrit par l'IA.
- Un skill écrit à la main ne peut pas porter tous les détails. Il devient colossal.
- Un prompt vague (« fix le bug ») ne s'améliore pas. C'est une boîte noire.
- Dès que l'IA écrit une phrase dans un skill humain, il cesse d'être lisible par un humain.

## Les trois couches

| Couche | Nature | Auteur | Committé |
| ------ | ------ | ------ | -------- |
| 1. Intention | Le flux plié : ce que l'humain veut, en peu de mots | Humain seul | Oui |
| 2. Implémentation | Le même flux déplié : chaque cas, chaque branche, chaque détail | IA, validée par l'humain | Oui |
| 3. Interprétation | Ce que l'agent fait pendant un run | IA | Non |

## Principes

1. **La couche 1 est le flux plié. La couche 2 est le même flux, déplié.** C'est la même intention qui s'exprime.
2. **Seul un humain écrit la couche 1.** L'IA n'y écrit pas une phrase.
3. **L'IA écrit la couche 2.** L'humain valide chaque décision, sans l'écrire.
4. **La couche 1 gagne toujours.** La couche 2 précise. Elle ne contredit jamais.
5. **Le silence de la couche 1 appartient à la couche 2.** Ce que l'humain n'a pas dit, l'IA le propose.
6. **Une contradiction remonte à l'humain.** Lui seul corrige la couche 1, à la main.
7. **La couche 2 décrit l'état courant.** L'historique vit dans git.
8. **Pas de paragraphes en couche 2.** Un flux déplié ne se lit pas en prose.
9. **Ce qui est mécanique devient un script.** La prose s'interprète, le code s'exécute.
10. **La couche 3 se jette.** Sous la couche 2, tout est propre à l'exécution.

## Le curseur

La couche 1 peut dire « fix le bug », ou décrire tout le flux. C'est un choix du dev.

- Couche 1 courte : rarement à modifier. L'intention vit surtout en couche 2.
- Couche 1 détaillée : souvent à modifier. L'humain tient le flux.

Repère : mets en couche 1 ce que tu refuserais de voir l'agent faire autrement.

Une décision de couche 2 peut être promue en couche 1. L'humain la réécrit alors lui-même.

## Où va une faille

| Cas | Couche | Qui agit |
| --- | ------ | -------- |
| La correction contredit une phrase de la couche 1 | 1 | L'humain, à la main |
| La couche 1 se contredit elle-même | 1 | L'humain, à la main |
| La couche 1 ne dit rien | 2 | L'IA propose, l'humain valide |
| Un outil appelé suppose un humain présent | Hors système | Corriger l'outil |

## Quand l'IA veut changer la couche 1

- Elle le signale. Elle ne le fait pas.
- La suggestion reste dans la conversation, jamais dans le fichier de couche 2.
- Si l'humain refuse, le refus est noté en couche 2 (« assumé : … »). L'audit suivant ne le ressort pas.

## Le format de la couche 2

| Contenu | Format |
| ------- | ------ |
| Le flux | Pseudo-code |
| Les décisions hors flux | Bullet points avec des phrases courtes |
| Les entrées, sorties, fichiers | Exemple ou schéma |
| Le BPMN | Une vue générée. Jamais la source |

- Un bullet point = une décision validée.
- La couche 2 reprend le découpage de la couche 1 (étapes I, II, III…).
- Elle peut être longue. Elle doit rester vérifiable.

## L'audit

L'audit porte sur la couche 2, pas sur le texte de l'humain. Il vérifie deux propriétés :

- **Fidèle** : chaque bloc de la couche 2 se rattache à une phrase de la couche 1.
- **Complète** : chaque phrase de la couche 1 a son dépliage.

Un bloc sans phrase parente est un détail, ou une intention nouvelle. Dans le second cas, il se signale.

Chaque faille porte sa couche. L'humain ne lit que celles de la couche 1. Le reste se valide en lot.

## Le cycle

1. L'humain écrit la couche 1.
2. L'IA la déplie en couche 2.
3. L'IA audite, puis questionne l'humain (`/planning`, `/grilling`).
4. L'humain répond « ok » ou corrige. L'IA enregistre en couche 2.
5. L'humain modifie une phrase de la couche 1 : l'IA redéplie cette partie seulement. Les autres décisions validées restent.

## À l'exécution

L'agent lit les deux couches.

- La couche 2 traite les cas prévus.
- La couche 1 tranche les cas imprévus.

## Hors du système, ou plus tard

- **Les outils qui parlent à un humain.** La couche 2 ne corrige pas une dépendance. L'outil prend un mode sans humain, ou l'agent orchestre lui-même.
- **Le blocage d'écriture sur la couche 1.** Une règle `deny` dans `.claude/settings.json`. Après le prototype.
