# Flow Blueprint - Agente Comercial CreativeLab

## Objetivo
Configurar no Flow Builder/Agentforce uma jornada comercial para WhatsApp e Chat Web que:
- faça saudacao personalizada
- valide escopo da demanda
- colete qualificacao obrigatoria
- crie/roteie Lead automaticamente para fila SDR por porte

## Acoes invocaveis prontas
- CreativeLabScopeGuardAction.evaluate
- CreativeLabConversationStepAction.getMessage
- CreativeLabLeadIntakeAction.intake

## Desenho recomendado do Flow
Tipo: Screen Flow (ou Agent Action Flow) + entrada por Messaging

### Bloco A - Entrada e guardrail
1. Action: CreativeLabConversationStepAction (etapa = saudacao)
2. Capturar mensagem inicial do lead
3. Action: CreativeLabScopeGuardAction
4. Decision: foraDeEscopo?
   - Sim: mostrar resposta de fora de escopo e encerrar
   - Nao: seguir para qualificacao

### Bloco B - Qualificacao obrigatoria
5. Action: CreativeLabConversationStepAction (etapa = bloco1)
6. Coletar:
   - Nome contato
   - Nome empresa
   - CNPJ
   - Email corporativo
   - WhatsApp contato
7. Action: CreativeLabConversationStepAction (etapa = bloco2)
8. Coletar:
   - Faixa funcionarios (1-10, 11-50, 51-250, 250+)
   - Setor atuacao (Varejo, Tecnologia, Saude, Financeiro, Servicos, Outro)
   - Estado sede (UF)
9. Action: CreativeLabConversationStepAction (etapa = produto)
10. Coletar produto interesse (ImageLab, VideoLab, AniLab)

### Bloco C - Intake e handover
11. Action: CreativeLabLeadIntakeAction
    - mapear todas as variaveis coletadas
    - canalOrigem = WhatsApp ou Chat Web
12. Decision: sucesso?
    - Sim: mostrar mensagem de handover + fila sugerida
    - Nao: mostrar erro amigavel e orientar nova tentativa

## Campos de Lead preenchidos na jornada
- Canal_Origem_Comercial__c
- CNPJ__c
- Email
- WhatsApp_Contato__c
- Faixa_Funcionarios__c
- Setor_Atuacao__c
- Estado_Sede__c
- ProductInterest__c
- Fila_SDR_Sugerida__c
- Status_Handover_Comercial__c
- Data_Roteamento_Comercial__c
- Contexto_Qualificacao__c
- Resumo_Necessidade__c

## Regras de escopo
Se a mensagem indicar:
- pos-venda
- suporte tecnico
- abertura de chamado

Encerrar fluxo comercial com mensagem de redirecionamento.

## Resultado esperado
- Lead criado automaticamente
- Valido para comercial
- Atribuido via Assignment Rule para fila SDR por porte
- Contexto completo salvo antes do SDR assumir
