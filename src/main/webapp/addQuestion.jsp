<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Add Question</title>
<style>
body {
	margin: 0;
	padding: 0;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background: linear-gradient(to right, rgba(66, 133, 244, 0.85),
		rgba(52, 168, 83, 0.85)), url("images/bgimg.webp") no-repeat center
		center fixed;
	background-size: cover;
}

.container {
	width: 650px;
	margin: 60px auto;
	background: rgba(255, 255, 255, 0.95);
	padding: 40px 30px;
	border-radius: 15px;
	box-shadow: 0 6px 16px rgba(0, 0, 0, 0.2);
	animation: fadeIn 1s ease-in-out;
}

h2 {
	text-align: center;
	margin-bottom: 25px;
	font-size: 26px;
	color: #333;
}

input, select, textarea {
	width: 95%;
	padding: 12px;
	margin: 10px 0;
	border: 1px solid #ccc;
	border-radius: 8px;
	font-size: 15px;
	outline: none;
	transition: 0.3s;
}

input:focus, textarea:focus, select:focus {
	border-color: #4285F4;
	box-shadow: 0 0 8px rgba(66, 133, 244, 0.4);
}

textarea {
	min-height: 80px;
	resize: vertical;
}

button {
	display: block;
	width: 100%;
	padding: 12px;
	margin-top: 15px;
	background: linear-gradient(to right, #28a745, #34a853);
	border: none;
	border-radius: 30px;
	font-size: 16px;
	font-weight: bold;
	color: white;
	cursor: pointer;
	transition: 0.3s ease-in-out;
}

button:hover {
	background: linear-gradient(to right, #218838, #0f9d58);
	transform: scale(1.03);
}

@
keyframes fadeIn {from { opacity:0;
	transform: translateY(-30px);
}

to {
	opacity: 1;
	transform: translateY(0);
}
}
</style>
</head>
<body>
	<div class="container">
		<h2>➕ Add New Question</h2>
		<form action="AddQuestionServlet" method="post">
			<select name="topic" required>
				<option value="">-- Select Topic --</option>
				<option value="Java">Java</option>
				<option value="HTML">HTML</option>
				<option value="CSS">CSS</option>
				<option value="JavaScript">JavaScript</option>
			</select>

			<textarea name="question" placeholder="❓ Enter Question" required></textarea>
			<input type="text" name="option1" placeholder="🔹 Option 1" required>
			<input type="text" name="option2" placeholder="🔹 Option 2" required>
			<input type="text" name="option3" placeholder="🔹 Option 3" required>
			<input type="text" name="option4" placeholder="🔹 Option 4" required>

			<select name="correct_option" required>
				<option value="">-- ✅ Select Correct Option --</option>
				<option value="1">Option 1</option>
				<option value="2">Option 2</option>
				<option value="3">Option 3</option>
				<option value="4">Option 4</option>
			</select>

			<button type="submit">💾 Save Question</button>
		</form>
	</div>
</body>
</html>
