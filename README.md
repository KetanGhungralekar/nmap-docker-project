# Nmap Port Scanning Lab

A Docker-based lab environment for learning Nmap port scanning techniques and network reconnaissance.

## Overview

This project provides a controlled environment with multiple target services for practicing port scanning with Nmap. It includes an attacker container (Kali Linux) and three target services: web server, database, and FTP server.

## Lab Environment

- **Attacker Container**: Kali Linux with Nmap 7.95
- **Target Services**:
  - Web Server (Apache HTTP) - 172.28.0.2:80
  - Database (MariaDB) - 172.28.0.3:3306
  - FTP Server (vsftpd) - 172.28.0.4:21

## Quick Start

1. **Start the lab environment:**
   ```bash
   docker-compose up -d
   ```

2. **Access the attacker container:**
   ```bash
   docker exec -it attacker bash
   ```

3. **Run automated scans:**
   ```bash
   ./scripts/scan.sh web
   ./scripts/scan.sh db
   ./scripts/scan.sh ftp
   ```


## Scan Types

The lab performs three types of scans on each target:
- Fast discovery scan (`-T4 -F -sV -sC`)
- Full TCP port scan (`-T4 -p- -sV -sC`)
- UDP top ports scan (`-T4 -sU --top-ports 100`)


## Requirements

- Docker
- Docker Compose

