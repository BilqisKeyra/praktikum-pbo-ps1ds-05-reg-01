<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="classes.JDBC"%>
<!DOCTYPE html>
<html>
<head>
    <title>Daftar Barang</title>
</head>
<body>
    <h2>Daftar Barang</h2>
    <a href="tambahbarang.jsp">+ Tambah Barang</a>
    <br /><br />
    <table border="1">
        <tr>
            <td>ID</td>
            <td>Nama</td>
            <td>Aksi</td>
        </tr>
        <%
        JDBC db = new JDBC();
        if (db.isConnected) {
            ResultSet rs = db.getData("select * from barang");
            while (rs.next()) {
                out.print("<tr>");
                out.print("<td>" + rs.getInt("id") + "</td>");
                out.print("<td>" + rs.getString("nama") + "</td>");
                out.print("<td><a href='BarangServlet?m=del&id=" + rs.getInt("id") + "'>Delete</a></td>");
                out.print("</tr>");
            }
            db.disconnect();
        } else {
            out.print(db.message + "<br />");
        }
        %>
    </table>
</body>
</html>