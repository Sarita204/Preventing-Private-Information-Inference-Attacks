<%@ page  language="java" import="java.sql.*,databaseconnection.*" errorPage="" %>

<%
try{

   String fname = null,sname=null,userid=null,id=null;
   Connection con;
   con =  databasecon.getconnection();  
   Statement st = con.createStatement();
 	int pid=(Integer)(session.getAttribute("pid"));
   //fname=(String)session.getAttribute("fname");
   //sname=(String)session.getAttribute("sname");
   userid=(String)session.getAttribute("userid");
  
   String s = "select id,fname,sname,userid from reg where userid='"+userid+"'";
   
   ResultSet rs = st.executeQuery(s);
  
   if(rs.next())
   {
   id=rs.getString(1);
   fname=rs.getString(2);
   sname=rs.getString(3);
   userid=rs.getString(4);
   System.out.println(fname);
   System.out.println(sname);
  session.setAttribute("fname1",fname);
  session.setAttribute("sname1",sname);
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
<script language="JavaScript">
function validation()

{
var a = document.f1.setting.value;
if(document.f1.setting.selectedIndex==0)
{
alert("Please select The Settings");
document.f1.setting.focus();
return false;
}
}
</script>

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
   <li><a href='#'><span>Tagged</span></a></li>
   
      <li><a href="friends.jsp"><span>Search Friends</span></a></li>
  <li><a href=""><span>Share</span></a></li>
</ul>
</div>
<div id="page">
<h2>It'z Me!&nbsp; 
       <font color="#FFFFCC"><font size="5"> <%=fname%></font></font>
        
        <font color="#FFFFCC"><font size="5"><%=sname%></font></font></h2>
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
        <li><a href="upload.jsp"><font color="#D7DF01" size="3" style="font-family:Showcard Gothic">Upload Image</font></a></li>
		<li><a href="upload.jsp"><font color="#D7DF01" size="3" style="font-family:Showcard Gothic">Share Photo</font></a></li>
	    <li><a href="holder.jsp"><font color="#D7DF01" size="3" style="font-family:Showcard Gothic">FriendsList(Stakeholder)</font></a></li>
				</ul>
			</li>
			
			
			
		</ul>
	</div>
			
	
	</div>

<br><br>

	<div id="content">
	<div style="position:absolute; left:400px; top:240px;"><font color="#FFFFFF" size="5"><font color="red"> 
     Share Image</font></font></div>
		<div id="fragment-2" class="ui-tabs-panel ui-tabs-hide">
<div style="position:absolute; left:400px; top:331px; width: 358px; height: 140px;">
		<form name="f1" ENCTYPE="multipart/form-data" action="uploadpage1.jsp" method="post" >
		<fieldset>
      
   <legend><font color="#FF8000"><strong><font size="4">Image</font></strong></font></legend>
		<table align="center" height="340">
			<tr><td>Photo id:&nbsp;&nbsp;&nbsp;<%=(Integer)(session.getAttribute("pid"))%></td></tr>
			<tr></tr>
			<tr></tr>
			<tr><td>You are the owner of this photo</td></tr>
			<tr></tr>
			<tr></tr>
			<tr><td height="202"><img src="view.jsp?id=<%=(Integer)(session.getAttribute("pid"))%>" alt="" width="250" height="200" /></td></tr>
			<tr></tr>
			<tr></tr>
			<tr><td height="38"><select name="setting">
					<option value="select">--Select Settings To ShareImage--</option>
					<option value="private">private</option>
					<option value="public">public</option>
					</select>
			</td></tr>
			<tr></tr>
			<tr></tr>
			<tr><td><input name="submit" type="submit" class="button2" value="Save privacy settings"/></td></tr>
		</table>
</fieldset>
		</form>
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
