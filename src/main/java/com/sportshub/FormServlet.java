// Author: Mohamed Elkamil
package com.sportshub;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.apache.commons.validator.routines.EmailValidator;

// Handles the Sports Hub fan sign-up form: checks the info and
// shows the confirmation page or sends the fan back with an error.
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

        // store the data so the JSP pages can show it
        request.setAttribute("name", name);
        request.setAttribute("email", email);
        request.setAttribute("favoriteTeam", favoriteTeam);
        request.setAttribute("experience", experience);
        request.setAttribute("notify", notify);
        request.setAttribute("content", content);

        // check the form data before accepting it
        String message = validate(name, email, favoriteTeam, experience);

        String url;
        if (message != null) {
            // something is wrong, send them back to the form
            request.setAttribute("message", message);
            url = "/index.jsp";
        } else {
            // everything is good, show the confirmation page
            url = "/registrationConfirm.jsp";
        }

        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }

    // returns an error message, or null if everything is valid
    private String validate(String name, String email,
            String favoriteTeam, String experience) {

        if (name == null || name.trim().isEmpty()) {
            return "Please enter your name.";
        }
        // use the Commons Validator library to check the email
        if (email == null || !EmailValidator.getInstance().isValid(email.trim())) {
            return "Please enter a valid email address, like name@email.com.";
        }
        if (favoriteTeam == null || favoriteTeam.isEmpty()) {
            return "Please select your favorite team.";
        }
        if (experience == null) {
            return "Please choose your experience level.";
        }
        return null;
    }
}