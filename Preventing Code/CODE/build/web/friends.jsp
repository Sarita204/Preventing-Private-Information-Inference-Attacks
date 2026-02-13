<%@ page  language="java" import="java.sql.*,databaseconnection.*" errorPage="" %>

<%
 String name = null,userid=null,id=null,fname=null;
 String rid=null; 
 int fid1=0;
try{

  
   Connection con;
   con =  databasecon.getconnection();  
   Statement st = con.createStatement();
 
   //fname=(String)session.getAttribute("fname");
   //sname=(String)session.getAttribute("sname");
   userid=(String)session.getAttribute("userid");
  
   String s = "select id,name,userid from reg where userid='"+userid+"'";
   
   ResultSet rs = st.executeQuery(s);
  
   if(rs.next())
   {
   id=rs.getString(1);
   name=rs.getString(2);
   userid=rs.getString(3);

  session.setAttribute("id",id);
   
   }
   else
   out.print("Please check your login credentials");
  
   
  %>

<html>
<head>
<meta http-equiv="content-type" content="text/html; charset=utf-8" />
<title>Preventing Private Information Inference Attacks</title>

<meta name="keywords" content="" />
<meta name="description" content="" />
<link href="default.css" rel="stylesheet" type="text/css" media="screen" />
<link href="styles.css" rel="stylesheet" type="text/css" media="screen" />

</head>
<body>
    <div style="position:absolute; left:790px; top:250px;">
             
        </div>
<!-- start header -->
<div id="header">
	<div id="logo">
		
    <h1><font size="+4" color="#01DF01">Preventing Private Information Inference Attacks</font></h1>
		
	</div>
	
</div>

 
 

<div class='cssmenu'>
<ul>
  <li class='active '> 
   <li><a href="userpage.jsp"><span>Home</span></a></li>
   
      <li><a href="friends.jsp"><span>Search Friends</span></a></li>
      <li><a href="index.jsp"><span>Logout</span></a></li>
</ul>


</div>
<div id="page">
<h2>It'z Me!&nbsp; 
       <font color="#FFFFCC"><font size="5"> <%=name%></font></font>
</h2>
		<div><img src="viewimage.jsp?id=<%=id%>" alt="" width="180" height="180" /></div>
		<%
 
}
catch(Exception e)
{
System.out.println(e);
}
%>
	<div id="leftbar" class="sidebar">
		<ul>
			<li>
				
				<ul>
					<br><br>
         <li><a href="friends.jsp"><font color="#D7DF01" size="3" style="font-family:Showcard Gothic">Find Friends</font></a></li>
		<li><a href="viewrequest.jsp"><font color="#D7DF01" size="3" style="font-family:Showcard Gothic">ViewFriendRequest</font></a></li>
       
		<li><a href="upload.jsp"><font color="#D7DF01" size="3" style="font-family:Showcard Gothic">Share Photo</font></a></li>
	    <li><a href="holder.jsp"><font color="#D7DF01" size="3" style="font-family:Showcard Gothic">FriendsList(Stakeholder)</font></a></li>
				</ul>
			</li>
			
			
			
		</ul>
	</div>
			
	
	</div>

<br><br>

	<div id="content">
	<!--fragment-2-->
		<div id="fragment-2" class="ui-tabs-panel ui-tabs-hide">
<div style="position:absolute; left:360px; top:240px;"><font color="#FFFFFF" size="5"><font color="red"> 
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Find Friends</font></font></div>
		<div style="position:absolute; left:450px; top:310px; width: 358px; height: 316px;">
		
		<fieldset>
      
    <legend><font color="#FF8000" size="4"><strong>Send Request</strong></font></legend>

		<%

	int fid=0;

 	Connection con2=null;
	Statement st2=null;
	ResultSet rs2=null;
	String status="Conform";
	String sql="select * from reg where id!='"+id+"'";
	try
	{
		Class.forName("com.mysql.jdbc.Driver");	
		con2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/socialnetwork","root","root");
		st2=con2.createStatement();
		rs2=st2.executeQuery(sql);
		while(rs2.next()){
				fid=rs2.getInt("id");
				fname=rs2.getString("name");
				rid=id+","+name+","+Integer.toString(fid)+","+fname;
				Connection con3=null;
				Statement st3=null;
				ResultSet rs3=null;
				
				String sql3="select * from request where id='"+id+"' and fid='"+fid+"'";
				try//try2
				{
					Class.forName("com.mysql.jdbc.Driver");	
					con3 = DriverManager.getConnection("jdbc:mysql://localhost:3306/socialnetwork","root","root");;
					st3=con3.createStatement();
					rs3=st3.executeQuery(sql3);
					
						if(rs3.next())
   						{%>
							

  							<p><%=fname%></p>
							<p><img src="viewimage.jsp?id=<%=fid%>" alt="" width="120" height="99" />
							<font color="#0101DF" size="3"><strong><%=rs3.getString("status")%></strong></font></p>
   
   						<%}
   						else{%>
   							<p><%=fname%></p>
							
      <p><img src="viewimage.jsp?id=<%=fid%>" alt="" width="120" height="99" /> 
        <a href="request.jsp?id=<%=rid%>"><font color="#0101DF" size="3"><strong>Send Request</strong></font></a></p>
      
						<%}
					
					}
					//end try2
				catch(Exception e3)
					{
						System.out.println(e3);
					}
					
				}
		
		}
catch(Exception ex)
	{
		System.out.println(ex);
	}
	  finally
	{
		con2.close();
		st2.close();
	}
 
%>
 </fieldset>
  </div>
		</div><!--end fragment-2-->
			
		</div>

	</div>
	<!-- end content -->
	<!-- start rightbar -->
	
	<!-- end rightbar -->
	<div style="clear: both;">&nbsp;</div>
</div>
<!-- end page -->


</body>
</html>
