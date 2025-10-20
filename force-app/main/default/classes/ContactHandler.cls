public with sharing class ContactHandler {
    
    /**
     * Prevents deletion of Contacts that have active Cases
     * @param contacts List of Contact records being deleted
     */
    public static void preventDeletionWithActiveCases(List<Contact> contacts) {
        Set<Id> contactIds = new Set<Id>();
        for (Contact con : contacts) {
            contactIds.add(con.Id);
        }
        
        List<Case> activeCases = [
            SELECT Id, ContactId 
            FROM Case 
            WHERE ContactId IN :contactIds 
            AND IsClosed = false
        ];
        
        Map<Id, Boolean> contactHasActiveCases = new Map<Id, Boolean>();
        for (Case c : activeCases) {
            contactHasActiveCases.put(c.ContactId, true);
        }
        
        for (Contact con : contacts) {
            if (contactHasActiveCases.containsKey(con.Id)) {
                con.addError('Cannot delete Contact with active Cases');
            }
        }
    }
    
    /**
     * Automatically creates a default Task for new Contacts
     * @param contacts List of newly created Contact records
     */
    public static void createDefaultTask(List<Contact> contacts) {
        List<Task> tasksToInsert = new List<Task>();
        
        for (Contact con : contacts) {
            Task newTask = new Task(
                Subject = 'Follow up with new contact',
                WhoId = con.Id,
                Status = 'Not Started',
                Priority = 'Normal',
                ActivityDate = Date.today().addDays(7)
            );
            tasksToInsert.add(newTask);
        }
        
        if (!tasksToInsert.isEmpty()) {
            insert tasksToInsert;
        }
    }
    
    /**
     * Updates Contact mailing address based on Account billing address
     * @param contacts List of Contact records
     */
    public static void syncAddressFromAccount(List<Contact> contacts) {
        Set<Id> accountIds = new Set<Id>();
        
        for (Contact con : contacts) {
            if (con.AccountId != null) {
                accountIds.add(con.AccountId);
            }
        }
        
        if (accountIds.isEmpty()) {
            return;
        }
        
        Map<Id, Account> accountMap = new Map<Id, Account>([
            SELECT Id, BillingStreet, BillingCity, BillingState, 
                   BillingPostalCode, BillingCountry
            FROM Account
            WHERE Id IN :accountIds
        ]);
        
        for (Contact con : contacts) {
            if (con.AccountId != null && accountMap.containsKey(con.AccountId)) {
                Account acc = accountMap.get(con.AccountId);
                con.MailingStreet = acc.BillingStreet;
                con.MailingCity = acc.BillingCity;
                con.MailingState = acc.BillingState;
                con.MailingPostalCode = acc.BillingPostalCode;
                con.MailingCountry = acc.BillingCountry;
            }
        }
    }
}
