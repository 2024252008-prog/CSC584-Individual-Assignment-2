<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.nicoleprofile.ProfileBean"%>
<% ProfileBean profile = (ProfileBean) request.getAttribute("profile"); %>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Saved Student Profile</title><link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css"></head>
<body><div class="container">
<h1>Profile Saved Successfully</h1>
<p style="text-align:center">The following profile information has been stored in the database.</p>
<% if (profile != null) { %>
<div class="profile-item"><div class="label">Name</div><div class="value"><%= profile.getName() %></div></div>
<div class="profile-item"><div class="label">Student ID</div><div class="value"><%= profile.getStudentID() %></div></div>
<div class="profile-item"><div class="label">Programme</div><div class="value"><%= profile.getProgramme() %></div></div>
<div class="profile-item"><div class="label">Email</div><div class="value"><%= profile.getEmail() %></div></div>
<div class="profile-item"><div class="label">Hobbies</div><div class="value"><%= profile.getHobbies() %></div></div>
<div class="profile-item"><div class="label">Short Self-Introduction</div><div class="value"><%= profile.getIntroduction() %></div></div>
<% } else { %><p class="notice">No profile information was provided.</p><% } %>
<div class="actions"><a class="button" href="index.html">Add Another Profile</a><a class="button" href="NewServlet?action=list">View All Profiles</a></div>
</div></body></html>
