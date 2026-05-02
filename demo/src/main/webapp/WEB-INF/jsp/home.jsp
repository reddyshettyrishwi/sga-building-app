<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
<title>Books Management</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: #f4f6f9;
    margin: 0;
    padding: 20px;
}

h2 {
    color: #333;
}

.container {
    max-width: 900px;
    margin: auto;
}

.card {
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    margin-bottom: 20px;
}

input, select {
    padding: 8px;
    margin: 5px 10px 10px 0;
    border-radius: 5px;
    border: 1px solid #ccc;
}

button {
    background: #4CAF50;
    color: white;
    border: none;
    padding: 10px 15px;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background: #45a049;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #4CAF50;
    color: white;
    padding: 10px;
}

td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
}

tr:hover {
    background: #f1f1f1;
}

a {
    text-decoration: none;
    color: #2196F3;
    font-weight: bold;
}

a:hover {
    color: #0b7dda;
}
</style>
</head>

<body>

<div class="container">

<div class="card">
<h2>Add Book</h2>

<form action="/add" method="post">
    Title: <input name="title" required>
    Genre: <input name="genre" required>

    Author:
    <select name="author.id" required>
        <option value="">Select Author</option>
        <c:forEach var="a" items="${authors}">
            <option value="${a.id}">${a.name}</option>
        </c:forEach>
    </select>

    <button>Add Book</button>
</form>
</div>

<div class="card">
<h2>All Books</h2>

<table>
<tr>
    <th>Title</th>
    <th>Genre</th>
    <th>Author</th>
    <th>Action</th>
</tr>

<c:forEach var="b" items="${books}">
<tr>
    <td>${b.title}</td>
    <td>${b.genre}</td>
    <td>${b.author.name}</td>
    <td><a href="/edit/${b.id}">Edit</a></td>
</tr>
</c:forEach>

</table>
</div>

</div>

</body>
</html>