#!/bin/bash

echo "======================================"
echo "    PDC Lab Final - Hadoop Setup"
echo "======================================"

echo "[1/4] Starting SSH Service..."
sudo service ssh start

echo "[2/4] Configuring Hadoop XML Files..."
# Setting JAVA_HOME
sed -i '/^# export JAVA_HOME=/ s:.*:export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64:' ~/hadoop/etc/hadoop/hadoop-env.sh

# core-site.xml
cat << 'EOF' > ~/hadoop/etc/hadoop/core-site.xml
<configuration>
    <property>
        <name>fs.defaultFS</name>
        <value>hdfs://localhost:9000</value>
    </property>
</configuration>
EOF

# hdfs-site.xml
cat << 'EOF' > ~/hadoop/etc/hadoop/hdfs-site.xml
<configuration>
    <property>
        <name>dfs.replication</name>
        <value>1</value>
    </property>
</configuration>
EOF

echo "[3/4] Setting up Password-less SSH..."
if [ ! -f ~/.ssh/id_rsa ]; then
    ssh-keygen -t rsa -P '' -f ~/.ssh/id_rsa
fi
cat ~/.ssh/id_rsa.pub >> ~/.ssh/authorized_keys
chmod 0600 ~/.ssh/authorized_keys
ssh-keyscan -H localhost >> ~/.ssh/known_hosts 2>/dev/null

echo "[4/4] Formatting NameNode and Starting HDFS..."
# Format only if it's not already formatted (interactive prompt workaround)
echo "N" | hdfs namenode -format 2>/dev/null | grep -q "has been successfully formatted" && echo "Formatted NameNode." || echo "NameNode already formatted or formatted successfully."

start-dfs.sh

echo "======================================"
echo " Hadoop Started! Checking Processes:"
echo "======================================"
jps
