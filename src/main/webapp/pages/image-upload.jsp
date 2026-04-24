<%--
  Created by IntelliJ IDEA.
  User: pc
  Date: 4/24/2026
  Time: 11:11 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<P style="color:red;">${error}</P>
<P style="color:green;">${success}</P>
<form method="post" action="image" enctype="multipart/form-data">
    Name: <input type="text" name="name">
    <input type="file" name="image">
    <button>Submit</button>
</form>

</body>
</html>
