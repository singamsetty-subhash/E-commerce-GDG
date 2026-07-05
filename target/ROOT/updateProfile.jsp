<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page
	import="com.subhash.service.impl.*, com.subhash.service.*,com.subhash.beans.*,java.util.*"%>
<!DOCTYPE html>
<html>
<head>
<title>Update Profile</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body style="background-color: #E6F9E6;">

	<%
	/* Checking the user credentials */
	String userName = (String) session.getAttribute("username");
	String password = (String) session.getAttribute("password");

	if (userName == null || password == null) {
		response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
		return;
	}

	UserService dao = new UserServiceImpl();
	UserBean user = dao.getUserDetails(userName, password);
	if (user == null) {
		response.sendRedirect("userProfile.jsp?message=User details not found!");
		return;
	}
	%>

	<jsp:include page="header.jsp" />

	<div class="container">
		<div class="row" style="margin-top: 20px;">
			<form action="./UpdateProfileSrv" method="post" enctype="multipart/form-data" class="col-md-6 col-md-offset-3"
				style="border: 2px solid black; border-radius: 10px; background-color: #FFE5CC; padding: 20px;">
				<div style="font-weight: bold;" class="text-center">
					<h2 style="color: green;">Update Profile</h2>
				</div>
				<br/>
				
				<div class="form-group">
					<label for="name">Full Name</label>
					<input type="text" name="name" id="name" class="form-control" value="<%=user.getName()%>" required>
				</div>
				
				<div class="form-group">
					<label for="email">Email (Cannot be changed)</label>
					<input type="email" id="email" class="form-control" value="<%=user.getEmail()%>" disabled>
					<input type="hidden" name="email" value="<%=user.getEmail()%>">
				</div>
				
				<div class="form-group">
					<label for="mobile">Mobile Number</label>
					<input type="number" name="mobile" id="mobile" class="form-control" value="<%=user.getMobile()%>" required>
				</div>
				
				<div class="form-group">
					<label for="address">Address</label>
					<textarea name="address" id="address" class="form-control" rows="3" required><%=user.getAddress()%></textarea>
				</div>
				
				<div class="form-group">
					<label for="pincode">Pin Code</label>
					<input type="number" name="pincode" id="pincode" class="form-control" value="<%=user.getPinCode()%>" required>
				</div>
				
				<div class="form-group">
					<label for="password">Password</label>
					<input type="password" name="password" id="password" class="form-control" value="<%=user.getPassword()%>" required>
				</div>
				
				<div class="form-group">
					<label for="image">Profile Picture (Optional)</label>
					<input type="file" name="image" id="image" class="form-control" accept="image/*">
				</div>
				
				<div class="row text-center" style="margin-top: 20px;">
					<div class="col-md-6" style="margin-bottom: 5px;">
						<a href="userProfile.jsp" class="btn btn-danger btn-block">Cancel</a>
					</div>
					<div class="col-md-6">
						<button type="submit" class="btn btn-success btn-block">Update Profile</button>
					</div>
				</div>
			</form>
		</div>
	</div>

	<br><br><br>
	<%@ include file="footer.html"%>
</body>
</html>
