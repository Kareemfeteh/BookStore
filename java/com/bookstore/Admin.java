package com.bookstore;
public class Admin {
String UName ;
String Password ;
public Admin(String uName, String password) {
	super();
	UName = uName;
	Password = password;
}
public String getUName() {
	return UName;
}
public void setUName(String uName) {
	UName = uName;
}
public String getPassword() {
	return Password;
}
public void setPassword(String password) {
	Password =password;
}


}