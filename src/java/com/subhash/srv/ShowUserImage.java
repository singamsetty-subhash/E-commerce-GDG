package com.subhash.srv;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.subhash.service.impl.UserServiceImpl;

@WebServlet("/ShowUserImage")
public class ShowUserImage extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		UserServiceImpl dao = new UserServiceImpl();
		byte[] image = dao.getUserImage(email);

		if (image == null || image.length == 0) {
			response.sendRedirect("images/subbu.jpg");
			return;
		}

		ServletOutputStream sos = response.getOutputStream();
		sos.write(image);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}
