public class AccountUpdater {
    public static void updateAccounts(List<Account> accountsToUpdate) {
        try {
            update accountsToUpdate;
        } catch (DmlException e) {
            System.debug('Error updating accounts: ' + e.getMessage());
        }
    }
}