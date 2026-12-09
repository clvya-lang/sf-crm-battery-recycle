# Battery Recycling CRM

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-battery-recycle)

**Category:** Industry Vertical  
**Salesforce API Version:** 68.0 (Winter '27)

## Overview
Circular-economy CRM for lithium-ion, lead-acid, and industrial battery recyclers managing intake shipments, chemistry classification, EPA/DOT HazMat manifests, and black-mass recovery yields.

## Architecture & Included Components
- **Custom Objects & Fields:**
- **`Collection_Partner__c`** (Collection Partner): 3 custom fields
- **`Battery_Intake_Lot__c`** (Battery Intake Lot): 4 custom fields
- **`HazMat_Manifest__c`** (HazMat Manifest): 4 custom fields
- **Lightning App & Tabs:** Custom Lightning App (`Battery Recycling CRM`) with dedicated tabs and a Lightning Record Page (`FlexiPage`)
- **Apex Automation & Tests:** `HazMatManifestTrigger`, `HazMatManifestTriggerHandler`, and `HazMatManifestTriggerTest` (Validates Manifest Tracking Number format and ensures Recovery Yield % is between 0 and 100.)
- **Record-Triggered Flow:** Automated after-save Flow on `Battery_Intake_Lot__c` (Automates safety review routing whenever Thermal Risk Level is set to High - Damaged/Defective.)
- **Synthetic Sample Data:** Relational JSON data tree in `data/sample-data-plan.json`

## Data Model (Entity-Relationship Diagram)
```mermaid
erDiagram
    Collection_Partner {
        string Name
        picklist Partner_Type
        text EPA_Handler_ID
        checkbox Active_Contract
    }
    Battery_Intake_Lot {
        string Name
        lookup Collection_Partner
        picklist Chemistry_Type
        number Gross_Weight_Kg
        picklist Thermal_Risk_Level
    }
    HazMat_Manifest {
        string Name
        lookup Battery_Intake_Lot
        text Manifest_Tracking_Number
        checkbox DOT_Compliant
        percent Recovery_Yield_Percent
    }
    Collection_Partner ||--o{ Battery_Intake_Lot : "Collection Partner"
    Battery_Intake_Lot ||--o{ HazMat_Manifest : "Battery Intake Lot"
```

## Quick Deploy, Seed & Test in a Scratch Org
```bash
git clone https://github.com/clvya-lang/sf-crm-battery-recycle.git
cd sf-crm-battery-recycle
sf org create scratch -f config/project-scratch-def.json -a sf-crm-battery-recycle -d 14
sf project deploy start -o sf-crm-battery-recycle
sf org assign permset -n sf_crm_battery_recycle_Admin -o sf-crm-battery-recycle
sf data import tree -p data/sample-data-plan.json -o sf-crm-battery-recycle
sf apex run test -n HazMatManifestTriggerTest -r human -o sf-crm-battery-recycle
sf org open -o sf-crm-battery-recycle
```
