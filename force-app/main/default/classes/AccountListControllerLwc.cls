public with sharing class AccountListControllerLwc {
    @AuraEnabled(cacheable=true)
    public static List<Account> queryAccountsByRevenue(Decimal annualRevenue) {
        // Default to 0 if nothing passed in
    
        return [
            SELECT Name
            FROM Account
            WHERE annualRevenue >= :annualRevenue
           
        ];
    }
}