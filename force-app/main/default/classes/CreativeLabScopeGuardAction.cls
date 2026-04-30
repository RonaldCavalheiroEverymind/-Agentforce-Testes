public with sharing class CreativeLabScopeGuardAction {
    public class Request {
        @InvocableVariable(required=true)
        public String mensagemLead;
    }

    public class Response {
        @InvocableVariable
        public Boolean foraDeEscopo;
        @InvocableVariable
        public String motivo;
        @InvocableVariable
        public String resposta;
    }

    private static final List<String> POS_VENDA_TERMS = new List<String>{
        'pos-venda', 'renovacao', '2 via', 'fatura', 'nota fiscal', 'cancelamento'
    };
    private static final List<String> SUPORTE_TERMS = new List<String>{
        'erro', 'bug', 'nao abre', 'nao funciona', 'suporte', 'help desk', 'instalacao'
    };
    private static final List<String> CASE_TERMS = new List<String>{
        'chamado', 'ticket', 'case', 'abrir chamado', 'abrir ticket'
    };

    @InvocableMethod(label='CreativeLab - Guardrail de Escopo Comercial' description='Identifica e trata demandas fora de escopo comercial')
    public static List<Response> evaluate(List<Request> requests) {
        List<Response> responses = new List<Response>();
        for (Request req : requests) {
            Response resp = new Response();
            String text = normalize(req.mensagemLead);

            if (containsAny(text, POS_VENDA_TERMS)) {
                resp.foraDeEscopo = true;
                resp.motivo = 'Pos-venda';
                resp.resposta = 'Este canal e focado em novas vendas. Para pos-venda, vou te direcionar para o canal apropriado.';
            } else if (containsAny(text, SUPORTE_TERMS)) {
                resp.foraDeEscopo = true;
                resp.motivo = 'Suporte tecnico';
                resp.resposta = 'Este canal e exclusivo para o time comercial. Para suporte tecnico, use o canal de atendimento tecnico.';
            } else if (containsAny(text, CASE_TERMS)) {
                resp.foraDeEscopo = true;
                resp.motivo = 'Abertura de chamado';
                resp.resposta = 'Aqui nao abrimos chamados tecnicos. Posso seguir com sua demanda comercial de ImageLab, VideoLab ou AniLab.';
            } else {
                resp.foraDeEscopo = false;
                resp.motivo = null;
                resp.resposta = 'Perfeito, seguimos com a qualificacao comercial.';
            }

            responses.add(resp);
        }
        return responses;
    }

    private static Boolean containsAny(String text, List<String> terms) {
        for (String term : terms) {
            if (text.contains(term)) {
                return true;
            }
        }
        return false;
    }

    private static String normalize(String input) {
        return String.isBlank(input) ? '' : input.trim().toLowerCase();
    }
}
