FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Atualiza sistema e instala pacotes base
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    unzip \
    software-properties-common \
    gnupg \
    lsb-release \
    watch \
    procps \
    python3 \
    python3-pip \
    ca-certificates \
    apt-transport-https

# Atualiza pip
RUN pip3 install --upgrade pip

# Instala bibliotecas Python úteis
RUN pip3 install \
    ansible \
    boto3 \
    awscli

# -----------------------------
# Terraform
# -----------------------------
RUN wget https://releases.hashicorp.com/terraform/1.5.7/terraform_1.5.7_linux_amd64.zip \
    && unzip terraform_1.5.7_linux_amd64.zip \
    && mv terraform /usr/local/bin/ \
    && rm terraform_1.5.7_linux_amd64.zip

# -----------------------------
# AWS CLI v2
# -----------------------------
RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" \
    && unzip awscliv2.zip \
    && ./aws/install \
    && rm -rf aws awscliv2.zip

# -----------------------------
# Azure CLI
# -----------------------------
RUN curl -sL https://aka.ms/InstallAzureCLIDeb | bash

# -----------------------------
# kubectl
# -----------------------------
RUN curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" \
    && install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl \
    && rm kubectl

# Diretório de trabalho
WORKDIR /workspace

# Terminal padrão
CMD ["/bin/bash"]