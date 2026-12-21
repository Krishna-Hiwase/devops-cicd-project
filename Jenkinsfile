pipeline {

    agent any

    stages {

        stage('Code') {
            steps {
                echo 'Fetching source code'
            }
        }

        stage('System Information') {
            steps {
                sh 'bash scripts/system-info.sh'
            }
        }

        stage('Build') {
            steps {
                sh 'bash scripts/build.sh'
            }
        }

        stage('Test') {
            steps {
                sh 'bash scripts/test.sh'
            }
        }

        stage('Deploy') {
            steps {
                sh 'docker rm -f devops-container || true'
                sh 'docker run -d -p 8080:80 --name devops-container devops-app'
            }
        }
    }

    post {
        success {
            echo 'Deployment Successful!'
        }

        failure {
            echo 'Pipeline Failed!'
        }
    }
}
