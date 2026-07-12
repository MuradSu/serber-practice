public class ApexTransactionExample {
    public static void insertLeadAndAccount(String accName, String LeadName, String LeadCompany)
    {
        Account a = new Account(Name=accName);
        insert a;
        
        lead l1=new Lead(LastName=LeadName, Company=LeadCompany);
        insert l1;
        
        Lead l2=new Lead(LastName=LeadName, Company='Serber');
        insert l2;
        
        
    }
}