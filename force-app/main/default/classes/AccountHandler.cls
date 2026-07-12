public class AccountHandler {

    //Public method
    public static Account insertNewAccount(String name){
       // Create the account sObject 
//Account acct = new Account(Name='Acme', Phone='(415)555-1212', NumberOfEmployees=100);
  Account acct = new Account();
        acct.Name=name;
    try {
    // This causes an exception because 
    //   the required Name field is not provided.
    
    // Insert the account 
    insert acct;
         System.debug('Successfully inserted account.Name: ' + acct.Name);
} catch (DmlException e) {
    System.debug('A DML exception has occurred: ' +
                e.getMessage());
    return null;
}  return acct;
}}