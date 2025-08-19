FROM kalilinux/kali-rolling

# Installer les outils nécessaires
RUN apt-get update && \
    apt-get install -y kali-linux-default openssh-server iputils-ping iputils-tracepath iputils-clockdiff iputils-arping sudo && \
    rm -rf /var/lib/apt/lists/*


# Création de l'utilisateur kali avec mot de passe kali et configuration SSH
RUN useradd -m -s /bin/bash kali \
    && echo 'kali:kali' | chpasswd \
    && usermod -aG sudo kali \
    && sed -i 's/^#*PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && sed -i 's/^#*PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config \
    && service ssh start

# Exposer les ports nécessaires
EXPOSE 22 80 443

# Commande de démarrage : lance le SSH puis un shell interactif
CMD service ssh start && echo "Kali prêt à l'emploi ! Utilisateur : kali/kali (SSH sur port 2222)" && bash
