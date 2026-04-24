package com.bank.servlet;

import com.bank.ejb.BankRemote;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import javax.naming.InitialContext;
import javax.naming.NamingException;
import java.io.IOException;

@WebServlet("/bank")
public class BankServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        BankRemote bankBean = (BankRemote) session.getAttribute("bankBean");

        if (bankBean == null) {
            try {
                InitialContext ic = new InitialContext();
                // Portable JNDI name for EJB without interface resolution might need full java:global,
                // but java:module/BankBean is typically safe for beans in the same module.
                bankBean = (BankRemote) ic.lookup("java:module/BankBean!com.bank.ejb.BankRemote");
                session.setAttribute("bankBean", bankBean);
            } catch (NamingException e) {
                throw new ServletException("Could not lookup BankBean", e);
            }
        }

        String action = request.getParameter("action");
        String amountStr = request.getParameter("amount");
        double amount = 0;

        if (amountStr != null && !amountStr.trim().isEmpty()) {
            try {
                amount = Double.parseDouble(amountStr);
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid amount entered.");
            }
        }

        if (request.getAttribute("error") == null) {
            if ("deposit".equalsIgnoreCase(action)) {
                boolean success = bankBean.deposit(amount);
                if (!success) {
                    request.setAttribute("error", "Deposit failed. Amount must be positive.");
                } else {
                    request.setAttribute("message", "Successfully deposited $" + amount);
                }
            } else if ("withdraw".equalsIgnoreCase(action)) {
                boolean success = bankBean.withdraw(amount);
                if (!success) {
                    request.setAttribute("error", "Withdrawal failed. Insufficient funds or invalid amount.");
                } else {
                    request.setAttribute("message", "Successfully withdrew $" + amount);
                }
            }
        }

        request.setAttribute("balance", bankBean.getBalance());
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        BankRemote bankBean = (BankRemote) session.getAttribute("bankBean");
        
        if (bankBean == null) {
            try {
                InitialContext ic = new InitialContext();
                bankBean = (BankRemote) ic.lookup("java:module/BankBean!com.bank.ejb.BankRemote");
                session.setAttribute("bankBean", bankBean);
            } catch (NamingException e) {
                throw new ServletException("Could not lookup BankBean", e);
            }
        }
        
        request.setAttribute("balance", bankBean.getBalance());
        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
