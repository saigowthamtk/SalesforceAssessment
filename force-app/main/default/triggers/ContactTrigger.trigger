trigger ContactTrigger on Contact (before insert, before update, before delete, after insert) {
    
    if (Trigger.isBefore) {
        if (Trigger.isInsert || Trigger.isUpdate) {
            ContactHandler.syncAddressFromAccount(Trigger.new);
        }
        
        if (Trigger.isDelete) {
            ContactHandler.preventDeletionWithActiveCases(Trigger.old);
        }
    }
    
    if (Trigger.isAfter) {
        if (Trigger.isInsert) {
            ContactHandler.createDefaultTask(Trigger.new);
        }
    }
}
