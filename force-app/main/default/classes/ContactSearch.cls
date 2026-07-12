/**
 * he Apex class must be called ContactSearch and be in the public scope
The Apex class must have a public static method called searchForContacts
The method must accept two incoming strings as parameters
The method should then find any contact that has a last name matching the first string, and mailing postal code (API name: MailingPostalCode) matching the second string
The method should finally return a list of Contact records of type List that includes the ID and Name fields
*/
public class ContactSearch {

     //Public method
    public static List<Contact> searchForContacts(String lastName, String postalCode){
       // Contact c = new Contact();
    	List<Contact> cn = [SELECT Id, Name, LastName, MailingPostalCode
                                 FROM Contact
                                 WHERE LastName = :lastName AND MailingPostalCode = :postalCode];
        return cn;
    }
}