#script for install softwares

# Step 1: Switch to Root User
c = sudo su - 
echo ( c  )
#Step 2: Install Java 17 (JDK 17)
# For JDK 17 a
sudo ( yum install wget -y )

# In case of ubuntu or debian O.S
# apt install wget -y


cd /opt
echo ( pwd )
echo ( "Downloading java " )
sudo  wget https://download.java.net/openjdk/jdk17.0.0.1/ri/openjdk-17.0.0.1+2_linux-x64_bin.tar.gz
sudo tar -xvzf openjdk-17.0.0.1+2_linux-x64_bin.tar.gz
sudo rm openjdk-17.0.0.1+2_linux-x64_bin.tar.gz
sudo mv jdk-17.0.0.1  java-17
sudo ln -s /opt/java-17/bin/java /usr/bin/java

# User Level (Exit as a Root User and Run as Regular/Normal User (Only It will work for current User)
echo 'export JAVA_HOME=/opt/java-17' >> ~/.bash_profile
echo 'export PATH=$PATH:$JAVA_HOME/bin' >> ~/.bash_profile
source ~/.bash_profile

# Sytem Level For All Users
sudo tee /etc/profile.d/java.sh <<EOF
export JAVA_HOME=/opt/java-17
export PATH=\$JAVA_HOME/bin:\$PATH
EOF
source /etc/profile.d/java.sh

# To check the version of java
java -version
javac -version

# Step 3: Prepare Environment
cd /opt
sudo su -
yum install -y wget unzip

# In case of ubuntu or debian O.S
# apt install wget unzip -y


# Download and Extract Maven
# change the maven link according to the required version
wget https://dlcdn.apache.org/maven/maven-3/3.9.10/binaries/apache-maven-3.9.10-bin.zip 
unzip apache-maven-3.9.10-bin.zip
rm apache-maven-3.9.10-bin.zip 
# Remove Once it's Unzipped.

# Step 5: Set Environment Variables

# User Level (Exit as a Root User and Run as Regular/Normal User (Only It will work for current User)

echo 'export M2_HOME=/opt/apache-maven-3.9.10' >> ~/.bash_profile
echo 'export PATH=$PATH:$M2_HOME/bin' >> ~/.bash_profile

source ~/.bash_profile

# Sytem Level For All Users

sudo tee /etc/profile.d/mvn.sh <<EOF
export M2_HOME=/opt/apache-maven-3.9.10
export PATH=\$PATH:\$M2_HOME/bin
EOF

source /etc/profile.d/mvn.sh

---

# Step 6: Verify Maven Installation

```bash
mvn -version


