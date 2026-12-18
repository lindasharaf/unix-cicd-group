pipeline {
    agent any

    // Check GitHub every minute; build automatically when there is a new commit
    triggers {
        pollSCM('* * * * *')
    }

    stages {
        stage('Build') {
            steps {
                sh 'npm ci'
                sh 'npm run build'
            }
        }

        stage('Test') {
            steps {
                sh 'npm test'
            }
        }

        stage('Deploy') {
            steps {
                // Remove the old containers, then build and start the new version
                sh 'docker compose -p restaurant down -v || true'
                sh 'docker compose -p restaurant up -d --build'
            }
        }

        stage('Verify') {
            steps {
                // Wait up to 2 minutes for the app to answer
                sh '''
                    for i in $(seq 1 24); do
                        if curl -fs http://localhost/api/health; then
                            echo ""
                            echo "Application is up!"
                            exit 0
                        fi
                        sleep 5
                    done
                    echo "Application did not start"
                    docker compose -p restaurant logs
                    exit 1
                '''
            }
        }
    }

    post {
        success { echo 'Deployed: open http://<server-ip>/ in your browser' }
        failure { echo 'Pipeline failed - check the logs above' }
    }
}
