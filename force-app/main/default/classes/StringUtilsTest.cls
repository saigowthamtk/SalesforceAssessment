@isTest
private class StringUtilsTest {
    
    @isTest
    static void testIsBlank() {
        System.assertEquals(true, StringUtils.isBlank(null), 'Null should be blank');
        System.assertEquals(true, StringUtils.isBlank(''), 'Empty string should be blank');
        System.assertEquals(true, StringUtils.isBlank('   '), 'Whitespace should be blank');
        System.assertEquals(false, StringUtils.isBlank('test'), 'Non-empty string should not be blank');
    }
    
    @isTest
    static void testIsNotBlank() {
        System.assertEquals(false, StringUtils.isNotBlank(null), 'Null should not be not-blank');
        System.assertEquals(false, StringUtils.isNotBlank(''), 'Empty string should not be not-blank');
        System.assertEquals(true, StringUtils.isNotBlank('test'), 'Non-empty string should be not-blank');
    }
    
    @isTest
    static void testTruncate() {
        String longString = 'This is a very long string that needs to be truncated';
        
        System.assertEquals(null, StringUtils.truncate(null, 10), 'Null should return null');
        System.assertEquals('This is a ', StringUtils.truncate(longString, 10), 
            'Should truncate to 10 characters');
        System.assertEquals(longString, StringUtils.truncate(longString, 100), 
            'Should return original string if shorter than max length');
    }
    
    @isTest
    static void testCapitalizeWords() {
        System.assertEquals(null, StringUtils.capitalizeWords(null), 'Null should return null');
        System.assertEquals('Hello World', StringUtils.capitalizeWords('hello world'), 
            'Should capitalize first letter of each word');
        System.assertEquals('Hello World', StringUtils.capitalizeWords('HELLO WORLD'), 
            'Should capitalize and lowercase rest');
        System.assertEquals('Test String', StringUtils.capitalizeWords('test  string'), 
            'Should handle multiple spaces');
    }
    
    @isTest
    static void testRemoveNonAlphanumeric() {
        System.assertEquals(null, StringUtils.removeNonAlphanumeric(null), 
            'Null should return null');
        System.assertEquals('HelloWorld123', 
            StringUtils.removeNonAlphanumeric('Hello World 123!@#'), 
            'Should remove non-alphanumeric characters');
        System.assertEquals('test', StringUtils.removeNonAlphanumeric('test'), 
            'Should keep alphanumeric characters');
    }
    
    @isTest
    static void testGenerateRandomString() {
        String random1 = StringUtils.generateRandomString(10);
        String random2 = StringUtils.generateRandomString(10);
        
        System.assertEquals(10, random1.length(), 'Should generate string of correct length');
        System.assertEquals(10, random2.length(), 'Should generate string of correct length');
        System.assertNotEquals(random1, random2, 'Should generate different random strings');
        
        // Verify only alphanumeric characters
        String alphanumericOnly = StringUtils.removeNonAlphanumeric(random1);
        System.assertEquals(random1, alphanumericOnly, 
            'Random string should contain only alphanumeric characters');
    }
}
