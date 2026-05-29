<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<body>
<h2>Employee Details</h2>
<br>
<br>

<%--@elvariable id="employee" type=""--%>

    <form:form action="showDetails" modelAttribute="employee" method="POST">

    Name <form:input path="name"/>
    <form:errors path="name"/>
    <br><br>
    Surname <form:input path="surname"/>
    <br><br>
    Salary <form:input path="salary"/>
    <br><br>
    Department <form:select path="department">
    <form:option value="Information Technology" label="IT"/>
    <form:option value="Human Resources" label="HR"/>
    <form:option value="Sales" label="Sales"/>
</form:select>
    <br><br>
    Which car do you wont?
    <br>
    Honda <form:radiobutton path="carBrand" value="Honda Freed"/>
    BMW <form:radiobutton path="carBrand" value="M5"/>
    Mersedes <form:radiobutton path="carBrand" value="ML"/>
    <br><br>
    Foreign Language (s)?
    EN <form:checkbox path="languages" value="English"/>
    FR <form:checkbox path="languages" value="France"/>
    DE <form:checkbox path="languages" value="Doutch"/>


    <input type="submit" value="OK">

</form:form>


</body>
</html>
