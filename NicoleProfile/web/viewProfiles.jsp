<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List,com.mycompany.nicoleprofile.ProfileBean"%>
<% List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profiles"); %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>All Student Profiles</title><link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css"></head>
<body><div class="container"><h1>All Student Profiles</h1>
<p style="text-align:center">Profiles currently stored in StudentProfilesDB.</p>
<% if (profiles == null || profiles.isEmpty()) { %><p class="notice">No profiles have been saved yet.</p><% } else { %>
<table><thead><tr><th>Student ID</th><th>Name</th><th>Programme</th><th>Email</th><th>Hobbies</th><th>Introduction</th></tr></thead><tbody>
<% for (ProfileBean p : profiles) { %><tr><td><%= p.getStudentID() %></td><td><%= p.getName() %></td><td><%= p.getProgramme() %></td><td><%= p.getEmail() %></td><td><%= p.getHobbies() %></td><td><%= p.getIntroduction() %></td></tr><% } %>
</tbody></table><% } %>
<div class="actions"><a class="button" href="index.html">Back to Form</a><a class="button" href="searchProfile.jsp">Search Profiles</a></div>
</div></body></html>
