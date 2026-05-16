echo "======================================"
echo "    PDC Lab Final - Environment Setup"
echo "======================================"

# Going to home directory to avoid Windows/Linux permission conflicts
cd ~
echo -e "\n[1/4] Checking Java 8 Installation..."
# We assume it's installed from the previous command, but setting it as default just in case
sudo update-java-alternatives -s java-1.8.0-openjdk-amd64 || echo "Java 8 path will be set manually."

echo -e "\n[2/4] Downloading and Extracting Hadoop 3.3.6..."
if [ ! -d "$HOME/hadoop" ]; then
    wget https://archive.apache.org/dist/hadoop/common/hadoop-3.3.6/hadoop-3.3.6.tar.gz
    echo "Extracting Hadoop..."
    tar -xzf hadoop-3.3.6.tar.gz
    mv hadoop-3.3.6 hadoop
    rm hadoop-3.3.6.tar.gz
    echo "Hadoop installed at ~/hadoop"
else
    echo "Hadoop is already installed."
fi

echo -e "\n[3/4] Downloading and Extracting Spark 3.3.4..."
if [ ! -d "$HOME/spark" ]; then
    wget https://archive.apache.org/dist/spark/spark-3.3.4/spark-3.3.4-bin-hadoop3.tgz
    echo "Extracting Spark..."
    tar -xzf spark-3.3.4-bin-hadoop3.tgz
    mv spark-3.3.4-bin-hadoop3 spark
    rm spark-3.3.4-bin-hadoop3.tgz
    echo "Spark installed at ~/spark"
else
    echo "Spark is already installed."
fi

echo -e "\n[4/4] Setting up Environment Variables in ~/.bashrc..."
# Remove old entries if they exist
sed -i '/# PDC LAB VARIABLES/,$d' ~/.bashrc

# Append new entries
cat << 'EOF' >> ~/.bashrc
# PDC LAB VARIABLES
export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
export HADOOP_HOME=~/hadoop
export SPARK_HOME=~/spark
export PATH=$PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin:$SPARK_HOME/bin
EOF

echo "======================================"
echo " Setup Phase 1 Complete!"
echo " IMPORTANT: Run 'source ~/.bashrc' in your terminal now to apply changes."
echo "======================================"
