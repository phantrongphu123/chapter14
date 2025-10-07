<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Survey Form</title>
</head>
<body>
<h2>Survey Form</h2>
<form action="survey" method="post">
    <p>
        First Name: <input type="text" name="firstName" required>
    </p>
    <p>
        Last Name: <input type="text" name="lastName" required>
    </p>
    <p>
        Email: <input type="email" name="email" required>
    </p>
    <p>
        <input type="submit" value="Submit Survey">
    </p>
</form>
</body>
</html>
