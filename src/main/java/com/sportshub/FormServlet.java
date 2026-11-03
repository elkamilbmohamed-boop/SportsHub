// Author: Mohamed Elkamil
package com.sportshub;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/FormServlet")
public class FormServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // get the form data
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String favoriteTeam = request.getParameter("favoriteTeam");
        String experience = request.getParameter("experience");
        String[] notify = request.getParameterValues("notify");
        String[] content = request.getParameterValues("content");

        // store the data so the JSP can show it
        request.setAttribute("name", name);
        request.setAttribute("email", email);
        request.setAttribute("favoriteTeam", favoriteTeam);
        request.setAttribute("experience", experience);
        request.setAttribute("notify", notify);
        request.setAttribute("content", content);

        // send the user to the confirmation page
        getServletContext()
                .getRequestDispatcher("/registrationConfirm.jsp")
                .forward(request, response);
    }
}