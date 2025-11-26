package ev;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Dbconnection {

		public static Connection con=null;
		public static Connection connect(){
			try{
				Class.forName("com.mysql.jdbc.Driver");
			System.out.println("Driver loaded");
				con=DriverManager.getConnection("jdbc:mysql://localhost:3308/ev_chargdb","root","");
				System.out.println("Connection Established");
			}
			catch(ClassNotFoundException e){
				e.printStackTrace();
			}
			catch(SQLException e){
				e.printStackTrace();
			}
			return(con);
		}

	}
