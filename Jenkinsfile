properties([
    parameters([
        string(
            defaultValue: 'dev',
            name: 'Environment'
        ),
        choice(
            choices: ['plan', 'apply', 'destroy'],
            name: 'Terraform_Action'
        )])
])
pipeline {
    agent any
    options {
        timestamps()
        timeout(time: 1, unit: 'HOURS')
    }
    stages {
        stage('Preparing') {
            steps {
                sh 'echo Preparing'
                sh 'terraform version'
                sh 'aws --version'
            }
        }
        stage('Git Pulling') {
            steps {
                git branch: 'development',
                    url: 'https://github.com/ojomagwu1738-rgb/EKS-Terraform-GitHub-Actions1.git'
            }
        }
        stage('Init') {
            steps {
                withAWS(credentials: 'aws-creds', region: 'eu-north-1') {
                    sh 'terraform -chdir=terraform/ init -input=false -reconfigure'
                }
            }
        }
        stage('Validate') {
            steps {
                withAWS(credentials: 'aws-creds', region: 'eu-north-1') {
                    sh 'terraform -chdir=terraform/ validate'
                }
            }
        }
        stage('Action') {
            steps {
                withAWS(credentials: 'aws-creds', region: 'eu-north-1') {
                    script {
                        if (params.Terraform_Action == 'plan') {
                            sh "terraform -chdir=terraform/ plan -input=false -var-file=${params.Environment}.tfvars"
                        } else if (params.Terraform_Action == 'apply') {
                            sh "terraform -chdir=terraform/ apply -input=false -var-file=${params.Environment}.tfvars -auto-approve"
                        } else if (params.Terraform_Action == 'destroy') {
                            sh "terraform -chdir=terraform/ destroy -input=false -var-file=${params.Environment}.tfvars -auto-approve"
                        } else {
                            error "Invalid value for Terraform_Action: ${params.Terraform_Action}"
                        }
                    }
                }
            }
        }
    }
}
