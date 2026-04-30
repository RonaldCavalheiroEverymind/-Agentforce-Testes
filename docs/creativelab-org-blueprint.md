# CreativeLab - Blueprint de Organizacao da Org

## Objetivo
Organizar a org para a empresa CreativeLab focada em venda de softwares criativos, com catalogo inicial:
- ImageLab (editor de imagem)
- VideoLab (editor de video)
- AniLab (animacao 2D e 3D)

## Modelo de Dados
A modelagem base foi feita no objeto customizado Produto__c, que ja existe na org/projeto.

### Campos usados
- Name: nome comercial do produto
- Categoria__c (Picklist): Imagem, Video, Animacao, Animacao 2D, Animacao 3D
- Descricao_Curta__c (TextArea): resumo comercial do produto

### Campos adicionados localmente para operacao comercial
- SKU__c (Text, unique, external id): identificador de catalogo
- Preco_Base__c (Currency): preco base de referencia
- Tipo_Licenca__c (Picklist): Mensal, Anual, Perpetua

## Dados Iniciais Planejados
- ImageLab
  - Categoria: Imagem
  - SKU: CL-IMG-001
  - Preco Base: 79
  - Tipo Licenca: Mensal
- VideoLab
  - Categoria: Video
  - SKU: CL-VID-001
  - Preco Base: 119
  - Tipo Licenca: Mensal
- AniLab
  - Categoria: Animacao 3D
  - SKU: CL-ANI-001
  - Preco Base: 149
  - Tipo Licenca: Mensal

## Scripts criados
- scripts/apex/setup_creativelab_produtos.apex
  - Seed idempotente usando SKU__c (requer deploy dos novos campos)
- scripts/apex/seed_creativelab_produtos_basico.apex
  - Seed basico usando apenas campos ja existentes

## Comandos para aplicar quando a conexao API normalizar
1) Deploy da modelagem:
   sf project deploy start --target-org deved-agentforce --source-dir force-app/main/default/objects/Produto__c

2) Seed completo:
   sf apex run --target-org deved-agentforce --file scripts/apex/setup_creativelab_produtos.apex

## Proximas evolucoes recomendadas
- Criar fluxo para gerar proposta comercial a partir de Produto__c
- Criar dashboard com pipeline por categoria de produto
- Criar automacao de renovacao para licencas mensais/anual
