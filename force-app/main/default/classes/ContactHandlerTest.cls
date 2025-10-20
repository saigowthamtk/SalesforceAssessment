@isTest
private class ContactHandlerTest {
    
    @testSetup
    static void setupTestData() {
        // Create test Account
        Account testAccount = new Account(
            Name = 'Test Account',
            BillingStreet = '123 Main St',
            BillingCity = 'San Francisco',
            BillingState = 'CA',
            BillingPostalCode = '94105',
            BillingCountry = 'USA'
        );
        insert testAccount;
        
        // Create test Contacts
        List<Contact> testContacts = new List<Contact>();
        for (Integer i = 0; i < 3; i++) {
            testContacts.add(new Contact(
                FirstName = 'Test',
                LastName = 'Contact ' + i,
                AccountId = testAccount.Id
            ));
        }
        insert testContacts;
    }
    
    @isTest
    static void testPreventDeletionWithActiveCases() {
        // Get test contact
        Contact testContact = [SELECT Id FROM Contact LIMIT 1];
        
        // Create an active Case
        Case activeCase = new Case(
            ContactId = testContact.Id,
            Subject = 'Test Case',
            Status = 'New'
        );
        insert activeCase;
        
        Test.startTest();
        
        // Try to delete contact
        try {
            delete testContact;
            System.assert(false, 'Should have thrown an error');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('Cannot delete Contact with active Cases'),
                'Error message should mention active cases');
        }
        
        Test.stopTest();
    }
    
    @isTest
    static void testPreventDeletionWithClosedCases() {
        // Get test contact
        Contact testContact = [SELECT Id FROM Contact LIMIT 1];
        
        // Create a closed Case
        Case closedCase = new Case(
            ContactId = testContact.Id,
            Subject = 'Test Case',
            Status = 'Closed'
        );
        insert closedCase;
        
        Test.startTest();
        
        // Delete contact should succeed with closed case
        delete testContact;
        
        Test.stopTest();
        
        // Verify contact was deleted
        List<Contact> deletedContacts = [SELECT Id FROM Contact WHERE Id = :testContact.Id];
        System.assertEquals(0, deletedContacts.size(), 'Contact should be deleted');
    }
    
    @isTest
    static void testCreateDefaultTask() {
        // Create new contacts
        List<Contact> newContacts = new List<Contact>{
            new Contact(FirstName = 'New', LastName = 'Contact1'),
            new Contact(FirstName = 'New', LastName = 'Contact2')
        };
        
        Test.startTest();
        insert newContacts;
        ContactHandler.createDefaultTask(newContacts);
        Test.stopTest();
        
        // Verify tasks were created
        List<Task> createdTasks = [
            SELECT Id, Subject, WhoId, Status, Priority, ActivityDate
            FROM Task
            WHERE WhoId IN :newContacts
        ];
        
        System.assertEquals(2, createdTasks.size(), 'Should have 2 tasks');
        for (Task t : createdTasks) {
            System.assertEquals('Follow up with new contact', t.Subject);
            System.assertEquals('Not Started', t.Status);
            System.assertEquals('Normal', t.Priority);
            System.assertEquals(Date.today().addDays(7), t.ActivityDate);
        }
    }
    
    @isTest
    static void testSyncAddressFromAccount() {
        // Get test account
        Account testAccount = [SELECT Id FROM Account LIMIT 1];
        
        // Create new contact
        Contact newContact = new Contact(
            FirstName = 'Test',
            LastName = 'Address Sync',
            AccountId = testAccount.Id
        );
        
        Test.startTest();
        insert newContact;
        
        // Call sync method
        List<Contact> contacts = new List<Contact>{newContact};
        ContactHandler.syncAddressFromAccount(contacts);
        update newContact;
        
        Test.stopTest();
        
        // Verify address was synced
        Contact updatedContact = [
            SELECT MailingStreet, MailingCity, MailingState, 
                   MailingPostalCode, MailingCountry
            FROM Contact
            WHERE Id = :newContact.Id
        ];
        
        System.assertEquals('123 Main St', updatedContact.MailingStreet);
        System.assertEquals('San Francisco', updatedContact.MailingCity);
        System.assertEquals('CA', updatedContact.MailingState);
        System.assertEquals('94105', updatedContact.MailingPostalCode);
        System.assertEquals('USA', updatedContact.MailingCountry);
    }
}
