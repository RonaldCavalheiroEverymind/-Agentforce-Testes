public with sharing class CreativeLabConversationStepAction {
    public class Request {
        @InvocableVariable(required=true)
        public String etapa;
    }

    public class Response {
        @InvocableVariable
        public String mensagem;
    }

    @InvocableMethod(label='CreativeLab - Mensagem por Etapa Comercial' description='Retorna mensagem orientadora por etapa da jornada comercial')
    public static List<Response> getMessage(List<Request> requests) {
        List<Response> responses = new List<Response>();
        for (Request req : requests) {
            Response resp = new Response();
            String etapa = String.isBlank(req.etapa) ? '' : req.etapa.trim().toLowerCase();

            if (etapa == 'saudacao') {
                resp.mensagem = 'Oi! Sou o assistente comercial da CreativeLab. Em menos de 2 minutos vou te indicar a melhor opcao entre ImageLab, VideoLab e AniLab.';
            } else if (etapa == 'bloco1') {
                resp.mensagem = 'Para comecar, preciso de 4 dados: nome da empresa, CNPJ, email corporativo e WhatsApp com DDD.';
            } else if (etapa == 'bloco2') {
                resp.mensagem = 'Agora me diga: faixa de funcionarios, setor de atuacao e estado da sede.';
            } else if (etapa == 'produto') {
                resp.mensagem = 'Qual produto faz mais sentido para seu time agora: ImageLab, VideoLab ou AniLab?';
            } else if (etapa == 'handover') {
                resp.mensagem = 'Perfeito. Ja organizei seu contexto e vou te direcionar para um SDR especialista agora.';
            } else {
                resp.mensagem = 'Vamos seguir com a qualificacao comercial da CreativeLab.';
            }

            responses.add(resp);
        }
        return responses;
    }
}
