<%@ page import=\"java.time.LocalTime\" %>
<%
    String name = \"Bruno\"; // update to preferred name if needed
    LocalTime now = LocalTime.now();
    boolean isMorning = now.isBefore(LocalTime.NOON);
    String greeting = isMorning ? \"Good morning\" : \"Good afternoon\";
%>
<!DOCTYPE html>
<html lang=\"en\">
<head>
    <meta charset=\"UTF-8\">
    <title>COMP367 Greeting</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 3rem; background: #f5f7fa; color: #1f2937; }
        .card { max-width: 540px; padding: 2rem 2.5rem; border-radius: 14px; background: white; box-shadow: 0 15px 35px rgba(15, 23, 42, 0.12); }
        h1 { margin: 0 0 0.6rem; font-size: 2rem; }
        p { margin: 0; font-size: 1.1rem; color: #4b5563; }
    </style>
</head>
<body>
<div class=\"card\">
    <h1><%= greeting %>, <%= name %>, Welcome to COMP367</h1>
    <p>The message updates automatically based on the current server time.</p>
</div>
</body>
</html>
