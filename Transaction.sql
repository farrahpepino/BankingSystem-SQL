USE BankingSystem;

CALL Withdraw(1, 500); -- SUBTRACT 500 FROM ALICE JOHSNSON'S BALANCE; 
CALL GetUser(1);

CALL Deposit(1, 2000);
CALL GetUser(1);