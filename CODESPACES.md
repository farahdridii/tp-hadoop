# Faire les TP sans rien installer (GitHub Codespaces)

## 1. Mettre le projet sur GitHub
1. Crée un compte sur https://github.com.
2. **+** → **New repository**, nom `tp-hadoop` → **Create repository**.
3. Dézippe `tp-hadoop.zip` sur ton PC.
4. Sur la page du dépôt, clique **uploading an existing file**, glisse tout le
   **contenu** du dossier `tp-hadoop`, puis **Commit changes**.

## 2. Ouvrir Ubuntu en ligne
Page du dépôt → bouton vert **Code** → onglet **Codespaces** →
**Create codespace on main**. Garde la machine 2 cœurs.

## 3. Installer (une seule fois)
Dans le terminal en bas :

```bash
bash setup.sh
source ~/.bashrc
bash start.sh
```

`jps` doit afficher NameNode, DataNode, ResourceManager, NodeManager.

## 4. Faire les TP
Suis les sections TP3, TP4 et TP5 de `README.md`, avec ces différences :
- saute les étapes A, B et « Installer Pig » ;
- remplace `cd ~/tp-hadoop/...` par `cd /workspaces/tp-hadoop/...`.

Interface web HDFS : onglet **Ports** → ajoute `9870` → ouvre le lien.

## 5. Sauvegarder sur GitHub
Glisse tes captures dans le dossier `captures`, puis :

```bash
cd /workspaces/tp-hadoop
git add .
git commit -m "TP termines avec captures"
git push
```

Ici, pas besoin de token.

## 6. Économiser le quota gratuit
Quand tu as fini de travailler : https://github.com/codespaces → **…** →
**Stop codespace**. Au retour, lance seulement `bash start.sh`.
Quand les TP sont rendus, supprime le codespace (**Delete**).
