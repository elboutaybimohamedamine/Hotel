pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                echo '1. Recuperation du code depuis GitHub'
                sh 'ls -la'
            }
        }
        stage('Build') {
            steps {
                echo '2. Construction du projet Hotel'
                sh 'ls -la Backend'
                sh 'ls -la Frontend'
            }
        }
        stage('Test') {
            steps {
                echo '3. Test de la reservation'
            }
        }
        stage('Deploy') {
            steps {
                echo '4. Projet pret pour le deploiement'
            }
        }
    }
}
