<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>

    <head>
        <meta charset="UTF-8"/>
        <title>BOOKS - LIST</title>
        <style>
            * {
                box-sizing: border-box;
                font-family: "Georgia", "Times New Roman", serif;
            }

            body {
                margin: 0;
                padding: 30px;
                background: #fffcf6;
                min-height: 100vh;
                color: #354024;
            }

            h1 {
                text-align: center;
                color: #2d5c04;
                letter-spacing: 2px;
                text-transform: uppercase;
                margin-bottom: 30px;
                text-shadow:
                        1px 1px 2px rgba(0, 0, 0, 0.25),
                        0 0 6px rgba(104, 92, 21, 0.35);
            }

            /* Messages */
            .msg {
                padding: 14px;
                margin-bottom: 20px;
                background: #E5D7C4;
                border-left: 6px solid #889063;
                border-radius: 12px;
            }

            .error {
                background: #CFBB99;
                border-left-color: #4C3D19;
            }

            /* New Book */
            p {
                text-align: right;
                margin-bottom: 20px;
            }

            p a {
                background: #354024;
                color: #E5D7C4;
                padding: 10px 20px;
                border-radius: 24px;
                text-decoration: none;
                font-weight: bold;
                letter-spacing: 1px;
                transition: all 0.3s ease;
                box-shadow: 0 6px 16px rgba(53, 64, 36, 0.35);
            }

            p a:hover {
                background: #4C3D19;
                box-shadow: 0 10px 24px rgba(53, 64, 36, 0.45);
                transform: translateY(-1px);
            }

            /* Table */
            table {
                width: 100%;
                border-collapse: collapse;
                background: #f1e5da;
                border-radius: 18px;
                overflow: hidden;
                box-shadow:
                        0 8px 20px rgba(53, 64, 36, 0.18),
                        0 2px 6px rgba(53, 64, 36, 0.12);
            }

            th {
                background: #354024;
                color: #ffffff;
                padding: 14px;
                text-transform: uppercase;
            }

            td {
                padding: 14px;
                border-bottom: 1px solid #CFBB99;
            }

            tr:hover {
                background: #CFBB99;
            }

            /* Actions */
            .actions a {
                display: inline-block;
                padding: 6px 16px;
                margin-right: 8px;
                border-radius: 20px;
                font-size: 13px;
                font-weight: bold;
                text-decoration: none;
                background: #889063;
                color: #354024;
            }

            .actions a:hover {
                background: #354024;
                color: #E5D7C4;
            }

            .actions a:last-child {
                background: #42502a;
                color: #ffffff;
            }

            .actions a:last-child:hover {
                background: #354024;
                color: #ffffff;
            }
            th,
            td {
                text-align: center;
            }
        </style>
<%--        <style>--%>
<%--            table { border-collapse: collapse; width: 100%}--%>
<%--            th, td { border: 1px solid #ccc; padding: 8px}--%>
<%--            th { text-align: left; }--%>
<%--            .actions a { margin-right: 8px;}--%>
<%--            .msg { padding: 10px; margin: 10px 0; background: #f5f5f5; border: 1px solid #ddd;}--%>
<%--            .error { background: #ffe8e8; border-color: #ffb3b3;}--%>
<%--        </style>--%>

    </head>
    <body>
        <h1> BOOKS </h1>
        <c:if test="${not empty error}">
            <div class="msg error"><c:out value="${error}"/></div>
        </c:if>
        <p>
            <a href="${pageContext.request.contextPath}/books?action=new">New Book</a>
        </p>

        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Author</th>
                <th>Price</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>

            <c:choose>
                <c:when test="${empty books}">
                    <tr>
                        <td colspan="5">No records found.</td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="b" items="${books}">
                        <tr>
                            <td><c:out value="${b.id}"/></td>
                            <td><c:out value="${b.title}"/></td>
                            <td><c:out value="${b.author}"/></td>
                            <td><c:out value="${b.price}"/></td>
                            <td class="actions">
                                <a href="${pageContext.request.contextPath}/books?action=edit&id=${b.id}">Edit</a>
                                <a href="${pageContext.request.contextPath}/books?action=delete&id=${b.id}"
                                   onclick="return confirm('Are you sure you want to delete this record?');">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>

            </tbody>
        </table>
    </body>

</html>