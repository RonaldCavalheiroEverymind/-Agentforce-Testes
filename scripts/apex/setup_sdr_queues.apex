Map<String, String> queues = new Map<String, String>{
    'SDR_SMB_1_10' => 'SDR SMB 1-10',
    'SDR_GROWTH_11_50' => 'SDR Growth 11-50',
    'SDR_MIDMARKET_51_250' => 'SDR Midmarket 51-250',
    'SDR_ENTERPRISE_250_PLUS' => 'SDR Enterprise 250 Plus'
};

Map<String, Group> existingGroups = new Map<String, Group>();
for (Group g : [SELECT Id, DeveloperName, Name, Type FROM Group WHERE Type = 'Queue' AND DeveloperName IN :queues.keySet()]) {
    existingGroups.put(g.DeveloperName, g);
}

List<Group> groupsToInsert = new List<Group>();
for (String devName : queues.keySet()) {
    if (!existingGroups.containsKey(devName)) {
        groupsToInsert.add(new Group(
            Name = queues.get(devName),
            DeveloperName = devName,
            Type = 'Queue',
            DoesSendEmailToMembers = false
        ));
    }
}

if (!groupsToInsert.isEmpty()) {
    insert groupsToInsert;
    for (Group g : groupsToInsert) {
        existingGroups.put(g.DeveloperName, g);
    }
}

Map<Id, QueueSobject> existingQueueSobjects = new Map<Id, QueueSobject>();
for (QueueSobject qs : [SELECT Id, QueueId, SobjectType FROM QueueSobject WHERE QueueId IN :existingGroups.values()]) {
    if (qs.SobjectType == 'Lead') {
        existingQueueSobjects.put(qs.QueueId, qs);
    }
}

List<QueueSobject> qsToInsert = new List<QueueSobject>();
for (Group g : existingGroups.values()) {
    if (!existingQueueSobjects.containsKey(g.Id)) {
        qsToInsert.add(new QueueSobject(QueueId = g.Id, SobjectType = 'Lead'));
    }
}

if (!qsToInsert.isEmpty()) {
    insert qsToInsert;
}

System.debug('Filas SDR configuradas. Grupos: ' + existingGroups.size() + ', QueueSobject Lead criados: ' + qsToInsert.size());
