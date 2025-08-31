#!/bin/bash

curl -O https://download.oracle.com/otn-pub/otn_software/jdbc/235/ojdbc11.jar
curl -O https://jdbc.postgresql.org/download/postgresql-42.2.29.jre7.jar

# Descargar JARs necesarios para Spark y AWS
curl -O https://repo1.maven.org/maven2/com/amazonaws/aws-java-sdk-bundle/1.11.1026/aws-java-sdk-bundle-1.11.1026.jar
curl -O https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-aws/3.3.4/hadoop-aws-3.3.4.jar
curl -O https://repo1.maven.org/maven2/software/amazon/awssdk/s3/2.20.86/s3-2.20.86.jar
curl -O https://repo1.maven.org/maven2/software/amazon/awssdk/aws-core/2.20.86/aws-core-2.20.86.jar
curl -O https://repo1.maven.org/maven2/org/eclipse/jetty/jetty-server/9.4.51.v20230217/jetty-server-9.4.51.v20230217.jar
curl -O https://repo1.maven.org/maven2/org/eclipse/jetty/jetty-util-ajax/9.4.51.v20230217/jetty-util-ajax-9.4.51.v20230217.jar
curl -O https://repo1.maven.org/maven2/software/amazon/awssdk/auth/2.20.86/auth-2.20.86.jar
curl -O https://repo1.maven.org/maven2/software/amazon/awssdk/aws-sdk-java/2.20.86/aws-sdk-java-2.20.86.jar
curl -O https://repo1.maven.org/maven2/com/amazonaws/aws-java-sdk-bundle/1.12.262/aws-java-sdk-bundle-1.12.262.jar


