# Prerequisites

## Minimum Lab Requirements

### Master
- 2 CPU
- 4 GB RAM
- Ubuntu Server
- Static IP recommended

### Workers
- 2 CPU
- 2 GB RAM minimum
- Ubuntu Server
- Static IP recommended

## Required Network Access

Nodes should be able to reach each other.

Check connectivity:

```bash
ping master
ping worker01
ping worker02
```

## Hostname Examples

```bash
sudo hostnamectl set-hostname master
sudo hostnamectl set-hostname worker01
sudo hostnamectl set-hostname worker02
```

## Hosts File Example

Edit:

```bash
sudo nano /etc/hosts
```

Example:

```text
192.168.223.128 master
192.168.223.129 worker01
192.168.223.130 worker02
```
