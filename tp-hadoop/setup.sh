#!/bin/bash
# Installe Java 11, Maven, Hadoop 3.3.6 et Pig 0.17 (à lancer une seule fois)
set -e
cd /tmp
get() { echo "Téléchargement de $2..."; curl -fL --retry 3 -o "$2" "$1"; }
install_to() { sudo rm -rf "$2"; sudo mkdir -p "$2"; sudo tar -xzf "$1" -C "$2" --strip-components=1; sudo chown -R "$(id -u):$(id -g)" "$2"; rm "$1"; }

get https://api.adoptium.net/v3/binary/latest/11/ga/linux/x64/jdk/hotspot/normal/eclipse jdk.tar.gz
install_to jdk.tar.gz /usr/local/jdk11
get https://archive.apache.org/dist/maven/maven-3/3.9.9/binaries/apache-maven-3.9.9-bin.tar.gz mvn.tar.gz
install_to mvn.tar.gz /usr/local/maven
get https://archive.apache.org/dist/hadoop/common/hadoop-3.3.6/hadoop-3.3.6.tar.gz hadoop.tar.gz
install_to hadoop.tar.gz /usr/local/hadoop
get https://archive.apache.org/dist/pig/pig-0.17.0/pig-0.17.0.tar.gz pig.tar.gz
install_to pig.tar.gz /usr/local/pig

cat > ~/.hadoop_env <<'X'
export JAVA_HOME=/usr/local/jdk11
export HADOOP_HOME=/usr/local/hadoop
export HADOOP_MAPRED_HOME=$HADOOP_HOME
export HADOOP_CONF_DIR=$HADOOP_HOME/etc/hadoop
export PIG_HOME=/usr/local/pig
export PIG_CLASSPATH=$HADOOP_CONF_DIR
export PATH=$JAVA_HOME/bin:/usr/local/maven/bin:$HADOOP_HOME/bin:$HADOOP_HOME/sbin:$PIG_HOME/bin:$PATH
X
grep -q hadoop_env ~/.bashrc || echo 'source ~/.hadoop_env' >> ~/.bashrc
source ~/.hadoop_env
C=$HADOOP_CONF_DIR
echo "export JAVA_HOME=$JAVA_HOME" >> $C/hadoop-env.sh

conf() { f=$1; shift; { echo '<configuration>'; while [ $# -gt 0 ]; do echo "<property><name>$1</name><value>$2</value></property>"; shift 2; done; echo '</configuration>'; } > $C/$f; }
conf core-site.xml fs.defaultFS hdfs://localhost:9000
conf hdfs-site.xml dfs.replication 1 \
  dfs.namenode.name.dir "file://$HOME/hdfs/name" dfs.datanode.data.dir "file://$HOME/hdfs/data"
M="HADOOP_MAPRED_HOME=$HADOOP_HOME"
conf mapred-site.xml mapreduce.framework.name yarn \
  yarn.app.mapreduce.am.env "$M" mapreduce.map.env "$M" mapreduce.reduce.env "$M" \
  mapreduce.jobhistory.address localhost:10020
conf yarn-site.xml yarn.nodemanager.aux-services mapreduce_shuffle \
  yarn.resourcemanager.hostname localhost \
  yarn.nodemanager.env-whitelist JAVA_HOME,HADOOP_HOME,HADOOP_MAPRED_HOME,HADOOP_CONF_DIR \
  yarn.nodemanager.disk-health-checker.max-disk-utilization-per-disk-percentage 99

hdfs namenode -format -nonInteractive || true
echo "Installation terminée. Tape : source ~/.bashrc && bash start.sh"
