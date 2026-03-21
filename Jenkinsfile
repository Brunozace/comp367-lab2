pipeline {
    agent any

    triggers {
        // Poll SCM every 5 minutes; adjust in Jenkins UI if needed
        pollSCM('H/5 * * * *')
    }

    options {
        skipDefaultCheckout() // we run an explicit checkout stage
        timestamps()
    }

    environment {
        IMAGE_NAME = 'brunozace/comp367-lab2:1.0'
        DOCKERHUB_CREDENTIALS_ID = 'dockerhub' // override in Jenkins if different
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build & Test') {
            steps {
                script {
                    if (isUnix()) {
                        sh 'mvn -B clean verify'
                    } else {
                        bat 'mvn -B clean verify'
                    }
                }
            }
        }

        stage('Archive Artifact') {
            steps {
                archiveArtifacts artifacts: 'target/*.war', fingerprint: true
            }
        }

        stage('Docker Build & Push') {
            steps {
                script {
                    if (isUnix()) {
                        sh "docker version"
                        sh "docker build -t ${IMAGE_NAME} ."
                        withCredentials([usernamePassword(credentialsId: DOCKERHUB_CREDENTIALS_ID, usernameVariable: 'DOCKERHUB_USER', passwordVariable: 'DOCKERHUB_PASS')]) {
                            sh "echo \$DOCKERHUB_PASS | docker login -u \$DOCKERHUB_USER --password-stdin"
                            sh "docker push ${IMAGE_NAME}"
                            sh "docker logout"
                        }
                    } else {
                        bat "docker version"
                        bat "docker build -t ${IMAGE_NAME} ."
                        withCredentials([usernamePassword(credentialsId: DOCKERHUB_CREDENTIALS_ID, usernameVariable: 'DOCKERHUB_USER', passwordVariable: 'DOCKERHUB_PASS')]) {
                            bat "echo %DOCKERHUB_PASS% | docker login -u %DOCKERHUB_USER% --password-stdin"
                            bat "docker push ${IMAGE_NAME}"
                            bat "docker logout"
                        }
                    }
                }
            }
        }
    }

    post {
        always {
            junit allowEmptyResults: true, testResults: 'target/surefire-reports/*.xml'
        }
    }
}
