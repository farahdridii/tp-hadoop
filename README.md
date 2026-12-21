# TP Big Data – Hadoop (TP3, TP4, TP5)

Les commandes se tapent dans le terminal **Ubuntu** où Hadoop est installé
(`/usr/local/hadoop`), ligne par ligne.

## Étape A – Préparer la machine (une seule fois)

```bash
sudo apt update
sudo apt install -y git maven openjdk-11-jdk unzip
```

Mets `tp-hadoop.zip` dans ton dossier personnel, puis :

```bash
cd ~
unzip tp-hadoop.zip
```

## Étape B – Démarrer Hadoop (à chaque redémarrage)

```bash
start-all.sh
jps
```

`jps` doit afficher : NameNode, DataNode, ResourceManager, NodeManager.

## TP3 – WordCount (compter les mots)

```bash
cd ~/tp-hadoop/TP3-WordCount
mvn clean install                          # doit finir par BUILD SUCCESS
hadoop fs -mkdir -p /inputTP3
hadoop fs -put -f doc.txt /inputTP3
hadoop fs -rm -r -f /output3               # la sortie ne doit pas exister
hadoop jar target/WordCount-1.0-SNAPSHOT.jar org.esenhadoop.WC_Runner /inputTP3/doc.txt /output3
hadoop fs -cat /output3/part-00000
```

Résultat attendu : Bear 3, Car 3, Deer 2, River 1.
(Les schémas du cours montrent Bear 2 : avec ce fichier, Bear apparaît bien 3 fois.)

Captures à faire : BUILD SUCCESS, `jps`, le job terminé, le résultat.

## TP4 – Analyse des Jeux olympiques

Colonnes : 0 athlète, 1 âge, 2 pays, 3 année, 4 date de clôture, 5 sport,
6 or, 7 argent, 8 bronze, 9 total.

```bash
cd ~/tp-hadoop/TP4-Olympix
mvn clean install
wget https://raw.githubusercontent.com/BigDataESEN/datasets/main/olympix_data.csv
hadoop fs -put -f olympix_data.csv /olympix.csv
hadoop fs -rm -r -f /output4
hadoop jar target/OlympixMapReduce-1.0-SNAPSHOT.jar org.esenhadoop.Olympix /olympix.csv /output4
hadoop fs -cat /output4/part-r-00000
```

Cela donne le total des médailles par sport. Exemple en plus, médailles d'or
par pays (colonnes 2 et 6) :

```bash
hadoop fs -rm -r -f /output4_or
hadoop jar target/OlympixMapReduce-1.0-SNAPSHOT.jar org.esenhadoop.Olympix /olympix.csv /output4_or 2 6
hadoop fs -cat /output4_or/part-r-00000
```

## TP5 – Apache Pig

### Installer Pig (une seule fois)

```bash
cd /usr/local
sudo wget https://archive.apache.org/dist/pig/pig-0.17.0/pig-0.17.0.tar.gz
sudo tar -xzf pig-0.17.0.tar.gz
sudo mv pig-0.17.0 pig
sudo chown -R $USER:$USER /usr/local/pig
nano ~/.bashrc
```

Ajoute à la fin, puis enregistre (Ctrl+O, Entrée, Ctrl+X) :

```bash
export PIG_HOME=/usr/local/pig
export PATH=$PATH:$PIG_HOME/bin
export HADOOP_HOME=/usr/local/hadoop
export HADOOP_CONF_DIR=$HADOOP_HOME/etc/hadoop
export PIG_CLASSPATH=$HADOOP_CONF_DIR
```

```bash
source ~/.bashrc
pig -version
```

### Exécuter

```bash
cd ~/tp-hadoop/TP5-Pig
wget https://raw.githubusercontent.com/BigDataESEN/datasets/main/emp.txt
hadoop fs -mkdir -p /app
hadoop fs -put -f emp.txt /app
mapred --daemon start historyserver
hadoop fs -rm -r -f /app/out
pig -x mapreduce emp.pig
hadoop fs -cat /app/out/part-*
```

Pour les captures, tu peux aussi lancer `pig -x mapreduce` et coller les
commandes de `emp.pig` une par une après `grunt>` (`quit;` pour sortir).

### Corrections par rapport à l'énoncé

- `group emp by dept` → `dep` (le nom déclaré dans le LOAD).
- `dept_count;` → `DUMP dept_count;`
- Chemins `/app` partout (l'énoncé mélange `app` et `/app`).

## GitHub (première fois)

1. Crée un compte sur https://github.com.
2. Bouton **+** → **New repository**, nom `tp-hadoop`. Ne coche **pas**
   « Add a README ». Clique **Create repository**.
3. Crée un token (il remplace le mot de passe dans le terminal) :
   photo de profil → **Settings** → **Developer settings** →
   **Personal access tokens** → **Tokens (classic)** → **Generate new token
   (classic)**, coche `repo`, puis copie le token. Ne le partage jamais.
4. Mets tes captures d'écran dans le dossier `captures/`.
5. Envoie le projet (remplace les valeurs en MAJUSCULES) :

```bash
cd ~/tp-hadoop
git config --global user.name "TON NOM"
git config --global user.email "TON_EMAIL"
git init
git add .
git commit -m "TP3, TP4 et TP5 Hadoop"
git branch -M main
git remote add origin https://github.com/TON_PSEUDO/tp-hadoop.git
git push -u origin main
```

`Username` = ton pseudo GitHub, `Password` = le token (rien ne s'affiche
quand tu le colles, c'est normal).

Après chaque modification :

```bash
git add .
git commit -m "Ajout des captures"
git push
```

## Erreurs fréquentes

| Message | Solution |
|---|---|
| `Output directory already exists` | `hadoop fs -rm -r /nom_du_dossier` |
| `Connection refused` | Hadoop n'est pas démarré : `start-all.sh` |
| `UnsupportedClassVersionError` | Hadoop tourne en Java 8 : dans les `pom.xml`, remplace `11` par `8`, puis `mvn clean install` |
| `command not found: start-all.sh` | `/usr/local/hadoop/sbin/start-all.sh` |
| `remote origin already exists` | `git remote set-url origin URL` |
