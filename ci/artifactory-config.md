# Guía rápida Artifactory + Jenkins
1) Instala Artifactory OSS (URL típica: http://localhost:8081/artifactory) y crea repo `libs-release-local`.
2) En Jenkins: instala plugins Pipeline, Maven, JFrog Artifactory. Configura herramientas `JDK11` y `M3`.
3) Crea credencial `artifactory-creds` y servidor `artifactory-server`.
4) Pipeline: el Jenkinsfile publicará `target/*.war` en `libs-release-local/myconstruccion-login/`.
