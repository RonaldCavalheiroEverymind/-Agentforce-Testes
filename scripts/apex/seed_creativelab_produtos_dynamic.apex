// Seed resiliente para CreativeLab: usa describe dinamico para evitar erro de compilacao em campos custom.
Schema.SObjectType tipoProduto = Schema.getGlobalDescribe().get('Produto__c');
if (tipoProduto == null) {
    System.debug('Objeto Produto__c nao encontrado.');
    return;
}

Map<String, Schema.SObjectField> campos = tipoProduto.getDescribe().fields.getMap();
Boolean temCategoria = campos.containsKey('Categoria__c');
Boolean temDescricaoCurta = campos.containsKey('Descricao_Curta__c');
Boolean temPrecoBase = campos.containsKey('Preco_Base__c');
Boolean temTipoLicenca = campos.containsKey('Tipo_Licenca__c');
Boolean temSku = campos.containsKey('SKU__c');

Set<String> nomes = new Set<String>{'ImageLab', 'VideoLab', 'AniLab'};
Map<String, SObject> porNome = new Map<String, SObject>();
for (SObject registro : Database.query('SELECT Id, Name FROM Produto__c WHERE Name IN :nomes')) {
    porNome.put((String) registro.get('Name'), registro);
}

List<SObject> paraUpsert = new List<SObject>();
List<SObject> paraInsert = new List<SObject>();
List<SObject> paraUpdate = new List<SObject>();

SObject imageLab = porNome.containsKey('ImageLab') ? porNome.get('ImageLab') : tipoProduto.newSObject();
imageLab.put('Name', 'ImageLab');
if (temCategoria) imageLab.put('Categoria__c', 'Imagem');
if (temDescricaoCurta) imageLab.put('Descricao_Curta__c', 'Editor de imagem profissional para fotografia, social media e design.');
if (temPrecoBase) imageLab.put('Preco_Base__c', 79);
if (temTipoLicenca) imageLab.put('Tipo_Licenca__c', 'Mensal');
if (temSku) imageLab.put('SKU__c', 'CL-IMG-001');
paraUpsert.add(imageLab);

SObject videoLab = porNome.containsKey('VideoLab') ? porNome.get('VideoLab') : tipoProduto.newSObject();
videoLab.put('Name', 'VideoLab');
if (temCategoria) videoLab.put('Categoria__c', 'Video');
if (temDescricaoCurta) videoLab.put('Descricao_Curta__c', 'Editor de video com timeline avancada, efeitos e exportacao para multiplas plataformas.');
if (temPrecoBase) videoLab.put('Preco_Base__c', 119);
if (temTipoLicenca) videoLab.put('Tipo_Licenca__c', 'Mensal');
if (temSku) videoLab.put('SKU__c', 'CL-VID-001');
paraUpsert.add(videoLab);

SObject aniLab = porNome.containsKey('AniLab') ? porNome.get('AniLab') : tipoProduto.newSObject();
aniLab.put('Name', 'AniLab');
if (temCategoria) aniLab.put('Categoria__c', 'Animacao');
if (temDescricaoCurta) aniLab.put('Descricao_Curta__c', 'Suite de animacao 2D e 3D para motion, personagens e conteudo publicitario.');
if (temPrecoBase) aniLab.put('Preco_Base__c', 149);
if (temTipoLicenca) aniLab.put('Tipo_Licenca__c', 'Mensal');
if (temSku) aniLab.put('SKU__c', 'CL-ANI-001');
paraUpsert.add(aniLab);

for (SObject registro : paraUpsert) {
    if (registro.get('Id') == null) {
        paraInsert.add(registro);
    } else {
        paraUpdate.add(registro);
    }
}

if (!paraInsert.isEmpty()) {
    insert paraInsert;
}
if (!paraUpdate.isEmpty()) {
    update paraUpdate;
}

System.debug('Seed dinamico concluido. Registros processados: ' + paraUpsert.size());
System.debug('Campos detectados -> Categoria__c: ' + temCategoria + ', Descricao_Curta__c: ' + temDescricaoCurta + ', Preco_Base__c: ' + temPrecoBase + ', Tipo_Licenca__c: ' + temTipoLicenca + ', SKU__c: ' + temSku);
