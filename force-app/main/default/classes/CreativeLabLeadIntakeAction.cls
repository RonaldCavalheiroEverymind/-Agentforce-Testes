public with sharing class CreativeLabLeadIntakeAction {
    public class Request {
        @InvocableVariable(required=true)
        public String nomeContato;
        @InvocableVariable(required=true)
        public String nomeEmpresa;
        @InvocableVariable(required=true)
        public String cnpj;
        @InvocableVariable(required=true)
        public String emailCorporativo;
        @InvocableVariable(required=true)
        public String whatsappContato;
        @InvocableVariable(required=true)
        public String faixaFuncionarios;
        @InvocableVariable(required=true)
        public String setorAtuacao;
        @InvocableVariable(required=true)
        public String estadoSede;
        @InvocableVariable(required=true)
        public String produtoInteresse;
        @InvocableVariable(required=true)
        public String canalOrigem;
    }

    public class Response {
        @InvocableVariable
        public Boolean sucesso;
        @InvocableVariable
        public String leadId;
        @InvocableVariable
        public String filaSdrSugerida;
        @InvocableVariable
        public String mensagem;
    }

    @InvocableMethod(label='CreativeLab - Intake Comercial de Lead' description='Cria e qualifica lead comercial para roteamento SDR')
    public static List<Response> intake(List<Request> requests) {
        List<Response> responses = new List<Response>();

        for (Request req : requests) {
            Response resp = new Response();
            try {
                Lead newLead = new Lead();
                newLead.LastName = String.isBlank(req.nomeContato) ? 'Contato CreativeLab' : req.nomeContato;
                newLead.Company = req.nomeEmpresa;
                newLead.CNPJ__c = req.cnpj;
                newLead.Email = req.emailCorporativo;
                newLead.WhatsApp_Contato__c = req.whatsappContato;
                newLead.Faixa_Funcionarios__c = req.faixaFuncionarios;
                newLead.Setor_Atuacao__c = req.setorAtuacao;
                newLead.Estado_Sede__c = req.estadoSede;
                newLead.ProductInterest__c = req.produtoInteresse;
                newLead.Canal_Origem_Comercial__c = req.canalOrigem;
                newLead.Status = 'Open - Not Contacted';

                Database.DMLOptions dmlOptions = new Database.DMLOptions();
                dmlOptions.assignmentRuleHeader.useDefaultRule = true;
                newLead.setOptions(dmlOptions);

                insert newLead;

                Lead createdLead = [
                    SELECT Id, Fila_SDR_Sugerida__c, Status_Handover_Comercial__c
                    FROM Lead
                    WHERE Id = :newLead.Id
                    LIMIT 1
                ];

                resp.sucesso = true;
                resp.leadId = createdLead.Id;
                resp.filaSdrSugerida = createdLead.Fila_SDR_Sugerida__c;
                resp.mensagem = 'Lead qualificado e direcionado para ' + createdLead.Fila_SDR_Sugerida__c + '.';
            } catch (Exception ex) {
                resp.sucesso = false;
                resp.leadId = null;
                resp.filaSdrSugerida = null;
                resp.mensagem = ex.getMessage();
            }

            responses.add(resp);
        }

        return responses;
    }
}
