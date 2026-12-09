/**
 * @description Handler class for HazMatManifestTrigger
 * Enforces data quality and business rules for Battery Recycling CRM.
 */
public with sharing class HazMatManifestTriggerHandler {
    public static void validateRecords(List<HazMat_Manifest__c> records) {
        for (HazMat_Manifest__c rec : records) {
            if (String.isBlank(rec.Name)) {
                rec.Name.addError('Record Name is required for HazMat_Manifest__c.');
            }
        }
    }
}
