pipeline {
    agent any

    environment {
        IMAGE_NAME = "hello-java-app"
        CONTAINER_NAME = "hello-java-container"
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    sh "docker build -t ${IMAGE_NAME} ."
                }
            }
        }

        stage('Stop Old Container') {
            steps {
                script {
                    sh """
                    docker rm -f ${CONTAINER_NAME} || true
                    """
                }
            }
        }

        stage('Run Container') {
            steps {
                script {
                    sh """
                    docker run -d -p 8084:8084 --name ${CONTAINER_NAME} ${IMAGE_NAME}
                    """
                }
            }
        }
    }
}
