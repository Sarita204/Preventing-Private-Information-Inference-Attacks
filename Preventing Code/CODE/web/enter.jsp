<%
	ServletContext context = getServletContext();
 String str= request.getParameter("setting");
 System.out.println(str);
 String st="public";
 if(str.equlasIgnoreCase(st))
 {
 response.sendRedirect("user.jsp");
 }else
 {
 response.sendRedirect("uploadpage1.jsp");
 }
 
%>