public with sharing class AccountController {
    
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        return [
            SELECT Id, Name, Industry, Rating, Phone
            FROM Account
            ORDER BY Name
            LIMIT 50
        ];
    }
    
    @AuraEnabled
    public static Account createAccount(String name, String industry, String rating) {
        Account acc = new Account(
            Name = name,
            Industry = industry,
            Rating = rating
        );
        insert acc;
        return acc;
    }
    
    @AuraEnabled
    public static void deleteAccount(Id accountId) {
        Account acc = [SELECT Id FROM Account WHERE Id = :accountId];
        delete acc;
    }
}
