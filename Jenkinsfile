pipeline {
  agent any

  environment {
    IMAGE_NAME = "ci-flask-app"
    IMAGE_TAG  = "${BUILD_NUMBER}"
  }

  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build Image') {
      steps {
        sh '''
          set -e
          docker build -t ${IMAGE_NAME}:${IMAGE_TAG} .
        '''
      }
    }

    stage('Smoke Test') {
      steps {
        sh '''
          set -e
          CONTAINER=ci-test-${BUILD_NUMBER}

          docker run -d --rm --name $CONTAINER -p 18080:8080 ${IMAGE_NAME}:${IMAGE_TAG}
          sleep 3

          curl -f http://localhost:18080/health

          docker stop $CONTAINER
        '''
      }
    }
  }
}
