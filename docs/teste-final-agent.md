# Teste Final do Agent Comercial (CreativeLab)

## Pré-requisitos
- Org autenticada com alias: deved-agentforce-refresh
- Deploy das classes/triggers/campos já realizado

## Script de teste E2E
Arquivo: scripts/apex/test_agent_end_to_end.apex

Comando:

sf apex run --target-org deved-agentforce-refresh --api-version 65.0 --file scripts/apex/test_agent_end_to_end.apex

## O que o teste valida
1. Guardrail para fora de escopo (suporte tecnico)
2. Guardrail para mensagem comercial valida
3. Mensagem de saudacao comercial
4. Intake completo com criacao de Lead e roteamento por porte

## Resultado esperado
- Guardrail fora de escopo => foraDeEscopo = true
- Guardrail em escopo => foraDeEscopo = false
- Intake => sucesso = true
- Lead criado com owner de fila (prefixo 00G) e mensagem de roteamento SDR

## Teste manual no Agentforce Builder
1. Criar/abrir um fluxo de conversa para WhatsApp ou Chat Web.
2. Adicionar Action: CreativeLabScopeGuardAction (inicio da conversa).
3. Em caso de fora de escopo, responder e encerrar.
4. Em caso de escopo comercial, seguir com perguntas dos blocos 1 e 2.
5. Chamar Action: CreativeLabLeadIntakeAction com os dados coletados.
6. Exibir mensagem de handover usando o campo filaSdrSugerida retornado.
