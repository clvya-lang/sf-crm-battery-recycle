/**
 * @description Domain trigger for HazMat_Manifest__c (Battery Recycling CRM)
 * Rule: Validates Manifest Tracking Number format and ensures Recovery Yield % is between 0 and 100.
 */
trigger HazMatManifestTrigger on HazMat_Manifest__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        HazMatManifestTriggerHandler.validateRecords(Trigger.new);
    }
}
