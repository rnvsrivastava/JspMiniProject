<%@page  import="myPack.InsertCustomer"%>
<jsp:useBean id="customer" class="myPack.Customer" scope="session"/>
<jsp:setProperty name="customer" property="*"/>

<%
	boolean flag = InsertCustomer.saveCustomer(customer);
	if(flag) 
		out.println("<h3>Customer added successfully</h3>");
%>
<a href="customer.html">Added New Customer</a>
<a href="DisplayCustomer.jsp">Display Customer Details</a> 