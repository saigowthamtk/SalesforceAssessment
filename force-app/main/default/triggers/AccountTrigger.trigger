trigger AccountTrigger on Account (before insert, before update, after insert, after update) {
    
    if (Trigger.isBefore) {
        if (Trigger.isInsert || Trigger.isUpdate) {
            AccountHandler.validateAccounts(Trigger.new);
        }
    }
    
    if (Trigger.isAfter) {
        if (Trigger.isUpdate) {
            // Check if rating changed
            List<Account> accountsWithRatingChange = new List<Account>();
            for (Account acc : Trigger.new) {
                Account oldAcc = Trigger.oldMap.get(acc.Id);
                if (acc.Rating != oldAcc.Rating) {
                    accountsWithRatingChange.add(acc);
                }
            }
            
            if (!accountsWithRatingChange.isEmpty()) {
                AccountHandler.updateRelatedContactRatings(accountsWithRatingChange);
            }
        }
    }
}
