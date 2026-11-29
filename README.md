# DFM – Doublage Français Maximisé 🎙️

Salut les copains ! 😄

J'ai bricolé **DFM** pour **World of Warcraft Forever** : le but, c'est d'avoir un maximum de quêtes doublées en français, sans que plusieurs addons se mettent à parler en même temps.

## Avant d'installer DFM : passage par CurseForge !

**Il faut d'abord installer les deux addons de doublage sur CurseForge :**

- **SpokenFR / SpokenFrench** (avec Spoken et ses modules de quêtes en français).
- **VoiceOver FR** (avec les fichiers de voix françaises nécessaires, notamment WowTTS_Forever).

**DFM ne remplace pas ces addons et ne contient pas leurs fichiers audio.** Il sert à les faire fonctionner ensemble : SpokenFrench est prioritaire, puis VoiceOver FR prend le relais lorsqu'une voix manque.

## Et Dialogue UI ?

**DFM est compatible avec Dialogue UI, et je vous le recommande !** 😊

Ce n'est pas obligatoire pour utiliser DFM, mais ça rend les dialogues et les quêtes bien plus agréables à suivre. DFM peut aussi y afficher la provenance de la voix utilisée (SpokenFrench ou VoiceOver FR), si vous activez cette option.

## Installer DFM

1. Installez d'abord **SpokenFR / SpokenFrench** et **VoiceOver FR** depuis **CurseForge**, avec leurs dépendances et leurs packs de voix françaises.
2. Je vous conseille aussi d'installer **Dialogue UI** depuis CurseForge.
3. Téléchargez l'archive **DFM_v1.0.1.zip** et décompressez-la dans `World of Warcraft/_forever_/Interface/AddOns/`.
4. Vérifiez que vous avez bien `AddOns/DFM/DFM.toc`, puis activez DFM dans la liste des addons au lancement du jeu.

En jeu, tapez **`/dfm`** pour ouvrir les options. Il y a aussi un petit bouton sur la minicarte. La commande `/psvo` fonctionne également.

## En gros, ça fait quoi ?

- Priorité aux voix de **SpokenFrench**.
- **VoiceOver FR** complète les quêtes qui n'ont pas de voix SpokenFrench.
- Évite les doublons de lecture automatique avec WowTTS.
- Affiche en option la **source de la voix** dans Dialogue UI.

La **v1.0.1** est une préversion en attente de validation en jeu. Si vous tombez sur un bug ou avez une idée, dites-le-moi ! 🍻


## Nouveautés de la version 1.0.1

- Priorité à la résolution native des voix SpokenFrench.
- Nouveau mécanisme de secours VoiceOver FR.
- Conservation des lectures automatiques WowTTS si le mécanisme de secours ne peut pas être initialisé.
- Préversion : validation en jeu encore nécessaire.
