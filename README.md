# Personal Homelab & Interactive 3D Portfolio

![Portfolio](https://img.shields.io/badge/Portfolio-V5.1-orange)
![Docker](https://img.shields.io/badge/Docker-Containerised-2496ED?logo=docker&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-2088FF?logo=githubactions&logoColor=white)
![Three.js](https://img.shields.io/badge/Three.js-3D%20Experience-black?logo=threedotjs)
![Nginx](https://img.shields.io/badge/Nginx-Web%20Server-009639?logo=nginx&logoColor=white)
![Cloudflare](https://img.shields.io/badge/Cloudflare-Tunnel-F38020?logo=cloudflare&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-Server-E95420?logo=ubuntu&logoColor=white)

## Live Portfolio

**Website:** [www.tototio.com](https://www.tototio.com)

An interactive 3D engineering world inspired by Bruno Simon's creative portfolio concept, where visitors can drive around a virtual environment to explore my professional background, technical skills, certifications, education and personal projects.

---

## Overview

This project began as a personal initiative to host my own portfolio website and gain practical experience in IT infrastructure, networking, cloud computing and DevOps.

Rather than relying on third-party hosting platforms, I built and maintained my own homelab environment to better understand how applications are deployed, monitored, secured and maintained.

Throughout my cloud and DevOps training, I used this environment to reinforce concepts through hands-on implementation, troubleshooting and continuous improvement.

The project has since evolved from a traditional Flask and MySQL application into an interactive 3D portfolio built with Three.js and hosted entirely on my personal homelab.

---

## Project Objectives

* Build and maintain a self-hosted portfolio website
* Develop practical IT infrastructure skills
* Understand containerisation and application deployment
* Implement automated CI/CD workflows
* Gain experience in networking and secure remote access
* Build infrastructure monitoring and observability capabilities
* Practise Git-based development workflows
* Improve troubleshooting and system administration skills
* Apply technical concepts learned through formal training and self-study

---

## Interactive 3D Portfolio

The portfolio is designed as a virtual engineering world rather than a conventional scrolling website.

Visitors can control a vehicle and explore different locations representing various aspects of my professional and technical journey.

### Features

* Interactive low-poly 3D environment
* Vehicle-based navigation
* Eight explorable portfolio locations
* Desktop keyboard controls
* Mobile touch controls
* Quick portfolio navigation
* Location-based content interaction
* Automatic content panel dismissal
* Responsive interface
* Automatic graphics optimisation
* Self-hosted deployment

### Controls

| Control | Action |
|---|---|
| W / Up Arrow | Accelerate |
| S / Down Arrow | Reverse |
| A / Left Arrow | Turn left |
| D / Right Arrow | Turn right |
| E | Explore nearby location |
| Mobile directional buttons | Drive vehicle |
| Reset Vehicle | Return vehicle to starting position |

Visitors who prefer conventional navigation can access the Quick Portfolio menu directly.

---

## Current Technology Stack

### Frontend

* Three.js
* JavaScript
* HTML5
* CSS3
* WebGL

### Web Server

* Nginx

### Operating System

* Ubuntu Server
* Linux

### Containerisation

* Docker
* Docker Compose
* Multi-stage Docker builds
* Container health checks
* Docker bridge networking

### CI/CD and Version Control

* Git
* GitHub
* GitHub Actions
* Self-hosted GitHub Actions runner

### Networking and Remote Access

* Cloudflare Tunnel
* DNS management
* HTTPS
* Reverse proxy
* Docker networking

### Monitoring and Observability

* Prometheus
* Grafana
* Node Exporter
* cAdvisor
* Alertmanager
* Dozzle
* Homepage Dashboard

### Self-hosted Services

* Interactive 3D portfolio
* Nextcloud
* Infrastructure monitoring
* Container monitoring
* Centralised service dashboard

---

## Solution Architecture

### Application Delivery

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Self-hosted Runner]
    D --> E[Docker Image Build]
    E --> F[Docker Compose Deployment]
    F --> G[Nginx Container]
    G --> H[Three.js Portfolio]
    F --> I[Health Check]
```

### Public Website Access

```mermaid
flowchart TD
    A[Website Visitor] --> B[www.tototio.com]
    B --> C[Cloudflare DNS and HTTPS]
    C --> D[Cloudflare Tunnel]
    D --> E[Nginx Container]
    E --> F[Interactive 3D Portfolio]
```

### Infrastructure Monitoring

```mermaid
flowchart TD
    A[Ubuntu Server] --> B[Node Exporter]
    C[Docker Containers] --> D[cAdvisor]
    B --> E[Prometheus]
    D --> E
    E --> F[Grafana]
    E --> G[Alertmanager]
    C --> H[Dozzle]
```

---

## Automated Deployment Workflow

The portfolio uses a self-hosted GitHub Actions runner installed on the homelab server.

When changes are pushed to the main branch, the deployment workflow automatically performs the following operations:

1. Fetch the latest source code from GitHub.
2. Synchronise the local repository.
3. Build the updated Docker image.
4. Deploy the updated Nginx container.
5. Wait for the container to become healthy.
6. Verify the website health endpoint.

The deployment process updates the portfolio container independently without restarting unrelated homelab services.

---

## Containerised Deployment

The portfolio is packaged using a multi-stage Docker build.

Three.js dependencies are obtained during the build stage and copied into the final Nginx image together with the website files.

This approach removes the need for a running Node.js application server, Flask backend or database.

The production container serves the website and its required JavaScript dependencies directly.

### Deployment Features

* Lightweight static website hosting
* Versioned application image
* Locally hosted Three.js dependencies
* Automatic container restart policy
* HTTP health endpoint
* Automated deployment verification
* Dedicated Docker network

---

## Networking and Security

Cloudflare Tunnel provides public access to the portfolio without requiring inbound port forwarding on the home router.

The networking configuration includes:

* Custom domain and DNS management
* HTTPS access through Cloudflare
* Outbound tunnel connectivity
* Dedicated Docker bridge network
* Nginx HTTP security headers
* Environment-based tunnel credentials
* Git exclusions for sensitive configuration files
* Docker build context exclusions

Sensitive credentials and self-hosted runner configuration files are excluded from the source code repository.

---

## Infrastructure Monitoring

The homelab includes a dedicated monitoring stack to provide visibility into server and container performance.

| Tool | Purpose |
|---|---|
| Prometheus | Metrics collection |
| Grafana | Monitoring dashboards and visualisation |
| Node Exporter | Server resource metrics |
| cAdvisor | Container resource metrics |
| Alertmanager | Infrastructure alert management |
| Dozzle | Real-time container log viewing |
| Homepage | Centralised service dashboard |

The monitoring environment provides practical exposure to infrastructure health, resource utilisation, container performance and operational troubleshooting.

---

## Project Evolution

| Stage | Description |
|---|---|
| Initial Platform | Traditional Flask and MySQL portfolio |
| Infrastructure Development | Docker, Nginx and Cloudflare Tunnel |
| CI/CD Development | GitHub Actions and Azure DevOps pipeline experimentation |
| Kubernetes Exploration | Application deployment experiments using k3s |
| V3 | Interactive 3D portfolio with personalised content |
| V3.1 | Portfolio content refinement |
| V4 | Production performance optimisation |
| V4.2 | Improved navigation and location-based interaction |
| V5 | Docker deployment and GitHub Actions integration |
| V5.1 | Mobile touch control and usability improvements |

The original Flask, MySQL, Kubernetes and Azure DevOps deployment configurations are no longer required by the current portfolio architecture.

These technologies remain part of my previous hands-on learning experience.

---

## Repository Structure

```text
portfolio-site/
├── .github/
│   └── workflows/
│       └── deploy.yml
├── site/
│   └── index.html
├── .dockerignore
├── .gitignore
├── docker-compose.yml
├── Dockerfile
├── nginx.conf
└── README.md
```

Local environment files and self-hosted runner files are maintained separately from the tracked source code.

---

## Key Learning Outcomes

Through this project, I gained practical experience in:

### IT Infrastructure

* Linux server administration
* Self-hosted application management
* Infrastructure resource monitoring
* Service configuration
* System troubleshooting

### Networking

* DNS configuration
* HTTP and HTTPS connectivity
* Reverse proxy concepts
* Docker bridge networking
* Secure tunnel connectivity
* Application connectivity troubleshooting

### DevOps

* Git workflows and source control
* CI/CD pipeline automation
* Docker image management
* Container lifecycle management
* Automated deployment verification
* Application health checks
* Deployment troubleshooting

### Monitoring and Observability

* Infrastructure metrics collection
* Container performance monitoring
* Dashboard configuration
* Alert rule configuration
* Container log analysis

### Previous Technical Exploration

* Flask application development
* MySQL database integration
* Azure DevOps Pipelines
* Self-hosted Azure DevOps agents
* Kubernetes fundamentals using k3s

---

## Continuous Improvement

This project continues to serve as a practical learning environment for developing my technical knowledge and hands-on experience.

Areas of interest include:

* Network engineering
* Infrastructure automation
* Linux system administration
* Network and infrastructure security
* Container security
* Application performance optimisation
* Infrastructure troubleshooting

---

## Project Status

**Current Version:** V5.1

**Deployment:** Self-hosted

**Environment:** Personal Homelab

**CI/CD:** GitHub Actions

**Website:** [www.tototio.com](https://www.tototio.com)

---

## Disclaimer

This homelab is a personal learning environment and portfolio project rather than an enterprise production platform.

It was created to support continuous learning, technical experimentation and practical application of concepts learned through formal education, professional training and self-study.

The project reflects my ongoing interest in networking, IT infrastructure, cloud computing and modern application delivery.
