public class CustomCon1 {
    public PageReference callAnotherVfPage()
    {
        PageReference pr=new PageReference('/apex/visualforceP2');
        pr.setRedirect(true);
        return pr;
    }


}