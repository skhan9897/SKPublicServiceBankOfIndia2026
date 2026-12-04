package com.skpublicservicebankofindia.desktop.model;

import java.math.BigDecimal;

public class Account {
    private long accountId;
    private String accountNumber;
    private long customerId;
    private int typeId;
    private String typeName;
    private int branchId;
    private String branchIfsc;
    private BigDecimal availableBalance;
    private BigDecimal ledgerBalance;
    private String status;

    public long getAccountId() { return accountId; }
    public void setAccountId(long accountId) { this.accountId = accountId; }

    public String getAccountNumber() { return accountNumber; }
    public void setAccountNumber(String accountNumber) { this.accountNumber = accountNumber; }

    public long getCustomerId() { return customerId; }
    public void setCustomerId(long customerId) { this.customerId = customerId; }

    public int getTypeId() { return typeId; }
    public void setTypeId(int typeId) { this.typeId = typeId; }

    public String getTypeName() { return typeName; }
    public void setTypeName(String typeName) { this.typeName = typeName; }

    public int getBranchId() { return branchId; }
    public void setBranchId(int branchId) { this.branchId = branchId; }

    public String getBranchIfsc() { return branchIfsc; }
    public void setBranchIfsc(String branchIfsc) { this.branchIfsc = branchIfsc; }

    public BigDecimal getAvailableBalance() { return availableBalance; }
    public void setAvailableBalance(BigDecimal availableBalance) { this.availableBalance = availableBalance; }

    public BigDecimal getLedgerBalance() { return ledgerBalance; }
    public void setLedgerBalance(BigDecimal ledgerBalance) { this.ledgerBalance = ledgerBalance; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
