<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>
    <style>
        /* Background Styling */
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, rgba(66,133,244,0.8), rgba(52,168,83,0.8)), 
                        url("images/bgimg.webp") no-repeat center center fixed;
            background-size: cover;
        }

        /* Centered Container */
        .container {
            width: 420px;
            margin: 80px auto;
            background: rgba(255, 255, 255, 0.95);
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            text-align: center;
            animation: fadeIn 1s ease-in-out;
        }

        /* Title */
        .container h2 {
            margin-bottom: 20px;
            color: #333;
            font-size: 26px;
            letter-spacing: 1px;
        }

        /* Input Fields */
        input {
            width: 90%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 30px;
            outline: none;
            transition: 0.3s;
            font-size: 15px;
        }

        input:focus {
            border-color: #34A853;
            box-shadow: 0 0 8px rgba(52,168,83,0.4);
        }

        /* Button */
        button {
            display: block;
            background: linear-gradient(to right, #34A853, #4285F4);
            color: white;
            padding: 12px;
            margin: 20px auto;
            border: none;
            width: 95%;
            border-radius: 30px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s ease-in-out;
        }

        button:hover {
            background: linear-gradient(to right, #0F9D58, #3367D6);
            transform: scale(1.03);
        }

        /* Register Link */
        .container p {
            margin-top: 15px;
            font-size: 14px;
            color: #555;
        }

        .container a {
            color: #4285F4;
            text-decoration: none;
            font-weight: bold;
        }

        .container a:hover {
            text-decoration: underline;
        }

        /* Animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>📝 Student Registration</h2>
        <form action="RegisterServlet" method="post">
            <input type="text" name="name" placeholder="👤 Enter Name" required>
            <input type="email" name="email" placeholder="📧 Enter Email" required>
            <input type="password" name="password" placeholder="🔒 Enter Password" required>
            <button type="submit">Register</button>
        </form>
        <p>Already registered? <a href="login.jsp">Login here</a></p>
    </div>
</body>
</html>
