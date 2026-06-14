inception of thing Project


┌─────────────────────────────────────────────┐
│                  TON PC                     │
│                                             │
│  PART 1 ─ Vagrant + K3s                     │
│  ┌──────────────┐    ┌──────────────────┐   │
│  │  yberrimS    │    │   yberrimSW      │   │
│  │  (Master)    │◄──►│   (Worker)       │   │
│  │  K3s Server  │    │   K3s Agent      │   │
│  │  .56.110     │    │   .56.111        │   │
│  └──────────────┘    └──────────────────┘   │
│                                             │
│  PART 2 ─ K3s + 3 Apps                      │
│  ┌──────────────────────────────────────┐   │
│  │  yberrimS (.56.110)                  │   │
│  │  ┌────────┐ ┌────────┐ ┌─────────┐   │   │
│  │  │ App 1  │ │ App 2  │ │  App 3  │   │   │
│  │  │        │ │x3 rep. │ │(défaut) │   │   │
│  │  └────────┘ └────────┘ └─────────┘   │   │
│  │         ↑ Ingress (routage HTTP)     │   │
│  └──────────────────────────────────────┘   │
│                                             │
│  PART 3 ─ K3d + Argo CD                     │
│  ┌──────────────────────────────────────┐   │
│  │  Docker → K3d cluster                │   │
│  │  ┌─────────┐    ┌────────────────┐   │   │
│  │  │ Argo CD │◄───│ GitHub repo    │   │   │
│  │  │(argocd) │    │ deployment.yaml│   │   │
│  │  └────┬────┘    └────────────────┘   │   │
│  │       │ déploie automatiquement      │   │
│  │  ┌────▼────┐                         │   │
│  │  │  App    │ namespace: dev          │   │
│  │  └─────────┘                         │   │
│  └──────────────────────────────────────┘   │
└─────────────────────────────────────────────┘


resume du vagrantfile

Vagrant.configure            ← ouvre la config
  │
  ├── box = ubuntu           ← OS pour tout le monde
  ├── provision shell        ← apt-get pour tout le monde
  │
  ├── define "yberrimS"      ← Machine 1
  │     ├── hostname
  │     ├── IP .110
  │     ├── RAM 1024
  │     ├── copie clés SSH
  │     └── installS.sh      ← K3s Server
  │
  └── define "yberrimSW"     ← Machine 2
        ├── hostname
        ├── IP .111
        ├── RAM 512
        ├── copie clés SSH
        └── installSW.sh     ← K3s Worker