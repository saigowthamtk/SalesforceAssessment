public with sharing class AccountHandler {
    
    /**
     * Updates all related Contacts when Account rating changes
     * @param accounts List of Account records
     */
    public static void updateRelatedContactRatings(List<Account> accounts) {
        Set<Id> accountIds = new Set<Id>();
        Map<Id, String> accountRatingMap = new Map<Id, String>();
        
        for (Account acc : accounts) {
            if (acc.Rating != null) {
                accountIds.add(acc.Id);
                accountRatingMap.put(acc.Id, acc.Rating);
            }
        }
        
        if (!accountIds.isEmpty()) {
            List<Contact> contactsToUpdate = [
                SELECT Id, AccountId, Description 
                FROM Contact 
                WHERE AccountId IN :accountIds
            ];
            
            for (Contact con : contactsToUpdate) {
                String rating = accountRatingMap.get(con.AccountId);
                con.Description = 'Account Rating: ' + rating;
            }
            
            if (!contactsToUpdate.isEmpty()) {
                update contactsToUpdate;
            }
        }
    }
    
    /**
     * Calculates the total number of related Contacts for Accounts
     * @param accountIds Set of Account IDs
     * @return Map of Account ID to Contact count
     */
    public static Map<Id, Integer> getContactCounts(Set<Id> accountIds) {
        Map<Id, Integer> contactCountMap = new Map<Id, Integer>();
        
        for (Id accId : accountIds) {
            contactCountMap.put(accId, 0);
        }
        
        for (AggregateResult ar : [
            SELECT AccountId, COUNT(Id) contactCount
            FROM Contact
            WHERE AccountId IN :accountIds
            GROUP BY AccountId
        ]) {
            Id accountId = (Id)ar.get('AccountId');
            Integer count = (Integer)ar.get('contactCount');
            contactCountMap.put(accountId, count);
        }
        
        return contactCountMap;
    }
    
    /**
     * Validates Account records before insert/update
     * @param accounts List of Account records to validate
     * @return Boolean indicating if all accounts are valid
     */
    public static Boolean validateAccounts(List<Account> accounts) {
        for (Account acc : accounts) {
            if (String.isBlank(acc.Name)) {
                acc.addError('Account Name is required');
                return false;
            }
            if (acc.Name.length() < 3) {
                acc.addError('Account Name must be at least 3 characters long');
                return false;
            }
        }
        return true;
    }
}
