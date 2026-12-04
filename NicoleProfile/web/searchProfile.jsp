<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List,com.mycompany.nicoleprofile.ProfileBean"%>
<% List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profiles"); String keyword = (String) request.getAttribute("keyword"); if (keyword == null) keyword = ""; %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>Search Student Profiles</title><link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css"></head>
<body><div class="container"><h1>Search Student Profiles</h1>
<form action="NewServlet" method="get"><input type="hidden" name="action" value="search"><label for="keyword">Search by Student ID or Name:</label><input type="text" id="keyword" name="keyword" value="<%= keyword %>" placeholder="Enter student ID or name" required><button type="submit">Search</button></form>
<% if (profiles != null) { %><h2>Search Results</h2><% if (profiles.isEmpty()) { %><p class="notice">No matching profiles found.</p><% } else { %>
<table><thead><tr><th>Student ID</th><th>Name</th><th>Programme</th><th>Email</th></tr></thead><tbody>
<% for (ProfileBean p : profiles) { %><tr><td><%= p.getStudentID() %></td><td><%= p.getName() %></td><td><%= p.getProgramme() %></td><td><%= p.getEmail() %></td></tr><% } %>
</tbody></table><% } } %>
<div class="actions"><a class="button" href="index.html">Back to Form</a><a class="button" href="NewServlet?action=list">View All Profiles</a></div>
</div></body></html>
