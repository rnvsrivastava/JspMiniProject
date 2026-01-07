<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<sql:setDataSource var="datasource"
driver="com.mysql.cj.jdbc.Driver"
url="jdbc:mysql://127.0.0.1:3306/login_application"
user="root"
password="A.s.d.f.g@11"/>

<body>
	<sql:query var="customers" dataSource="${datasource}">
		select * from Customer
	</sql:query>
	<table border>
		<tr>
			<th> Customer Name </th>
			<th> Username </th>
			<th> Password </th>
			<th> Age </th> 
			<th> Email </th>
		</tr>
		<c:forEach var="customer" items="${customers.rows}">
			<tr>
				<td><c:out value="${customer.custName}"/></td>
				<td><c:out value="${customer.username}"/> </td>
				<td><c:out value="${customer.password}"/> </td>
				<td><c:out value="${customer.age}"/></td>
				<td><c:out value="${customer.email}"/></td>
			</tr>
		</c:forEach>
	</table>
</body>