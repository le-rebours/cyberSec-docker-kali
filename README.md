# Kali Docker

Kali Linux is an open-source, Debian-based Linux distribution geared towards various information security tasks, such as Penetration Testing, Security Research, Computer Forensics and Reverse Engineering.

[https://www.kali.org](https://www.kali.org)

## Build image 

```bash
docker compose build --no-cache
```

## Execute image

```bash
docker compose up -d
```

## Execute command

```bash
docker compose exec kali nmap -sS -sV 192.168.1.1
```

## Down image

```bash
docker compose down
```
