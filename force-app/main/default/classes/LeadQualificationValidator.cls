public with sharing class LeadQualificationValidator {
    private static final Set<String> COMMERCIAL_CHANNELS = new Set<String>{'WhatsApp', 'Chat Web'};
    private static final Set<String> FREE_EMAIL_DOMAINS = new Set<String>{
        'gmail.com', 'hotmail.com', 'outlook.com', 'yahoo.com', 'icloud.com',
        'uol.com.br', 'bol.com.br', 'live.com', 'msn.com'
    };

    private static final Set<String> VALID_DDDS = new Set<String>{
        '11','12','13','14','15','16','17','18','19',
        '21','22','24','27','28',
        '31','32','33','34','35','37','38',
        '41','42','43','44','45','46','47','48','49',
        '51','53','54','55',
        '61','62','63','64','65','66','67','68','69',
        '71','73','74','75','77','79',
        '81','82','83','84','85','86','87','88','89',
        '91','92','93','94','95','96','97','98','99'
    };

    public static void validate(List<Lead> leads) {
        for (Lead leadRecord : leads) {
            if (!COMMERCIAL_CHANNELS.contains(leadRecord.Canal_Origem_Comercial__c)) {
                continue;
            }

            validateMandatoryFields(leadRecord);
            validateCorporateEmail(leadRecord);
            validateWhatsApp(leadRecord);
            validateCnpj(leadRecord);
            populateCommercialContext(leadRecord);
        }
    }

    private static void populateCommercialContext(Lead leadRecord) {
        List<String> parts = new List<String>();
        parts.add('Canal: ' + safeValue(leadRecord.Canal_Origem_Comercial__c));
        parts.add('Empresa: ' + safeValue(leadRecord.Company));
        parts.add('CNPJ: ' + safeValue(leadRecord.CNPJ__c));
        parts.add('Email corporativo: ' + safeValue(leadRecord.Email));
        parts.add('WhatsApp: ' + safeValue(leadRecord.WhatsApp_Contato__c));
        parts.add('Faixa funcionarios: ' + safeValue(leadRecord.Faixa_Funcionarios__c));
        parts.add('Setor: ' + safeValue(leadRecord.Setor_Atuacao__c));
        parts.add('Estado sede: ' + safeValue(leadRecord.Estado_Sede__c));
        parts.add('Produto interesse: ' + safeValue(leadRecord.ProductInterest__c));
        parts.add('Fila sugerida: ' + safeValue(leadRecord.Fila_SDR_Sugerida__c));

        leadRecord.Contexto_Qualificacao__c = String.join(parts, ' | ');
        leadRecord.Resumo_Necessidade__c =
            'Interesse em ' + safeValue(leadRecord.ProductInterest__c) +
            ', faixa ' + safeValue(leadRecord.Faixa_Funcionarios__c) +
            ', setor ' + safeValue(leadRecord.Setor_Atuacao__c) + '.';
        leadRecord.Status_Handover_Comercial__c = 'Pronto para SDR';
        leadRecord.Data_Roteamento_Comercial__c = System.now();
    }

    private static String safeValue(String value) {
        return String.isBlank(value) ? 'Nao informado' : value;
    }

    private static void validateMandatoryFields(Lead leadRecord) {
        if (String.isBlank(leadRecord.Company)) {
            leadRecord.Company.addError('Informe o nome da empresa para continuar a qualificacao comercial.');
        }
        if (String.isBlank(leadRecord.Faixa_Funcionarios__c)) {
            leadRecord.Faixa_Funcionarios__c.addError('Selecione a faixa de funcionarios da empresa.');
        }
        if (String.isBlank(leadRecord.Setor_Atuacao__c)) {
            leadRecord.Setor_Atuacao__c.addError('Selecione o setor de atuacao da empresa.');
        }
        if (String.isBlank(leadRecord.Estado_Sede__c)) {
            leadRecord.Estado_Sede__c.addError('Selecione o estado sede da empresa.');
        }
        if (String.isBlank(leadRecord.ProductInterest__c)) {
            leadRecord.ProductInterest__c.addError('Selecione o produto de interesse entre ImageLab, VideoLab ou AniLab.');
        }
    }

    private static void validateCorporateEmail(Lead leadRecord) {
        if (String.isBlank(leadRecord.Email)) {
            leadRecord.Email.addError('Informe um email corporativo para continuar.');
            return;
        }

        String email = leadRecord.Email.trim().toLowerCase();
        Integer atIndex = email.indexOf('@');
        if (atIndex <= 0 || atIndex == email.length() - 1) {
            leadRecord.Email.addError('Informe um email valido.');
            return;
        }

        String domain = email.substring(atIndex + 1);
        if (FREE_EMAIL_DOMAINS.contains(domain)) {
            leadRecord.Email.addError('Use um email corporativo. Emails pessoais nao sao aceitos na qualificacao comercial.');
        }
    }

    private static void validateWhatsApp(Lead leadRecord) {
        if (String.isBlank(leadRecord.WhatsApp_Contato__c)) {
            leadRecord.WhatsApp_Contato__c.addError('Informe o WhatsApp de contato com DDD.');
            return;
        }

        String digits = onlyDigits(leadRecord.WhatsApp_Contato__c);
        if (digits.length() != 11) {
            leadRecord.WhatsApp_Contato__c.addError('WhatsApp invalido. Informe no formato DDD + 9 digitos. Exemplo: 11987654321.');
            return;
        }

        String ddd = digits.substring(0, 2);
        String ninthDigit = digits.substring(2, 3);
        if (!VALID_DDDS.contains(ddd) || ninthDigit != '9') {
            leadRecord.WhatsApp_Contato__c.addError('WhatsApp invalido. Verifique DDD e o nono digito.');
        }
    }

    private static void validateCnpj(Lead leadRecord) {
        if (String.isBlank(leadRecord.CNPJ__c)) {
            leadRecord.CNPJ__c.addError('Informe o CNPJ da empresa para continuar.');
            return;
        }

        String cnpj = onlyDigits(leadRecord.CNPJ__c);
        if (!isValidCnpj(cnpj)) {
            leadRecord.CNPJ__c.addError('CNPJ invalido. Verifique os 14 digitos e os digitos verificadores.');
        }
    }

    private static String onlyDigits(String value) {
        return value == null ? '' : value.replaceAll('[^0-9]', '');
    }

    private static Boolean isValidCnpj(String cnpj) {
        if (String.isBlank(cnpj) || cnpj.length() != 14) {
            return false;
        }

        Set<String> invalids = new Set<String>{
            '00000000000000','11111111111111','22222222222222','33333333333333','44444444444444',
            '55555555555555','66666666666666','77777777777777','88888888888888','99999999999999'
        };
        if (invalids.contains(cnpj)) {
            return false;
        }

        List<Integer> multipliersFirst = new List<Integer>{5,4,3,2,9,8,7,6,5,4,3,2};
        List<Integer> multipliersSecond = new List<Integer>{6,5,4,3,2,9,8,7,6,5,4,3,2};

        Integer firstDigit = calculateVerifier(cnpj.substring(0, 12), multipliersFirst);
        Integer secondDigit = calculateVerifier(cnpj.substring(0, 12) + String.valueOf(firstDigit), multipliersSecond);

        String expected = String.valueOf(firstDigit) + String.valueOf(secondDigit);
        return expected == cnpj.substring(12, 14);
    }

    private static Integer calculateVerifier(String base, List<Integer> multipliers) {
        Integer sum = 0;
        for (Integer i = 0; i < multipliers.size(); i++) {
            Integer digit = Integer.valueOf(base.substring(i, i + 1));
            sum += digit * multipliers[i];
        }

        Integer remainder = Math.mod(sum, 11);
        return remainder < 2 ? 0 : 11 - remainder;
    }
}
