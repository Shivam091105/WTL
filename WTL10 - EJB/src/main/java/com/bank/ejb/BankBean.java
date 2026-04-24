package com.bank.ejb;

import jakarta.ejb.Stateful;

@Stateful
public class BankBean implements BankRemote {

    private double balance = 0.0;

    @Override
    public boolean deposit(double amount) {
        if (amount <= 0) {
            return false;
        }
        balance += amount;
        return true;
    }

    @Override
    public boolean withdraw(double amount) {
        if (amount <= 0 || balance < amount) {
            return false;
        }
        balance -= amount;
        return true;
    }

    @Override
    public double getBalance() {
        return balance;
    }
}
