# Define os plugins necessários para construir a imagem na AWS.
packer {
  required_plugins {
    # Plugin oficial para criar AMIs na AWS usando instâncias EBS.
    amazon = {
      version = ">= 1.2.8"
      source  = "github.com/hashicorp/amazon"
    }
    # Plugin oficial para executar playbooks Ansible diretamente da máquina local.
    ansible = {
      version = ">= 1.1.0"
      source  = "github.com/hashicorp/ansible"
    }
  }
}

# Define a origem e os parâmetros da imagem (AMI) que será construída na AWS.
source "amazon-ebs" "ubuntu" {
  # Nome da nova AMI que aparecerá no console da AWS (com timestamp para ser único).
  ami_name      = "desafio-apache-packer-{{timestamp}}"

  # Região onde a imagem será criada.
  region        = "us-east-2"

  # Tipo de instância temporária usada durante a construção (elegível ao Free Tier).
  instance_type = "t3.micro"

  # AMI base do Ubuntu em us-east-2.
  source_ami    = "ami-053b54f31797c620c"

  # Usuário padrão do Ubuntu na AWS para conexão SSH.
  ssh_username  = "ubuntu"

  # Tags para identificar a imagem no console da AWS.
  tags = {
    Name        = "Desafio-Packer-Ansible-Apache"
    Environment = "DevOps-Lab"
    CreatedBy   = "Packer"
  }
}

# Define o processo de construção (build) da imagem.
build {
  name    = "desafio-apache-aws"
  sources = ["source.amazon-ebs.ubuntu"]

  # Provisioner Shell: aguarda a inicialização e garante que o Python esteja pronto.
  provisioner "shell" {
    inline = [
      "echo 'Aguardando o cloud-init finalizar...'",
      "cloud-init status --wait || true",
      "sudo apt-get update -y",
      "sudo apt-get install -y python3"
    ]
  }

  # Provisioner Ansible: executa o playbook apache.yml na instância temporária.
  provisioner "ansible" {
    playbook_file = "./apache.yml"
    user          = "ubuntu"
  }
}
