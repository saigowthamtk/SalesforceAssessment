public with sharing class ContactExtension {
    private final Contact contact;
    public List<Case> relatedCases { get; set; }
    
    public ContactExtension(ApexPages.StandardController stdController) {
        this.contact = (Contact)stdController.getRecord();
        loadRelatedCases();
    }
    
    private void loadRelatedCases() {
        if (contact.Id != null) {
            relatedCases = [
                SELECT Id, CaseNumber, Subject, Status, Priority
                FROM Case
                WHERE ContactId = :contact.Id
                ORDER BY CreatedDate DESC
                LIMIT 10
            ];
        } else {
            relatedCases = new List<Case>();
        }
    }
    
    public Boolean hasRelatedCases {
        get {
            return relatedCases != null && !relatedCases.isEmpty();
        }
    }
}
