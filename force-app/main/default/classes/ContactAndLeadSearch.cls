//import List;
public class ContactAndLeadSearch {
    
    public static List<List< sObject >> searchContactsAndLeads(String lastName){
        list<list<sObject>> ContactLeadList = [FIND : lastName IN ALL FIELDS
                                              RETURNING contact(Name),
                                              lead(Name)];
        return ContactLeadList;
    }
}