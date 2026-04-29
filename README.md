# Agentforce DevEd Workspace

Workspace Salesforce DX criado para desenvolvimento com org **Developer Edition**, com foco em Agentforce.

## 1) Conectar na org Developer Edition

Execute no terminal, na raiz do projeto:

```bash
sf org login web --instance-url https://login.salesforce.com --alias deved-agentforce --set-default
```

Validar conexao:

```bash
sf org display --target-org deved-agentforce
```

## 2) Conectar projeto ao GitHub

Este projeto ja esta com Git inicializado e commit inicial feito.

### Criar repositorio no GitHub

Crie um repositorio vazio no GitHub (sem README/.gitignore/licenca), por exemplo:

- `agentforce-deved-workspace`

### Apontar remote e subir branches

Substitua `<SEU_REPO_URL>` pela URL HTTPS ou SSH do repositorio:

```bash
git remote add origin <SEU_REPO_URL>
git push -u origin main
git push -u origin develop
git push -u origin staging
git push -u origin task/template
```

## 3) Estrategia de branches

- `main`: branch estavel
- `develop`: integracao continua de features
- `staging`: validacao pre-producao
- `task/*`: branches de tarefas

Exemplo para nova tarefa:

```bash
git checkout develop
git pull
git checkout -b task/AGF-001-minha-tarefa
```

## 4) Comandos Salesforce uteis

```bash
sf org list
sf project deploy start --target-org deved-agentforce
sf project retrieve start --target-org deved-agentforce
sf apex run test --target-org deved-agentforce --test-level RunLocalTests
```

## 5) Estrutura inicial

- `force-app/`: metadata fonte
- `manifest/package.xml`: manifesto de deploy/retrieve
- `scripts/soql/`: consultas SOQL
- `scripts/apex/`: scripts Apex

