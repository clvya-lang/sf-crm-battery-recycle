@IsTest
private class HazMatManifestTriggerTest {
    @IsTest
    static void testValidInsert() {
        HazMat_Manifest__c rec = new HazMat_Manifest__c(Name = 'Test HazMatManifest Record');
        Test.startTest();
        insert rec;
        Test.stopTest();

        HazMat_Manifest__c inserted = [SELECT Id, Name FROM HazMat_Manifest__c WHERE Id = :rec.Id];
        System.assertEquals('Test HazMatManifest Record', inserted.Name, 'Record should insert cleanly.');
    }
}
