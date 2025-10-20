@isTest
private class AccountHandlerTest {
    
    @testSetup
    static void setupTestData() {
        // Create test Account
        Account testAccount = new Account(
            Name = 'Test Account',
            Rating = 'Hot'
        );
        insert testAccount;
        
        // Create test Contacts
        List<Contact> testContacts = new List<Contact>();
        for (Integer i = 0; i < 5; i++) {
            testContacts.add(new Contact(
                FirstName = 'Test',
                LastName = 'Contact ' + i,
                AccountId = testAccount.Id
            ));
        }
        insert testContacts;
    }
    
    @isTest
    static void testUpdateRelatedContactRatings() {
        // Get test account
        Account testAccount = [SELECT Id, Rating FROM Account LIMIT 1];
        
        Test.startTest();
        
        // Update account rating
        testAccount.Rating = 'Warm';
        update testAccount;
        
        // Call the handler method
        List<Account> accounts = new List<Account>{testAccount};
        AccountHandler.updateRelatedContactRatings(accounts);
        
        Test.stopTest();
        
        // Verify contacts were updated
        List<Contact> updatedContacts = [
            SELECT Id, Description 
            FROM Contact 
            WHERE AccountId = :testAccount.Id
        ];
        
        System.assertEquals(5, updatedContacts.size(), 'Should have 5 contacts');
        for (Contact con : updatedContacts) {
            System.assertEquals('Account Rating: Warm', con.Description, 
                'Contact description should reflect account rating');
        }
    }
    
    @isTest
    static void testGetContactCounts() {
        // Get test account
        Account testAccount = [SELECT Id FROM Account LIMIT 1];
        Set<Id> accountIds = new Set<Id>{testAccount.Id};
        
        Test.startTest();
        Map<Id, Integer> contactCounts = AccountHandler.getContactCounts(accountIds);
        Test.stopTest();
        
        // Verify contact count
        System.assert(contactCounts.containsKey(testAccount.Id), 
            'Should contain account ID');
        System.assertEquals(5, contactCounts.get(testAccount.Id), 
            'Should have 5 contacts');
    }
    
    @isTest
    static void testValidateAccounts_Success() {
        List<Account> accounts = new List<Account>{
            new Account(Name = 'Valid Account Name')
        };
        
        Test.startTest();
        Boolean isValid = AccountHandler.validateAccounts(accounts);
        Test.stopTest();
        
        System.assertEquals(true, isValid, 'Account should be valid');
    }
    
    @isTest
    static void testValidateAccounts_FailureBlankName() {
        List<Account> accounts = new List<Account>{
            new Account(Name = '')
        };
        
        Test.startTest();
        Boolean isValid = AccountHandler.validateAccounts(accounts);
        Test.stopTest();
        
        System.assertEquals(false, isValid, 'Account should be invalid due to blank name');
    }
    
    @isTest
    static void testValidateAccounts_FailureShortName() {
        List<Account> accounts = new List<Account>{
            new Account(Name = 'AB')
        };
        
        Test.startTest();
        Boolean isValid = AccountHandler.validateAccounts(accounts);
        Test.stopTest();
        
        System.assertEquals(false, isValid, 'Account should be invalid due to short name');
    }
}
