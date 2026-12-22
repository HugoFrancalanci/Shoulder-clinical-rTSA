<p align="center">
  <img src="docs/banner.png" alt="Hôpitaux Universitaires de Genève et B-Lab" width="640">
</p>

<h1 align="center">Shoulder Clinical rTSA</h1>

<p align="center">
  Une toolbox MATLAB pour traiter les données biomécaniques de l’épaule<br>
  avant et après arthroplastie inversée.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Traitement-MATLAB-b3124f" alt="Traitement MATLAB">
  <img src="https://img.shields.io/badge/Entrée-C3D-b3124f" alt="Fichiers C3D en entrée">
  <img src="https://img.shields.io/badge/Système-Windows-b3124f" alt="Windows">
  <img src="https://img.shields.io/badge/Données_patients-non_incluses-2b1459" alt="Données patients non incluses">
</p>

<p align="center"><a href="README.md">English</a> | <b>Français</b></p>

![Le même mouvement du bras avant et après l’opération, puis l’élévation du bras pour tout le groupe](docs/apercu_fr.png)

<p align="center"><sub>Figure tracée à partir de vrais enregistrements, sans aucune information identifiante.</sub></p>

## Pourquoi

Aux Hôpitaux universitaires de Genève (HUG), l’analyse quantifiée de l’épaule mesure le mouvement avant et après une arthroplastie inversée. Chaque session produit de nombreux enregistrements de mouvement, de muscles et de force.

Ce dépôt développe la toolbox qui les traite. L’objectif est un traitement plus fluide : moins d’étapes manuelles, et des sessions qui passent même quand certains essais manquent.

## Ce qui est mesuré

| Domaine | Contenu |
|---|---|
| **Cinématique** | Angles articulaires de l’épaule, cycles de mouvement, rythme scapulo-huméral |
| **Activité musculaire** | Sept muscles par côté : deltoïde antérieur, moyen et postérieur, trapèze supérieur, moyen et inférieur, dentelé antérieur |
| **Force** | Force isométrique, à droite et à gauche |
| **Douleur** | Score de 0 à 10 pour chaque tâche et chaque côté |

| Tâches | |
|---|---|
| **Analytiques** | Élévation sagittale, élévation coronale, rotation externe, rotation interne |
| **Fonctionnelles** | Main à la bouche, à la tête, au-dessus de la tête, dans le dos |

## Fonctionnement

```mermaid
flowchart LR
    A[Fichiers C3D et<br>fiche de session] --> B[Prétraitement<br>trous, lissage, filtrage]
    B --> C[Cinématique<br>et détection des cycles]
    C --> D[Résultats de la session<br>fichier .mat]
    D --> E[Rapport de comparaison<br>avant / après]
```

## Améliorations du traitement

- **Détection assistée des cycles** : les cycles sont trouvés à partir d’un seuil, ajusté et validé sur la figure. La sélection manuelle reste possible.
- **Sessions incomplètes acceptées** : les essais manquants sont ignorés.
- **Fichiers de calibration renommés automatiquement** quand leur nom diffère du protocole.
- **Chemins de dossier longs pris en charge**, cause fréquente de fichiers illisibles sous Windows.
- **Dossier de session choisi dans une fenêtre**, sans chemin à modifier à chaque session.

## Démarrage

Il faut Windows et MATLAB avec la Signal Processing Toolbox. Le lecteur de fichiers C3D (BTK) est inclus.

1. Cloner le dépôt.
2. Indiquer l’emplacement du dépôt dans `MainFolder`, en haut de `MAIN_Protocol_01.m`.
3. Préparer un dossier par session, hors du dépôt, avec les fichiers C3D dans `Raw/` et une copie remplie de `Session_template.xlsx` nommée `Session.xlsx`.
4. Pour une nouvelle session, mettre `doPreprocessing = true` dans `MAIN_Protocol_01.m`.
5. Lancer le script et choisir le dossier de la session :

   ```matlab
   MAIN_Protocol_01
   ```

`MAIN_ComparisonReport.m` compare deux sessions d’une même personne, à partir du fichier `.mat` du dossier `Report/` de chaque session. Il faut pour cela la partie rapport de `MAIN_Protocol_01.m`, actuellement en commentaire. Ses dossiers se règlent aussi en haut du fichier.

## Organisation du dépôt

```
0-Preprocessing/
  MAIN_Preprocessing_toolbox.m    prétraitement des fichiers C3D
  userCommands.txt                marqueurs, muscles, tâches et filtres
1-Processing/
  Protocol01/
    MAIN_Protocol_01.m            traitement d’une session
    MAIN_ComparisonReport.m       comparaison de deux sessions
    Session_template.xlsx         fiche de session vierge
    Report/                       modèles et figures des rapports
  dependencies/                   fonctions tierces
docs/                             images de cette page
```

Les messages et les rapports sont en français.

## Confidentialité

Ce dépôt est réservé au code. Les fiches de session, les enregistrements et les listes locales de patients (`*_local.m`) restent en dehors et sont ignorés par Git.

## Licence

[CC BY-NC 4.0](LICENSE.md) : réutilisation possible en citant les auteurs, sans usage commercial. Les fonctions tierces des dossiers `dependencies/` gardent leur propre licence.
