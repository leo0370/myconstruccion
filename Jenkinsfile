pipeline {
  agent any
  tools {
    jdk 'JDK21'      // o 'JDK17' si así nombraste tu JDK en Global Tool Configuration
    maven 'M3'
  }
  options {
    buildDiscarder(logRotator(numToKeepStr: '10'))
  }
  stages {
    stage('Checkout') {
      steps {
        // Si tu repo es privado, añade: credentialsId: 'github-creds'
        git branch: 'master', url: 'https://github.com/leo0370/myconstruccion.git'
      }
    }
    stage('Build WAR') {
      steps {
        bat 'mvn -B -DskipTests clean package'
      }
    }
    stage('Archive WAR') {
      steps {
        archiveArtifacts artifacts: 'target/*.war', fingerprint: true
      }
    }
  }
}
