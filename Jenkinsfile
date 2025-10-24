// Ganti ini dengan DockerHub ID lu
def dockerHubUser = "ketopraksx" 
def dockerImageName = "demo-app"
def helmReleaseName = "demo-app-release" // Nama rilis Helm di K8s
def chartPath = "demo-chart" // Nama folder chart Helm lu
def kubeConfigCred = "kubeconfig-minikube" // Nama credential Kubeconfig di Jenkins
def dockerHubCred = "dockerhub-creds" // Nama credential DockerHub di Jenkins

pipeline {
    agent any

    stages {
        stage('1. Git Checkout') {
            steps {
                echo 'Checking out code...'
                checkout scm
            }
        }

        stage('2. Build Docker Image') {
            steps {
                echo 'Building Docker image...'
                script {
                    // Pakai 'docker.build' dari plugin Docker Pipeline
                    // 'latest' tag akan otomatis ditambah
                    docker.build("${dockerHubUser}/${dockerImageName}", ".")
                }
            }
        }

        stage('3. Push to DockerHub') {
            steps {
                echo 'Logging in and pushing image...'
                script {
                    // Pakai credential 'dockerhub-creds'
                    docker.withRegistry('https://registry.hub.docker.com', dockerHubCred) {
                        docker.image("${dockerHubUser}/${dockerImageName}:latest").push()
                    }
                }
            }
        }

        stage('4. Deploy to Minikube with Helm') {
            steps {
                echo 'Deploying to Kubernetes using Helm...'
                // Pastiin Helm udah keinstall di agent Jenkins
                // Kita pakai 'kubeconfig-minikube'
                withKubeConfig([credentialsId: kubeConfigCred]) {
                    // 'helm upgrade --install'
                    // Ini bakal 'install' kalo belum ada, atau 'upgrade' kalo udah ada
                    // Jadi aman dijalanin berkali-kali
                    sh """
                    helm upgrade --install ${helmReleaseName} ${chartPath} \
                         --set image.repository=${dockerHubUser}/${dockerImageName} \
                         --set image.tag=latest \
                         --wait
                    """
                    sh "kubectl get pods"
                }
            }
        }
    }

    post {
        success {
            echo 'Pipeline finished successfully!'
        }
        failure {
            echo 'Pipeline failed.'
        }
    }
}