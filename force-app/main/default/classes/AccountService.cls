public with sharing class AccountService {

    /**
     * Returns a list of Accounts ordered by Name.
     * @param recordLimit Maximum number of records to return
     * @return List<Account>
     */
    public static List<Account> getAccounts(Integer recordLimit) {
        return [
            SELECT Id, Name, Phone, BillingCity, BillingState, Industry, Type
            FROM Account
            ORDER BY Name ASC
            LIMIT :recordLimit
        ];
    }

    /**
     * Creates a new Account record.
     * @param name Account name
     * @param phone Account phone number
     * @return Inserted Account Id
     */
    public static Id createAccount(String name, String phone) {
        Account acc = new Account(
            Name = name,
            Phone = phone
        );
        insert acc;
        return acc.Id;
    }
}
