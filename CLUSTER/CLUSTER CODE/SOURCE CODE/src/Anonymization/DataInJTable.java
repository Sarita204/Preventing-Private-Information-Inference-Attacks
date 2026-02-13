/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package Anonymization;

/**
 *
 * @author ibn
 */
/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
/**
 *
 * @author jp
 */
import java.awt.BorderLayout;
import java.awt.Dimension;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.Vector;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JTable;
import javax.swing.table.DefaultTableModel;
import javax.swing.table.TableColumn;

/**
 *
 * @author
 */
public class DataInJTable extends javax.swing.JFrame {
    //This Vector Of A String Vector will be used to hold data from
// database table to display in JTable.

    static Vector<Vector<String>> data = new Vector<Vector<String>>();
    static JTable table;

    public DataInJTable() throws ClassNotFoundException {
        super("Data Set");
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        JPanel topPanel = new JPanel();
        getContentPane().add(topPanel, BorderLayout.NORTH);
        Vector<String> headers = new Vector<String>();
        headers.add("Id");
        headers.add("Work");
        headers.add("Experience");
        headers.add("Empolyee year");
        headers.add("School");
        headers.add("Graudate");
        headers.add("Name of University");
        headers.add("Status");
        headers.add("Type of Work");
        headers.add("Position");
        headers.add("Color");
        headers.add("Citizen");
        headers.add("Sex");
        headers.add("College");
        headers.add("PG");
        headers.add("Timing");
        headers.add("Increment");
        headers.add("Posting");
        headers.add("Children");
        headers.add("Family Status");
        headers.add("Name");
        headers.add("Work");
        headers.add("Work Type");
        headers.add("Weight");
        headers.add("Identity");
        headers.add("Children Details");
        headers.add("Height");
        headers.add("Family Size");
        headers.add("Type");
        headers.add("Citizen");
        headers.add("City");
        headers.add("State");
        headers.add("Person Id");
        headers.add("Remark");
        headers.add("Adult Count");
        headers.add("Year of Experience");
        headers.add("Pay");
        headers.add("Basic Pay");
        headers.add("Age");
        headers.add("Zipcode");
        headers.add("ReZip");
        getData();
        //this is the model which contain actual body of JTable
        DefaultTableModel model = new DefaultTableModel(data, headers);
        table = new JTable(model);
        table.setAutoResizeMode(JTable.AUTO_RESIZE_ALL_COLUMNS);
        header_size();
        JScrollPane scroll = new JScrollPane(table);
        scroll.setHorizontalScrollBarPolicy(JScrollPane.HORIZONTAL_SCROLLBAR_AS_NEEDED);
        scroll.setVerticalScrollBarPolicy(JScrollPane.VERTICAL_SCROLLBAR_AS_NEEDED);
        getContentPane().add(scroll, BorderLayout.CENTER);
        pack();
        setResizable(true);
        setVisible(true);
        setBounds(00, 00, 1700, 500);
        //setBounds(00,00,00,00);

    }

    /**
     * Setting the particular Column Size in JTable
     */
    public static void header_size() {
        TableColumn column = table.getColumnModel().getColumn(0);
        column.setPreferredWidth(300);

        column = table.getColumnModel().getColumn(1);
        column.setPreferredWidth(550);
    }

    /**
     * Fetching Data From MySql Database and storing in a Vector of a Vector to
     * Display in JTable
     */
    private static void getData() throws ClassNotFoundException {
        // Enter Your MySQL Database Table name in below Select Query.
        String str = "select * from tests";
        Connection cn;
        ResultSet rs;
        Statement st;
        try {
            // Change the database name, hosty name,
            // port and password as per MySQL installed in your PC.
            Class.forName("com.mysql.jdbc.Driver");
            cn = DriverManager.getConnection("jdbc:mysql://"
                    + "localhost:3306/dataset", "root", "root");
            st = cn.createStatement();

            rs = st.executeQuery(str);

            while (rs.next()) {
                Vector<String> d = new Vector<String>();
                d.add(rs.getString("no"));
                d.add(rs.getString("pri"));
                d.add(rs.getString("a"));
                d.add(rs.getString("b"));
                d.add(rs.getString("c"));
                d.add(rs.getString("d"));
                d.add(rs.getString("e"));
                d.add(rs.getString("f"));
                d.add(rs.getString("g"));
                d.add(rs.getString("h"));
                d.add(rs.getString("i"));
                d.add(rs.getString("j"));
                d.add(rs.getString("k"));
                d.add(rs.getString("l"));
                d.add(rs.getString("m"));
                d.add(rs.getString("n"));
                d.add(rs.getString("o"));
                d.add(rs.getString("p"));
                d.add(rs.getString("q"));
                d.add(rs.getString("r"));
                d.add(rs.getString("s"));
                d.add(rs.getString("t"));
                d.add(rs.getString("u"));
                d.add(rs.getString("v"));
                // d.add(rs.getString("w"));
                d.add(rs.getString("x"));
                d.add(rs.getString("y"));
                d.add(rs.getString("z"));
                d.add(rs.getString("aa"));
                d.add(rs.getString("bb"));
                d.add(rs.getString("cc"));
                d.add(rs.getString("dd"));
                d.add(rs.getString("dd"));
                d.add(rs.getString("ee"));
                d.add(rs.getString("ff"));
                d.add(rs.getString("gg"));
                d.add(rs.getString("hh"));
                d.add(rs.getString("ii"));
                d.add(rs.getString("jj"));
                d.add(rs.getString("kk"));
                d.add(rs.getString("ll"));
                d.add(rs.getString("mm"));
                d.add(rs.getString("nn"));
                d.add(rs.getString("oo"));
               d.add(rs.getString("pp"));
                d.add(rs.getString("qq"));
                d.add(rs.getString("rr"));
                d.add("\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n");
                data.add(d);
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }
    }

    public static void main(String[] args) throws ClassNotFoundException {

        new DataInJTable();
    }

    /**
     * This method is called from within the constructor to initialize the form.
     * WARNING: Do NOT modify this code. The content of this method is always
     * regenerated by the Form Editor.
     */
    @SuppressWarnings("unchecked")
    // <editor-fold defaultstate="collapsed" desc="Generated Code">
    private void initComponents() {
        setDefaultCloseOperation(javax.swing.WindowConstants.EXIT_ON_CLOSE);
        javax.swing.GroupLayout layout = new javax.swing.GroupLayout(getContentPane());
        getContentPane().setLayout(layout);
        layout.setHorizontalGroup(
                layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                .addGap(0, 400, Short.MAX_VALUE));
        layout.setVerticalGroup(
                layout.createParallelGroup(javax.swing.GroupLayout.Alignment.LEADING)
                .addGap(0, 300, Short.MAX_VALUE));
        pack();
    }// </editor-fold>
    // Variables declaration - do not modify
    // End of variables declaration
}