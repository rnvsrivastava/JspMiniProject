package myPack;
import java.sql.*;
public class InsertCustomer {
	public static boolean saveCustomer(Customer customer) {
		int n=0;
		String custName = customer.getCustName();
		String username = customer.getUsername();
		String password = customer.getPassword();
		String email = customer.getEmail();
		int age = customer.getAge(); 
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://127.0.0.1:3306/login_application", "root", "A.s.d.f.g@11");
			PreparedStatement st = con.prepareStatement("insert into Customer values('"+custName+"', '"+username+"', '"+password+"', '"+email+"', '"+age+"')");
			n = st.executeUpdate();
		}
		catch(Exception e){
			System.out.println(e);
		}
		if(n==1)
			return true;
		else 
			return false;
	}
}
