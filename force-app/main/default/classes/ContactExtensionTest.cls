@isTest
private class ContactExtensionTest {
    
    @testSetup
    static void setupTestData() {
        // Create test Contact
        Contact testContact = new Contact(
            FirstName = 'Test',
            LastName = 'Contact',
            Email = 'test@example.com'
        );
        insert testContact;
        
        // Create test Cases
        List<Case> testCases = new List<Case>();
        for (Integer i = 0; i < 3; i++) {
            testCases.add(new Case(
                ContactId = testContact.Id,
                Subject = 'Test Case ' + i,
                Status = 'New',
                Priority = 'Medium'
            ));
        }
        insert testCases;
    }
    
    @isTest
    static void testContactExtensionWithCases() {
        // Get test contact
        Contact testContact = [SELECT Id FROM Contact LIMIT 1];
        
        Test.startTest();
        
        // Create standard controller and extension
        ApexPages.StandardController stdController = 
            new ApexPages.StandardController(testContact);
        ContactExtension extension = new ContactExtension(stdController);
        
        Test.stopTest();
        
        // Verify related cases were loaded
        System.assertEquals(3, extension.relatedCases.size(), 
            'Should have 3 related cases');
        System.assertEquals(true, extension.hasRelatedCases, 
            'Should have related cases');
    }
    
    @isTest
    static void testContactExtensionWithoutCases() {
        // Create new contact without cases
        Contact newContact = new Contact(
            FirstName = 'New',
            LastName = 'Contact'
        );
        insert newContact;
        
        Test.startTest();
        
        // Create standard controller and extension
        ApexPages.StandardController stdController = 
            new ApexPages.StandardController(newContact);
        ContactExtension extension = new ContactExtension(stdController);
        
        Test.stopTest();
        
        // Verify no related cases
        System.assertEquals(0, extension.relatedCases.size(), 
            'Should have 0 related cases');
        System.assertEquals(false, extension.hasRelatedCases, 
            'Should not have related cases');
    }
    
    @isTest
    static void testContactExtensionNewRecord() {
        // Create unsaved contact
        Contact newContact = new Contact();
        
        Test.startTest();
        
        // Create standard controller and extension
        ApexPages.StandardController stdController = 
            new ApexPages.StandardController(newContact);
        ContactExtension extension = new ContactExtension(stdController);
        
        Test.stopTest();
        
        // Verify no related cases for unsaved record
        System.assertEquals(0, extension.relatedCases.size(), 
            'Should have 0 related cases for new record');
        System.assertEquals(false, extension.hasRelatedCases, 
            'Should not have related cases for new record');
    }
}
