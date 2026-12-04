<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>System Error</title><link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css"></head>
<body><div class="container"><h1>Unable to Complete Request</h1><p class="notice"><%= request.getAttribute("errorMessage") == null ? "An unexpected error occurred." : request.getAttribute("errorMessage") %></p><div class="actions"><a class="button" href="index.html">Return to Home</a></div></div></body></html>
