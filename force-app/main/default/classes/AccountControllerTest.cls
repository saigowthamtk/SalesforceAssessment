@isTest
private class AccountControllerTest {
    
    @testSetup
    static void setupTestData() {
        List<Account> testAccounts = new List<Account>();
        for (Integer i = 0; i < 5; i++) {
            testAccounts.add(new Account(
                Name = 'Test Account ' + i,
                Industry = 'Technology',
                Rating = 'Hot'
            ));
        }
        insert testAccounts;
    }
    
    @isTest
    static void testGetAccounts() {
        Test.startTest();
        List<Account> accounts = AccountController.getAccounts();
        Test.stopTest();
        
        System.assertEquals(5, accounts.size(), 'Should return 5 accounts');
        System.assertNotEquals(null, accounts[0].Name, 'Account should have name');
    }
    
    @isTest
    static void testCreateAccount() {
        Test.startTest();
        Account newAccount = AccountController.createAccount(
            'New Test Account',
            'Finance',
            'Warm'
        );
        Test.stopTest();
        
        System.assertNotEquals(null, newAccount.Id, 'Account should have ID after insert');
        
        Account insertedAccount = [
            SELECT Name, Industry, Rating 
            FROM Account 
            WHERE Id = :newAccount.Id
        ];
        System.assertEquals('New Test Account', insertedAccount.Name);
        System.assertEquals('Finance', insertedAccount.Industry);
        System.assertEquals('Warm', insertedAccount.Rating);
    }
    
    @isTest
    static void testDeleteAccount() {
        Account testAccount = [SELECT Id FROM Account LIMIT 1];
        
        Test.startTest();
        AccountController.deleteAccount(testAccount.Id);
        Test.stopTest();
        
        List<Account> deletedAccounts = [
            SELECT Id 
            FROM Account 
            WHERE Id = :testAccount.Id
        ];
        System.assertEquals(0, deletedAccounts.size(), 'Account should be deleted');
    }
}
