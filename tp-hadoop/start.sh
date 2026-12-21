#!/bin/bash
# Démarre Hadoop (à relancer après chaque redémarrage du Codespace)
source ~/.hadoop_env
hdfs --daemon start namenode
hdfs --daemon start datanode
yarn --daemon start resourcemanager
yarn --daemon start nodemanager
mapred --daemon start historyserver
sleep 10
jps
