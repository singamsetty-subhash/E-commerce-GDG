package com.subhash.srv;

import java.io.IOException;
import java.io.InputStream;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.subhash.beans.UserBean;
import com.subhash.service.impl.UserServiceImpl;

@WebServlet("/UpdateProfileSrv")
@MultipartConfig(maxFileSize = 16177215)
public class UpdateProfileSrv extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();
		String userType = (String) session.getAttribute("usertype");
		String userName = (String) session.getAttribute("username");
		String password = (String) session.getAttribute("password");

		if (userType == null || !userType.equals("customer")) {
			response.sendRedirect("login.jsp?message=Access Denied, Login again!!");
			return;
		} else if (userName == null || password == null) {
			response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
			return;
		}

		String email = request.getParameter("email");
		String name = request.getParameter("name");
		Long mobile = Long.parseLong(request.getParameter("mobile"));
		String address = request.getParameter("address");
		int pinCode = Integer.parseInt(request.getParameter("pincode"));
		String newPassword = request.getParameter("password");

		UserBean updatedUser = new UserBean(name, mobile, email, address, pinCode, newPassword);

		Part part = request.getPart("image");
		InputStream imageStream = null;
		if (part != null && part.getSize() > 0) {
			imageStream = part.getInputStream();
			updatedUser.setImage(imageStream);
		}

		UserServiceImpl dao = new UserServiceImpl();
		String status = dao.updateUserProfile(email, updatedUser);

		if (status.contains("Successfully")) {
			// Update the session password in case it was changed
			session.setAttribute("password", newPassword);
		}

		RequestDispatcher rd = request.getRequestDispatcher("userProfile.jsp?message=" + status);
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}
