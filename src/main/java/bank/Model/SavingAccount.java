package bank.Model;

import java.sql.Date;

public class SavingAccount {
    private int id;
    private String accountNo;
    private String name;
    private Date dateOfBirth;
    private String email;
    private String address;
    private String aadharNo;
    private String panNo;
    private String username;
    private String password;
    private String phoneNo;

    // Constructors
    public SavingAccount() {}

    public SavingAccount( String name, Date dateOfBirth, String email,
                          String address, String aadharNo, String panNo, String username,
                          String password, String phoneNo) {
        
        this.name = name;
        this.dateOfBirth = dateOfBirth;
        this.email = email;
        this.address = address;
        this.aadharNo = aadharNo;
        this.panNo = panNo;
        this.username = username;
        this.password = password;
        this.phoneNo = phoneNo;
    }
    

    public SavingAccount(int id, String accountNo, String name, Date dateOfBirth, String email, String address,
			String aadharNo, String panNo, String username, String password, String phoneNo) {
		super();
		this.id = id;
		this.accountNo = accountNo;
		this.name = name;
		this.dateOfBirth = dateOfBirth;
		this.email = email;
		this.address = address;
		this.aadharNo = aadharNo;
		this.panNo = panNo;
		this.username = username;
		this.password = password;
		this.phoneNo = phoneNo;
	}

	// Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getAccountNo() { return accountNo; }
    public void setAccountNo(String accountNo) { this.accountNo = accountNo; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public Date getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(Date dateOfBirth) { this.dateOfBirth = dateOfBirth; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getAadharNo() { return aadharNo; }
    public void setAadharNo(String aadharNo) { this.aadharNo = aadharNo; }

    public String getPanNo() { return panNo; }
    public void setPanNo(String panNo) { this.panNo = panNo; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getPhoneNo() { return phoneNo; }
    public void setPhoneNo(String phoneNo) { this.phoneNo = phoneNo; }

    @Override
    public String toString() {
        return "SavingAccount{" +
                "id=" + id +
                ", accountNo='" + accountNo + '\'' +
                ", name='" + name + '\'' +
                ", dateOfBirth=" + dateOfBirth +
                ", email='" + email + '\'' +
                ", address='" + address + '\'' +
                ", aadharNo='" + aadharNo + '\'' +
                ", panNo='" + panNo + '\'' +
                ", username='" + username + '\'' +
                ", password='******'" +  // Masking password for security
                ", phoneNo='" + phoneNo + '\'' +
                '}';
    }
}
