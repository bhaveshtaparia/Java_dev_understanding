<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- JSP comment: will NOT appear in HTML output --%>
<!DOCTYPE html>
<html>
<head>
    <title>Basic JSP Example</title>
</head>
<body>

<h2>JSP Basic Example</h2>

<%
    // Scriptlet code: executes on server side
    String name = "B";
    int age = 21; // fixed initialization
%>

<p>Hello, <% out.print(name); %>!</p>
<p>You are <%= age %> years old.</p>

<%!
    // Declaration block: fields or methods
    int counter = 0;

    public int incrementCounter() {
        counter++;
        return counter;
    }
%>

<p>Counter value: <%= incrementCounter() %></p>

</body>
</html>
