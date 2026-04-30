// Seed basico para CreativeLab usando campos ja existentes em Produto__c.
Set<String> nomesProdutos = new Set<String>{'ImageLab', 'VideoLab', 'AniLab'};

Map<String, Produto__c> existentesPorNome = new Map<String, Produto__c>();
for (Produto__c produto : [
    SELECT Id, Name, Categoria__c, Descricao_Curta__c
    FROM Produto__c
    WHERE Name IN :nomesProdutos
]) {
    existentesPorNome.put(produto.Name, produto);
}

List<Produto__c> paraInserir = new List<Produto__c>();
List<Produto__c> paraAtualizar = new List<Produto__c>();

Produto__c imageLab = existentesPorNome.containsKey('ImageLab') ? existentesPorNome.get('ImageLab') : new Produto__c(Name = 'ImageLab');
imageLab.Categoria__c = 'Imagem';
imageLab.Descricao_Curta__c = 'Editor de imagem profissional para fotografia, social media e design.';
if (imageLab.Id == null) {
    paraInserir.add(imageLab);
} else {
    paraAtualizar.add(imageLab);
}

Produto__c videoLab = existentesPorNome.containsKey('VideoLab') ? existentesPorNome.get('VideoLab') : new Produto__c(Name = 'VideoLab');
videoLab.Categoria__c = 'Video';
videoLab.Descricao_Curta__c = 'Editor de video com timeline avancada, efeitos e exportacao para multiplas plataformas.';
if (videoLab.Id == null) {
    paraInserir.add(videoLab);
} else {
    paraAtualizar.add(videoLab);
}

Produto__c aniLab = existentesPorNome.containsKey('AniLab') ? existentesPorNome.get('AniLab') : new Produto__c(Name = 'AniLab');
aniLab.Categoria__c = 'Animacao';
aniLab.Descricao_Curta__c = 'Suite de animacao 2D e 3D para motion, personagens e conteudo publicitario.';
if (aniLab.Id == null) {
    paraInserir.add(aniLab);
} else {
    paraAtualizar.add(aniLab);
}

if (!paraInserir.isEmpty()) {
    insert paraInserir;
}
if (!paraAtualizar.isEmpty()) {
    update paraAtualizar;
}

System.debug('CreativeLab seed basico concluido. Inseridos: ' + paraInserir.size() + ', Atualizados: ' + paraAtualizar.size());
