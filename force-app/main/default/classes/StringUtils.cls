public with sharing class StringUtils {
    
    /**
     * Checks if a string is blank (null or empty after trim)
     * @param str String to check
     * @return Boolean indicating if string is blank
     */
    public static Boolean isBlank(String str) {
        return str == null || str.trim().length() == 0;
    }
    
    /**
     * Checks if a string is not blank
     * @param str String to check
     * @return Boolean indicating if string is not blank
     */
    public static Boolean isNotBlank(String str) {
        return !isBlank(str);
    }
    
    /**
     * Truncates a string to specified length
     * @param str String to truncate
     * @param maxLength Maximum length
     * @return Truncated string
     */
    public static String truncate(String str, Integer maxLength) {
        if (isBlank(str)) {
            return str;
        }
        if (str.length() <= maxLength) {
            return str;
        }
        return str.substring(0, maxLength);
    }
    
    /**
     * Capitalizes first letter of each word
     * @param str String to capitalize
     * @return Capitalized string
     */
    public static String capitalizeWords(String str) {
        if (isBlank(str)) {
            return str;
        }
        
        List<String> words = str.split(' ');
        List<String> capitalizedWords = new List<String>();
        
        for (String word : words) {
            if (isNotBlank(word)) {
                String capitalizedWord = word.substring(0, 1).toUpperCase() + 
                                       word.substring(1).toLowerCase();
                capitalizedWords.add(capitalizedWord);
            }
        }
        
        return String.join(capitalizedWords, ' ');
    }
    
    /**
     * Removes all non-alphanumeric characters
     * @param str String to clean
     * @return Cleaned string
     */
    public static String removeNonAlphanumeric(String str) {
        if (isBlank(str)) {
            return str;
        }
        return str.replaceAll('[^a-zA-Z0-9]', '');
    }
    
    /**
     * Generates a random alphanumeric string
     * @param length Length of the string to generate
     * @return Random string
     */
    public static String generateRandomString(Integer length) {
        String chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
        String randomString = '';
        
        for (Integer i = 0; i < length; i++) {
            Integer randomIndex = Math.mod(Math.abs(Crypto.getRandomInteger()), chars.length());
            randomString += chars.substring(randomIndex, randomIndex + 1);
        }
        
        return randomString;
    }
}
