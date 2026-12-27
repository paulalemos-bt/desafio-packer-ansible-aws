# Desafio IaC e Infraestrutura Imutável: Packer + Ansible na AWS

Atividade prática aplicando conceitos de Infraestrutura como Código (IaC) e infraestrutura imutável com **HashiCorp Packer** e **Ansible** na **AWS** (`us-east-2`).

## Etapas Executadas
1. **Preparação do ambiente:** Configuração do Ubuntu (WSL 2), instalação do Packer, Ansible e plugins (`amazon` e `ansible`).
2. **Automação com Ansible:** Criação do playbook `apache.yml` para instalar o `apache2`, habilitar o serviço no boot e configurar a página HTML personalizada.
3. **Configuração do Packer:** Criação do arquivo `desafio.pkr.hcl` utilizando o builder `amazon-ebs` na região `us-east-2`, tipo `t3.micro` e AMI base do Ubuntu.
4. **Construção da imagem (AMI):** Execução de `packer init`, `packer validate` e `packer build`, gerando a imagem **`ami-01be0dab214d3c2d6`**.
5. **Provisionamento e validação:** Inicialização de uma instância EC2 a partir da AMI criada, liberação da porta 80 (HTTP) no Security Group e validação da página personalizada no navegador.

## Arquivos do Projeto
* `desafio.pkr.hcl` — Configuração HCL2 do Packer comentada.
* `apache.yml` — Playbook Ansible de instalação e configuração do Apache.
* `evidencias/` — Capturas de tela do build, da AMI, da instância em execução e do acesso HTTP no navegador.
