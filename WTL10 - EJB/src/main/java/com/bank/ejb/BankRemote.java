package com.bank.ejb;

import jakarta.ejb.Local;

@Local
public interface BankRemote {
    boolean deposit(double amount);
    boolean withdraw(double amount);
    double getBalance();
}
