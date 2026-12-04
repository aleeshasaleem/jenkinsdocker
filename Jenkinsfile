pipeline {

    agent any

    tools {
        jdk 'JDK17'
        maven 'maven'
    }

    triggers {
        pollSCM('H/2 * * * *')
    }

    stages {

        stage('Checkout Code') {
            steps {
                echo 'Checking out code from GitHub'

                git branch: 'main',
                    url: 'https://github.com/aleeshasaleem/jenkinsdocker.git'
            }
        }

        stage('Check Java and Maven') {
            steps {
                bat 'java -version'
                bat 'mvn -version'
            }
        }

        stage('Docker Check') {
            steps {
                bat '"C:\\Users\\Aleesha\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" --version'

                bat '"C:\\Users\\Aleesha\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" info'
            }
        }

        stage('Docker Image Build') {
            steps {
                bat '"C:\\Users\\Aleesha\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" build -t playwright-test-image .'
            }
        }

        stage('Run Playwright Tests in Docker') {
            steps {
                bat '''
                    if not exist target-docker mkdir target-docker

                    "C:\\Users\\Aleesha\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" run --rm -v "%CD%\\target-docker:/app/target" playwright-test-image
                '''
            }
        }
    }

    post {
        always {
            junit allowEmptyResults: true,
                  testResults: '**/target-docker/surefire-reports/*.xml'

            echo 'Playwright execution completed'
        }

        success {
            echo 'All tests executed successfully!'
        }

        failure {
            echo 'Playwright test execution failed!'
        }
    }
}