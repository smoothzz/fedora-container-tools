FROM fedora:latest

RUN dnf install -y sudo && dnf clean all

RUN useradd -m -G wheel fedora

RUN echo '%wheel ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

USER fedora

WORKDIR /home/fedora

RUN sudo dnf install git curl http vim wget ansible zsh kubectl helm go -y && sudo dnf clean all

CMD ["/bin/zsh"]