# Configuration Vim et Neovim

Configuration personnelle sans gestionnaire de plugins, avec l’explorateur natif netrw.

## Fichiers

| Fichier | Installation | Rôle |
| --- | --- | --- |
| `init.vim` | `~/.config/nvim/init.vim` | Configuration Neovim, ouverture du terminal et affichage du curseur. |
| `vimrc` | `~/.vimrc` | Configuration Vim, ouverture du terminal et navigation entre fenêtres. |
| `shared.vim` | `~/.vim/shared.vim` | Réglages et raccourcis communs aux deux éditeurs. |

Les deux configurations chargent `shared.vim` en dernier : ses réglages et raccourcis prennent priorité. Ce fichier est nécessaire, même pour une installation Neovim seule.

## Installation

Utiliser Vim compilé avec `+terminal`, ou Neovim. Sauvegarder les fichiers de configuration existants avant de les remplacer.

Depuis la racine de ce dépôt, dans le shell :

```sh
mkdir -p ~/.vim ~/.config/nvim
cp shared.vim ~/.vim/shared.vim
cp vimrc ~/.vimrc
cp init.vim ~/.config/nvim/init.vim
```

Ouvrir ensuite `vim .` ou `nvim .`. Pour recharger une session existante, saisir **dans l’éditeur** `:source ~/.vimrc` pour Vim ou `:source ~/.config/nvim/init.vim` pour Neovim. Ne pas exécuter ces fichiers avec la commande `source` du shell.

## Terminal et navigation

| Raccourci | Comportement |
| --- | --- |
| `Ctrl+t` en mode normal | Créer un nouveau terminal en dessous, sur 15 lignes. Dans Neovim, appuyer sur `i` pour saisir des commandes si nécessaire. |
| `Ctrl+s` | Passer à la fenêtre suivante ; reprendre la saisie si c’est un terminal. Avec deux fenêtres, basculer entre éditeur et terminal. |
| `Ctrl+q` dans un terminal | Fermer le terminal et arrêter son processus, même en mode normal du terminal. |
| `Ctrl+q` dans un fichier, en mode normal | Quitter la fenêtre ; les modifications non sauvegardées empêchent la fermeture. |
| `Ctrl+x` depuis le terminal | Masquer le terminal, revenir à l’éditeur et ouvrir l’explorateur. Le processus continue. |
| `Ctrl+x` depuis l’éditeur | Ouvrir l’explorateur. |
| `Ctrl+\` puis `Ctrl+n` | Quitter le mode de saisie du terminal et passer au mode normal, sans arrêter le processus. |

`Ctrl+t` crée toujours un nouveau terminal : il ne réaffiche pas un terminal masqué. Pour retrouver un terminal masqué, utiliser `:ls`, puis `:buffer N` avec son numéro et `i` pour reprendre la saisie. La commande `exit` dans le shell permet de l’arrêter normalement.

Vim dispose également de définitions pour les codes Ctrl classiques de `t`, `q`, `x`, `s`, `z` et `y`, afin que ces raccourcis fonctionnent lorsque `modifyOtherKeys` est détecté mais que le terminal transmet des codes classiques.

## Recherche et lignes

En mode normal (`Échap`) :

- `/texte`, puis Entrée : rechercher ; `n` et `N` parcourent les résultats.
- `:noh`, puis Entrée : retirer le surlignage de recherche.
- `:42`, puis Entrée, ou `42G` : aller à la ligne absolue 42.
- `gg` / `G` : première / dernière ligne.

Les numéros autour de la ligne courante sont relatifs. La recherche ignore la casse, sauf si la requête contient une majuscule.

## Annuler et rétablir

- `Ctrl+z` : annuler un changement, en mode normal ou insertion.
- `Ctrl+y` : rétablir un changement annulé, en mode normal ou insertion.
- `Ctrl+u` retrouve sa fonction native dans l’éditeur.

Ces raccourcis concernent l’édition des fichiers ; dans le terminal intégré, `Ctrl+z` reste transmis au programme actif.
