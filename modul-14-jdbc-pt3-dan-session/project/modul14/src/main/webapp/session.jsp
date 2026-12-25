<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Session Practicum</title>
</head>
<body>
    <h2>Session Praktikum</h2>
    <form method="post" action="LoginServlet">
        <input type="radio" name="sess" value="on" checked /> Create Session <br />
        <input type="radio" name="sess" value="off" /> Destroy Session <br /><br />
        <input type="submit" value="OK" />
    </form>
    <br />
    <%
        session = request.getSession();
        if (session.getAttribute("JSP session") == null) {
            out.print("session belum dibuat");
        } else {
            out.print("session telah dibuat, isi session: " + session.getAttribute("JSP session"));
        }
    %>
</body>
</html>