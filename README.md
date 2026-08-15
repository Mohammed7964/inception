*This project has been created as part of the 42 curriculum by mel-badd.*

# Inception

## Description
Inception is a System Administration project that aims to broaden knowledge of Docker and containerization. The goal of this project is to set up a small infrastructure composed of different services (NGINX, WordPress + PHP-FPM, and MariaDB) under specific rules. Each service is deployed in its own dedicated, isolated Docker container using a centralized `docker-compose.yml` configuration, rather than pulling ready-made images from DockerHub. 

This project simulates a real-world web infrastructure, demonstrating how to securely and efficiently deploy a LEMP-like stack using container orchestration.

## Project Description & Design Choices
The entire infrastructure is built from scratch using `debian:bookworm` as the penultimate stable base image for performance and stability. The project requires writing custom Dockerfiles for each service to fully understand how the underlying software works. 

### Main Design Choices:
* **Separation of Concerns:** Each container handles a single responsibility (Web Server, Database, Application).
* **TLS Encryption:** NGINX is configured to only accept secure connections via TLSv1.2 and TLSv1.3 on port 443.
* **Automation:** The entire build and deployment process is orchestrated using a single `Makefile`.
* **WP-CLI:** WordPress is installed and configured dynamically using the WordPress Command Line Interface (`wp-cli`) upon container startup.

### Technical Comparisons

#### Virtual Machines vs Docker
A **Virtual Machine (VM)** virtualizes the hardware layer, running a full and heavy Operating System (Guest OS) on top of a Hypervisor. 
**Docker**, on the other hand, virtualizes the OS layer. Containers are simply isolated processes that share the Host OS kernel. This makes Docker significantly more lightweight, faster to boot, and less resource-intensive compared to VMs.

#### Secrets vs Environment Variables
**Environment Variables** are widely used to pass configuration parameters to containers. However, they can be insecure for sensitive data (like passwords) as they can be easily exposed via commands like `docker inspect` or within crash logs.
**Docker Secrets** provide a more secure mechanism. They encrypt sensitive data at rest and only mount them securely in memory (usually under `/run/secrets/`) within the containers that explicitly need them, preventing accidental exposure.

#### Docker Network vs Host Network
A **Host Network** directly attaches the container to the host machine's network stack, removing network isolation. 
A **Docker Network** (like the custom `bridge` network used in this project) creates an isolated, internal network for the containers. This provides security (containers can communicate internally via DNS names, but are hidden from the outside world) and prevents port conflicts on the host machine. NGINX acts as the sole secure gateway between the external world and the internal network.

#### Docker Volumes vs Bind Mounts
**Bind Mounts** link a specific path on the host machine directly into the container. They rely entirely on the host machine's filesystem structure and permissions.
**Docker Volumes** are managed entirely by Docker internally, isolated from the host's core filesystem. They are the preferred mechanism for persistent data. In this project, we use Local Named Volumes configured to specifically map to `/home/mel-badd/data/` to meet the subject's requirements while maintaining Docker's volume management features.

## Instructions

### Prerequisites
1. Ensure Docker and Docker Compose are installed on your machine.
2. Ensure you have the `make` utility installed.
3. Add the required domain name to your `/etc/hosts` file:
   ```bash
   sudo nano /etc/hosts
   # Add the following line:
   127.0.0.1 mel-badd.42.fr