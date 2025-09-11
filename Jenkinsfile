pipeline {
  agent any
  tools {
    jdk 'JDK21'        
    maven 'M3'
  }
  environment {
    ARTIFACTORY_CRED = 'artifactory-creds'
  }
  stages {
    stage('Checkout') {
      steps {
        git branch: 'master', url: 'https://github.com/leo0370/myconstruccion.git'
      }
    }
    stage('Build WAR') {
      steps {
        bat 'mvn -B -DskipTests clean package'
      }
    }
    stage('Archive') {
      steps {
        archiveArtifacts artifacts: 'target/*.war', fingerprint: true
      }
    }
    stage('Publish to Artifactory') {
      steps {
        script {
          def server = Artifactory.server('artifactory-server')
          def uploadSpec = """{
            "files": [{
              "pattern": "target/*.war",
              "target": "libs-release-local/myconstruccion-login/"
            }]
          }"""
          withCredentials([usernamePassword(credentialsId: ARTIFACTORY_CRED,
                                           usernameVariable: 'ART_USER', passwordVariable: 'ART_PASS')]) {
            server.credentialsId = ARTIFACTORY_CRED
            server.upload spec: uploadSpec
          }
        }
      }
    }
  }
}
