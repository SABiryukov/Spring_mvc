<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<body>
<h2>Tut mogla byt vacha reklama</h2>

<br>
<br>

<%--Yvajaemiy  ${param.employeeName}--%>
Your Name:${employee.name}
<br>
Your Surname: ${employee.surname}
<br>
Your Salary:  ${employee.salary}
<br>
Your Department: ${employee.department}
<br>
Your Car: ${employee.carBrand}
<br>
Language (s):
<ul>
    <c:forEach var="lang" items="${employee.languages}">
    <li>   ${lang}   </li>
        </c:forEach>

</body>
</html>
