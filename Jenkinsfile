
pipeline {
  agent any
  environment {
    MAVEN_OPTS = "-Dmaven.test.skip=true"
    JAVA_HOME = tool name: 'JDK11', type: 'jdk'
    MAVEN_HOME = tool name: 'M3', type: 'maven'
    PATH = "${JAVA_HOME}/bin:${MAVEN_HOME}/bin:${env.PATH}"
    ARTIFACTORY_CRED = 'artifactory-creds'
  }
  options { ansiColor('xterm'); timestamps(); buildDiscarder(logRotator(numToKeepStr: '10')) }
  tools { maven 'M3' }
  stages {
    stage('Checkout') {
      steps { git url: 'https://github.com/usuario/myconstruccion-login.git', branch: 'master' }
    }
    stage('Build WAR') {
      steps { sh 'mvn -B -DskipTests clean package' }
      post { success { archiveArtifacts artifacts: 'target/*.war', fingerprint: true } }
    }
    stage('Publish to Artifactory (Plugin)') {
      steps {
        script {
          def server = Artifactory.server('artifactory-server')
          def uploadSpec = """{
            "files": [{
              "pattern": "target/*.war",
              "target": "libs-release-local/myconstruccion-login/"
            }]
          }"""
          withCredentials([usernamePassword(credentialsId: ARTIFACTORY_CRED, usernameVariable: 'ART_USER', passwordVariable: 'ART_PASS')]) {
            server.credentialsId = ARTIFACTORY_CRED
            server.upload spec: uploadSpec
          }
        }
      }
    }
  }
  post {
    always { junit testResults: 'target/surefire-reports/*.xml', allowEmptyResults: true }
    success { echo 'Build & Publish OK ✅' }
    failure { echo 'Build failed ❌' }
  }
}
