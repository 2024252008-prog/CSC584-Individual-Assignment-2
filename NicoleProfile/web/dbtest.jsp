
<%@ page import="java.sql.Connection" %>
<%@ page import="com.mycompany.nicoleprofile.DBConnection" %>

<html>
<head>
    <title>Database Connection Test</title>
</head>
<body>

<h2>MySQL Connection Test</h2>

<%
    Connection conn = DBConnection.getConnection();

    if (conn != null) {
        out.println("<h3>Database Connected Successfully!</h3>");
        conn.close();
    } else {
        out.println("<h3>Database Connection Failed!</h3>");
    }
%>

</body>
</html>
