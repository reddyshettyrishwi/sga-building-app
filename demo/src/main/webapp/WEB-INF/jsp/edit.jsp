<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
<title>Edit Book</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: #f4f6f9;
    padding: 20px;
}

.card {
    max-width: 500px;
    margin: auto;
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
}

input, select {
    width: 100%;
    padding: 8px;
    margin: 10px 0;
    border-radius: 5px;
    border: 1px solid #ccc;
}

button {
    background: #ff9800;
    color: white;
    border: none;
    padding: 10px;
    width: 100%;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background: #e68900;
}
</style>
</head>

<body>

<div class="card">
<h2>Edit Book</h2>

<form action="/update" method="post">
    <input type="hidden" name="id" value="${book.id}">

    Title:
    <input name="title" value="${book.title}" required>

    Genre:
    <input name="genre" value="${book.genre}" required>

    Author:
    <select name="author.id">
        <c:forEach var="a" items="${authors}">
            <option value="${a.id}"
                <c:if test="${book.author.id == a.id}">selected</c:if>>
                ${a.name}
            </option>
        </c:forEach>
    </select>

    <button>Update Book</button>
</form>
</div>

</body>
</html>