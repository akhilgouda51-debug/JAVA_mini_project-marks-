<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.util.DatabaseUtil" %>
<%@ page import="com.dao.MarkDAO" %>
<%@ page import="com.model.StudentMark" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Database Connection Test</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
        }
        .container {
            max-width: 900px;
            margin: 50px auto;
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        h1 {
            color: #667eea;
            text-align: center;
        }
        .success {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 8px;
            margin: 20px 0;
        }
        .error {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 8px;
            margin: 20px 0;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #667eea;
            color: white;
        }
        .back-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔌 Database Connection Test</h1>
        
        <%
        boolean connectionSuccess = false;
        String errorMessage = "";
        
        try {
            // Test 1: Direct connection
            out.println("<div class='success'>✓ Testing direct database connection...</div>");
            Connection conn = DatabaseUtil.getConnection();
            if (conn != null && !conn.isClosed()) {
                out.println("<div class='success'>✓ Database connection SUCCESSFUL!</div>");
                connectionSuccess = true;
                conn.close();
            }
        } catch (Exception e) {
            errorMessage = e.getMessage();
            out.println("<div class='error'>✗ Database connection FAILED!<br>Error: " + errorMessage + "</div>");
        }
        
        if (connectionSuccess) {
            try {
                // Test 2: DAO operations
                out.println("<div class='success'>✓ Testing DAO operations...</div>");
                MarkDAO dao = new MarkDAO();
                List<StudentMark> students = dao.getAllStudents();
                
                if (students != null && !students.isEmpty()) {
                    out.println("<div class='success'>✓ Successfully retrieved " + students.size() + " students from database!</div>");
                    %>
                    
                    <h2>Student Records in Database:</h2>
                    <table>
                        <thead>
                            <tr>
                                <th>Student ID</th>
                                <th>Student Name</th>
                                <th>Subject</th>
                                <th>Marks</th>
                                <th>Exam Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for(StudentMark s : students) { %>
                            <tr>
                                <td><%= s.getStudentId() %></td>
                                <td><%= s.getStudentName() %></td>
                                <td><%= s.getSubject() %></td>
                                <td><%= s.getMarks() %></td>
                                <td><%= s.getExamDate() %></td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                    
                    <%
                } else {
                    out.println("<div class='error'>✗ No records found in database!</div>");
                }
            } catch (Exception e) {
                out.println("<div class='error'>✗ DAO test FAILED!<br>Error: " + e.getMessage() + "</div>");
            }
        }
        %>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="index.jsp" class="back-btn">← Back to Dashboard</a>
        </div>
    </div>
</body>
</html>