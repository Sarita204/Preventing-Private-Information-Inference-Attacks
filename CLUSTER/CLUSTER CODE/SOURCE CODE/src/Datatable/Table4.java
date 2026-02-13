/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package Datatable;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Vector;

/**
 *
 * @author m
 */
public class Table4 {
    public Connection dbConnection()throws Exception
{
Class.forName("com.mysql.jdbc.Driver");
         Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/dataset", "root", "root");
                   System.out.println("database connected");
return conn;
}
    /**
* This method will load vector of vector of string and load all the data in
* the vector
* @return vector of vector of string
* @throws java.lang.Exception
*/
public Vector getEmployee()throws Exception
{
Vector<Vector<String>> employeeVector = new Vector<Vector<String>>();

Connection conn = dbConnection();
PreparedStatement pre = conn.prepareStatement("select * from tests");

ResultSet rs = pre.executeQuery();

while(rs.next())
{
Vector<String> employee = new Vector<String>();
employee.add(rs.getString(1)); //Empid
employee.add(rs.getString(2)); //name
employee.add(rs.getString(3)); //position
employee.add(rs.getString(4)); 
employee.add(rs.getString(5)); //Empid
employee.add(rs.getString(6)); //name
employee.add(rs.getString(7)); //position
employee.add(rs.getString(8)); 
employee.add(rs.getString(9)); //Empid
employee.add(rs.getString(10)); //name
employee.add(rs.getString(11)); //position
employee.add(rs.getString(12)); 
employee.add(rs.getString(13)); //Empid
employee.add(rs.getString(14)); //name
employee.add(rs.getString(15)); //position
employee.add(rs.getString(16)); 
employee.add(rs.getString(17)); //Empid
employee.add(rs.getString(18)); //name
employee.add(rs.getString(19)); //position
employee.add(rs.getString(20)); 
//employee.add(rs.getString(21));
employee.add(rs.getString(43)); //position
employee.add(rs.getString(44)); 
employee.add(rs.getString(45));





employeeVector.add(employee);
}
/*Close the connection after use (MUST)*/
if(conn!=null)
conn.close();

return employeeVector;

}
    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
        // TODO code application logic here
    }


}
