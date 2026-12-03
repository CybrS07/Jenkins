pipeline {
    agent { label 'docker' }

    environment {
        GITHUB_REPO = 'CybrS07/Jenkins'   // change to your repo
    }

    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Build') {
            steps { sh 'chmod +x build.sh publish.sh && ./build.sh' }
        }
        stage('Archive') {
            steps { archiveArtifacts artifacts: 'dist/**', fingerprint: true }
        }
        stage('Publish') {
            when { branch 'main' }
            steps {
                // Add a "Secret text" credential in Jenkins with ID github-token
                withCredentials([string(credentialsId: 'github-token', variable: 'GITHUB_TOKEN')]) {
                    sh './publish.sh'
                }
            }
        }
    }

    post {
        success { echo 'Pipeline finished.' }
        failure { echo 'Pipeline failed — check the Build stage log.' }
    }
}
