# DevOps (Docker)

Este repositório fornece um ambiente DevOps isolado em Docker contendo
ferramentas utilizadas para automação de infraestrutura, interação com
provedores de cloud e gerenciamento de clusters.

O objetivo é centralizar as dependências necessárias em um container,
evitando instalar múltiplas ferramentas diretamente no sistema
operacional.

## Stack do Ambiente

Ferramentas incluídas:

-   **Git** --- Controle de versão\
-   **Terraform** --- Infraestrutura como código\
-   **AWS CLI** --- Gerenciamento de recursos AWS\
-   **Azure CLI** --- Gerenciamento de recursos Azure\
-   **kubectl** --- Gerenciamento de clusters Kubernetes\
-   **Ansible** --- Automação de configuração e provisionamento\
-   **Python 3** --- Execução de scripts\
-   **pip** --- Gerenciamento de pacotes Python\
-   **boto3** --- SDK Python para AWS\
-   **curl** --- Transferência de dados via terminal\
-   **wget** --- Download de arquivos\
-   **unzip** --- Extração de arquivos\
-   **watch** --- Execução periódica de comandos para monitoramento

## Dockerfile

``` dockerfile
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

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

RUN pip3 install --upgrade pip

RUN pip3 install \
    ansible \
    boto3 \
    awscli

RUN wget https://releases.hashicorp.com/terraform/1.5.7/terraform_1.5.7_linux_amd64.zip \
    && unzip terraform_1.5.7_linux_amd64.zip \
    && mv terraform /usr/local/bin/ \
    && rm terraform_1.5.7_linux_amd64.zip

RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" \
    && unzip awscliv2.zip \
    && ./aws/install \
    && rm -rf aws awscliv2.zip

RUN curl -sL https://aka.ms/InstallAzureCLIDeb | bash

RUN curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" \
    && install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl \
    && rm kubectl

WORKDIR /workspace

CMD ["/bin/bash"]
```

## Construção da Imagem

``` bash
docker build -t devops-env .
```

## Execução do Container

``` bash
docker run -it -v $(pwd):/workspace devops-env
```

## Verificação das Ferramentas

``` bash
terraform version
aws --version
az version
kubectl version --client
ansible --version
python3 --version
pip3 --version
```

## Exemplos de Uso

Configurar AWS CLI:

``` bash
aws configure
```

Terraform:

``` bash
terraform init
terraform plan
terraform apply
```

Kubernetes:

``` bash
kubectl get pods
```

Monitoramento de comandos:

``` bash
watch kubectl get pods
```

## Observações

Este ambiente foi criado para estudo e execução de laboratórios DevOps,
permitindo testar ferramentas de automação e cloud em um container
isolado e reproduzível.
