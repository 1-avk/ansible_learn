# JFrog Artifactory Enterprise (RHEL 8) - Ansible

This repository installs and configures **JFrog Artifactory Pro (RPM)** on **RHEL 8** using reusable, idempotent Ansible roles.

## What it does
- OS baseline (packages, limits, optional firewalld)
- Install Artifactory Pro RPM pinned to a specific version (default: **7.125.9**)
- Configure `system.yaml` (external DB recommended for production)
- Optional NGINX TLS reverse proxy (443 -> Artifactory router port 8082)
- Post-install reachability checks + basic API ping validation

## Prerequisites
- Ansible 2.15+ (recommended)
- SSH access + sudo to target hosts
- PostgreSQL available (for production)
- TLS certs available on host (if `nginx_enable: true`)

## Install collections
```bash
ansible-galaxy collection install -r collections/requirements.yml
```

## Configure inventory
Update:
- `inventories/<env>/hosts.yml`
- `inventories/<env>/group_vars/all.yml`
- `inventories/<env>/group_vars/vault.yml` (encrypt with ansible-vault)

Encrypt vault:
```bash
ansible-vault encrypt inventories/dev/group_vars/vault.yml
```

## Run (dev)
```bash
ansible-playbook -i inventories/dev/hosts.yml playbooks/site.yml --ask-vault-pass
```

## Notes / Extensions
- This is a clean baseline that’s safe to extend for **HA**, **shared filestore**, and **SSO** once your enterprise choices are finalized.
- Add dedicated roles like `artifactory_filestore` and `artifactory_sso` when ready.
