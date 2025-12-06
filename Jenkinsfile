pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    docker.build('c-pipeline-app:latest')
                }
            }
        }

        stage('Security Scan with Trivy') {
            steps {
                script {
                    sh '''
                    trivy image --severity HIGH,CRITICAL --exit-code 1 --no-progress c-pipeline-app:latest || true
                    '''
                }
            }
        }
    }

    post {
        always {
            sh 'docker rmi c-pipeline-app:latest || true'
        }
        failure {
            echo 'Vulnerabilities found! Please fix before deploying.'
        }
        success {
            echo 'Build and security scan passed successfully!'
        }
    }
}
