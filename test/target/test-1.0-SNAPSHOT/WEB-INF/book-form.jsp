<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Book - Form</title>
    <style>
        * {
            box-sizing: border-box;
            font-family: "Georgia", "Times New Roman", serif;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: #fffcf6;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: #354024;
        }

        form {
            background: #E5D7C4;
            padding: 34px;
            width: 480px;
            border-radius: 22px;
            box-shadow:
                    0 18px 40px rgba(53, 64, 36, 0.30),
                    0 6px 12px rgba(53, 64, 36, 0.20);
        }

        h1 {
            margin-bottom: 18px;
            text-align: center;
            letter-spacing: 2px;
            color: #2d5c04;
            text-transform: uppercase;
            text-shadow:
                    1px 1px 2px rgba(0, 0, 0, 0.25),
                    0 0 6px rgba(104, 92, 21, 0.35);
        }

        /* Messages */
        .msg {
            padding: 14px;
            margin-bottom: 15px;
            background: #CFBB99;
            border-left: 6px solid #889063;
            border-radius: 12px;
        }

        .error {
            border-left-color: #4C3D19;
        }

        /* Fields */
        .field {
            margin: 16px 0;
        }

        label {
            font-weight: bold;
            color: #577512;
        }

        input {
            width: 100%;
            padding: 10px;
            border-radius: 14px;
            border: 1px solid #889063;
            background: #FAF7F1;
        }

        input:focus {
            outline: none;
            border-color: #5f8522;
        }

        /* Buttons */
        .actions {
            margin-top: 22px;
            display: flex;
            justify-content: space-between;
        }

        button {
            background: #455c22;
            color: #ffffff;
            border: none;
            padding: 10px 26px;
            border-radius: 26px;
            font-weight: bold;
            letter-spacing: 1px;
            cursor: pointer;
            box-shadow: 0 6px 16px rgba(53, 64, 36, 0.35);
            transition: all 0.3s ease;
        }

        button:hover {
            background: #4C3D19;
            box-shadow: 0 10px 24px rgba(53, 64, 36, 0.45);
            transform: translateY(-1px);
        }

        .actions a {
            color: #354024;
            font-weight: bold;
            text-decoration: none;
        }

    </style>
<%--    <style>--%>
<%--        .field { margin: 10px 0; }--%>
<%--        label { display: inline-block; width: 90px; }--%>
<%--        input { padding: 6px; width: 320px; }--%>
<%--        .actions { margin-top: 14px; }--%>
<%--        .msg { padding: 10px; margin: 10px 0; background: #f5f5f5; border: 1px solid #ddd; }--%>
<%--        .error { background: #ffe8e8; border-color: #ffb3b3; }--%>
<%--    </style>--%>

</head>
    <body>

        <c:set var="isUpdate" value="${formAction == 'update'}"/>

        <h1>
            <c:choose>
                <c:when test="${isUpdate}">Edit Book</c:when>
                <c:otherwise>New Book</c:otherwise>
            </c:choose>
        </h1>

        <c:if test="${not empty error}">
            <div class="msg error"><c:out value="${error}"/></div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/books">
            <input type="hidden" name="action" value="${formAction}"/>

            <c:if test="${isUpdate}">
                <input type="hidden" name="id" value="${book.id}"/>
                <div class="field">
                    <label>ID:</label>
                    <span><c:out value="${book.id}"/></span>
                </div>
            </c:if>

            <div class="field">
                <label>Title:</label>
                <input type="text" name="title" value="${book.title}" maxlength="120" required/>
            </div>

            <div class="field">
                <label>Author:</label>
                <input type="text" name="author" value="${book.author}" maxlength="120"  required/>
            </div>

            <div class="field">
                <label>Price:</label>
                <input type="number" name="price" value="${book.price}" step="0.01" min="0" required/>
            </div>

            <div class="actions">
                <button type="submit">Save</button>
                <a href="${pageContext.request.contextPath}/books">Cancel</a>
            </div>
        </form>
    </body>
</html>