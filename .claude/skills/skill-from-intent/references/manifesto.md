# Skills en trois couches

Un manifeste pour écrire des skills qu'on comprend, qu'on trace et qu'on améliore.

## Le problème

- Un skill vibecodé perd l'intention. Elle reste dans le prompt de départ ; git ne garde que du texte écrit par l'IA.
- Un skill écrit à la main ne peut pas porter tous les détails. Il devient colossal.
- Un prompt vague (« fix le bug ») ne s'améliore pas. C'est une boîte noire.
- Dès que l'IA écrit une phrase dans un texte humain, il cesse d'être lisible par un humain.

## Les trois couches

| Couche | Nature | Auteur | Committé |
| ------ | ------ | ------ | -------- |
| 1. Intention | Le flux plié : ce que l'humain veut, en peu de mots | Humain seul | Oui |
| 2. Implémentation | Le même flux déplié : chaque cas, chaque branche, chaque détail | IA, validée par l'humain | Oui |
| 3. Interprétation | Ce que l'agent fait pendant un run | IA | Non |

La couche 2 n'ajoute pas d'intention : c'est la couche 1, dépliée.

## Qui écrit quoi

1. **Seul l'humain écrit la couche 1.** L'IA n'y écrit pas une phrase.
2. **L'IA écrit la couche 2.** L'humain valide chaque décision, sans l'écrire.
3. **La couche 1 gagne toujours.** La couche 2 précise. Elle ne contredit jamais.
4. **Le silence de la couche 1 appartient à la couche 2.** Ce que l'humain n'a pas dit, l'IA le propose.
5. **La couche 3 se jette.** Ce qui est propre à un run ne se garde pas.

## Le curseur

La couche 1 peut dire « fix le bug », ou décrire tout le flux. C'est un choix du dev. Courte, elle change rarement et l'intention vit surtout en couche 2. Détaillée, elle change souvent et l'humain tient le flux.

Repère : mets en couche 1 ce que tu refuserais de voir l'agent faire autrement. Une décision de couche 2 peut y être promue : l'humain la réécrit alors lui-même.

## Le format de la couche 2

Le but : un dépliage lisible par un humain. Pas de paragraphes.

- Le flux en pseudo-code. Les autres décisions en bullet points courts : un bullet = une décision validée.
- Le même découpage que la couche 1, pour retrouver le dépliage de chaque phrase.
- Ce qui est mécanique devient un script. La prose s'interprète, le code s'exécute.
- L'état courant seulement. L'historique vit dans git.
- Elle peut être longue. Elle doit rester vérifiable.

## Le cycle

1. L'humain écrit la couche 1.
2. L'IA la déplie en couche 2, en questionnant l'humain sur chaque décision.
3. L'humain répond « ok » ou corrige. L'IA enregistre en couche 2.
4. L'IA audite, puis pose ses dernières questions.
5. Pour modifier, l'humain change une phrase de la couche 1. L'IA redéplie cette partie seulement ; les autres décisions validées restent.

## Quand ça coince

| Cas | Qui agit |
| --- | -------- |
| La couche 1 ne dit rien | L'IA propose, l'humain valide en couche 2 |
| Une correction contredit la couche 1, ou la couche 1 se contredit | L'humain corrige la couche 1, à la main |
| Un outil appelé suppose un humain présent | On corrige l'outil, pas la couche 2 |

Quand l'IA veut changer la couche 1, elle le signale dans la conversation, jamais dans un fichier. Si l'humain refuse, le refus est noté en couche 2 (« assumé : … ») : l'audit suivant ne le ressort pas.

## L'audit

Il porte sur la couche 2, pas sur le texte de l'humain. Il vérifie deux propriétés :

- **Fidèle** : chaque bloc de la couche 2 se rattache à une phrase de la couche 1. Un bloc orphelin est un détail, ou une intention nouvelle à signaler.
- **Complète** : chaque phrase de la couche 1 a son dépliage.

Chaque faille porte sa couche. L'humain tranche celles de la couche 1 ; le reste se valide en lot.

## À l'exécution

L'agent lit les deux couches. La couche 2 traite les cas prévus, la couche 1 tranche les imprévus.
