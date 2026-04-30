System.debug('=== TESTE E2E AGENTE COMERCIAL CREATIVELAB ===');

// 1) Guardrail fora de escopo
CreativeLabScopeGuardAction.Request guardOutReq = new CreativeLabScopeGuardAction.Request();
guardOutReq.mensagemLead = 'Estou com erro no AniLab e preciso suporte tecnico urgente';
List<CreativeLabScopeGuardAction.Response> guardOutResp =
    CreativeLabScopeGuardAction.evaluate(new List<CreativeLabScopeGuardAction.Request>{ guardOutReq });
System.debug('Guardrail fora de escopo: ' + JSON.serialize(guardOutResp));

// 2) Guardrail em escopo
CreativeLabScopeGuardAction.Request guardInReq = new CreativeLabScopeGuardAction.Request();
guardInReq.mensagemLead = 'Quero contratar o VideoLab para minha equipe';
List<CreativeLabScopeGuardAction.Response> guardInResp =
    CreativeLabScopeGuardAction.evaluate(new List<CreativeLabScopeGuardAction.Request>{ guardInReq });
System.debug('Guardrail em escopo: ' + JSON.serialize(guardInResp));

// 3) Mensagem de saudacao
CreativeLabConversationStepAction.Request stepReq = new CreativeLabConversationStepAction.Request();
stepReq.etapa = 'saudacao';
List<CreativeLabConversationStepAction.Response> stepResp =
    CreativeLabConversationStepAction.getMessage(new List<CreativeLabConversationStepAction.Request>{ stepReq });
System.debug('Mensagem saudacao: ' + JSON.serialize(stepResp));

// 4) Intake comercial completo (lead novo)
String sufixo = String.valueOf(Datetime.now().getTime());
CreativeLabLeadIntakeAction.Request intakeReq = new CreativeLabLeadIntakeAction.Request();
intakeReq.nomeContato = 'Teste Agent ' + sufixo;
intakeReq.nomeEmpresa = 'CreativeLab Prospect ' + sufixo;
intakeReq.cnpj = '04252011000110';
intakeReq.emailCorporativo = 'compras+' + sufixo + '@empresa.com.br';
intakeReq.whatsappContato = '11987654321';
intakeReq.faixaFuncionarios = '250+';
intakeReq.setorAtuacao = 'Tecnologia';
intakeReq.estadoSede = 'SP';
intakeReq.produtoInteresse = 'AniLab';
intakeReq.canalOrigem = 'WhatsApp';

List<CreativeLabLeadIntakeAction.Response> intakeResp =
    CreativeLabLeadIntakeAction.intake(new List<CreativeLabLeadIntakeAction.Request>{ intakeReq });
System.debug('Intake response: ' + JSON.serialize(intakeResp));

if (!intakeResp.isEmpty() && intakeResp[0].sucesso == true) {
    Lead l = [SELECT Id, OwnerId, Company, Status FROM Lead WHERE Id = :intakeResp[0].leadId LIMIT 1];
    System.debug('Lead criado e roteado: ' + JSON.serialize(l));
} else {
    System.debug('Falha no intake E2E.');
}
