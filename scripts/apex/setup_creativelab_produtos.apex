// Seed idempotente de catalogo inicial da CreativeLab em Produto__c.
Set<String> nomesProdutos = new Set<String>{
    'ImageLab',
    'VideoLab',
    'AniLab'
};

Map<String, Produto__c> existentesPorNome = new Map<String, Produto__c>();
for (Produto__c produto : [
    SELECT Id, Name, Categoria__c, Descricao_Curta__c, Preco_Base__c, Tipo_Licenca__c, SKU__c
    FROM Produto__c
    WHERE Name IN :nomesProdutos
]) {
    existentesPorNome.put(produto.Name, produto);
}

List<Produto__c> paraSalvar = new List<Produto__c>();

Produto__c imageLab = existentesPorNome.containsKey('ImageLab') ? existentesPorNome.get('ImageLab') : new Produto__c(Name = 'ImageLab');
imageLab.Categoria__c = 'Imagem';
imageLab.Descricao_Curta__c = 'Editor de imagem profissional para fotografia, social media e design.';
imageLab.Preco_Base__c = 79;
imageLab.Tipo_Licenca__c = 'Mensal';
imageLab.SKU__c = 'CL-IMG-001';
paraSalvar.add(imageLab);

Produto__c videoLab = existentesPorNome.containsKey('VideoLab') ? existentesPorNome.get('VideoLab') : new Produto__c(Name = 'VideoLab');
videoLab.Categoria__c = 'Video';
videoLab.Descricao_Curta__c = 'Editor de video com timeline avancada, efeitos e exportacao para multiplas plataformas.';
videoLab.Preco_Base__c = 119;
videoLab.Tipo_Licenca__c = 'Mensal';
videoLab.SKU__c = 'CL-VID-001';
paraSalvar.add(videoLab);

Produto__c aniLab = existentesPorNome.containsKey('AniLab') ? existentesPorNome.get('AniLab') : new Produto__c(Name = 'AniLab');
aniLab.Categoria__c = 'Animacao 3D';
aniLab.Descricao_Curta__c = 'Suite de animacao 2D e 3D para motion, personagens e conteudo publicitario.';
aniLab.Preco_Base__c = 149;
aniLab.Tipo_Licenca__c = 'Mensal';
aniLab.SKU__c = 'CL-ANI-001';
paraSalvar.add(aniLab);

upsert paraSalvar SKU__c;

System.debug('CreativeLab seed concluido. Registros processados: ' + paraSalvar.size());
