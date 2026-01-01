# Utiliser Ubuntu 22.04 comme base
FROM ubuntu:22.04

# Installer les dépendances nécessaires
RUN apt-get update && \
    apt-get install -y curl git unzip openssh-client openssh-server bash && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Exécuter le script Ubuntu123 depuis GitHub
RUN bash -c "curl -Ls https://github.com/Snhvn/Ubuntu123/raw/refs/heads/main/install.sh | bash"

# Installer tmate
RUN apt-get update && \
    apt-get install -y tmate && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Définir le répertoire de travail
WORKDIR /workspace

# Exposer le port SSH pour tmate
EXPOSE 2222

# Démarrer tmate automatiquement sur le port 2222
CMD ["tmate", "-F", "-S", "/tmp/tmate.sock", "new-session", "-p", "2222"]
