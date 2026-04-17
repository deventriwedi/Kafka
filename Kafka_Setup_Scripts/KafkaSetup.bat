@echo off
setlocal enabledelayedexpansion

echo ===============================
echo  Apache Kafka Auto Setup (KRaft)
echo ===============================

:: ===== CONFIG =====
set KAFKA_VERSION=3.7.0
set SCALA_VERSION=2.13
set KAFKA_FOLDER=kafka_%SCALA_VERSION%-%KAFKA_VERSION%
set FILE_NAME=%KAFKA_FOLDER%.tgz
set URL=https://archive.apache.org/dist/kafka/%KAFKA_VERSION%/%FILE_NAME%

:: ===== STEP 1: DOWNLOAD =====
echo Downloading Kafka...

powershell -Command ^
"Invoke-WebRequest -Uri '%URL%' -OutFile '%FILE_NAME%'"

if not exist "%FILE_NAME%" (
    echo Download failed!
    pause
    exit /b
)

:: ===== STEP 2: EXTRACT =====
echo Extracting Kafka...

tar -xzf %FILE_NAME%

if not exist "%KAFKA_FOLDER%" (
    echo Extraction failed!
    pause
    exit /b
)

cd %KAFKA_FOLDER%

:: ===== STEP 3: GENERATE CLUSTER ID =====
echo Generating Cluster ID...

for /f %%i in ('bin\windows\kafka-storage.bat random-uuid') do set CLUSTER_ID=%%i

echo Cluster ID: !CLUSTER_ID!

:: ===== STEP 4: FORMAT STORAGE =====
echo Formatting storage...

bin\windows\kafka-storage.bat format -t !CLUSTER_ID! -c config\kraft\server.properties

:: ===== STEP 5: START KAFKA =====
echo Starting Kafka server...

start "Kafka Broker" cmd /k bin\windows\kafka-server-start.bat config\kraft\server.properties

timeout /t 10

:: ===== STEP 6: CREATE TOPIC =====
echo Creating topic...

bin\windows\kafka-topics.bat ^
--create ^
--topic demo-topic ^
--bootstrap-server localhost:9092 ^
--partitions 1 ^
--replication-factor 1

echo ===============================
echo Kafka Setup Completed Successfully!
echo ===============================

pause