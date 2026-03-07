# Automated-Cloud-Deployment-Pipeline
Build a fully automated CI/CD pipeline that deploys a containerized web app to the cloud using Terraform, GitHub Actions, and Docker, with basic monitoring and logging.

Developer Push → GitHub
        │
        ▼
GitHub Actions (CI/CD Pipeline)
   │        │
   │        ├── Build Docker Image
   │        ├── Push Image to Container Registry
   │        └── Deploy Infrastructure with Terraform
   │

   
   ▼
Cloud Infrastructure
   │
   ├── VM / Container Service
   ├── Docker Container running Web App
   └── Monitoring + Logs

   
| Tool                              | Purpose                     |
| --------------------------------- | --------------------------- |
| GitHub                            | Code repository             |
| Docker                            | Containerize the app        |
| Terraform                         | Infrastructure provisioning |
| GitHub Actions                    | CI/CD pipeline              |
| Cloud Provider (AWS recommended)  | Hosting                     |
| Prometheus / CloudWatch / Grafana | Monitoring                  |

**Project Folder StructureProject Folder Structure**



Automated-Cloud-Deployment-Pipeline

│
├── app
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
│


├── terraform
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│


├── .github
│   └── workflows
│       └── deploy.yml
│


├── monitoring
│   └── prometheus.yml
│
└── README.md

   
