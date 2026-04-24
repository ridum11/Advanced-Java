
package com.learninglog.learninglogproject.user.controller;

import com.learninglog.learninglogproject.user.model.User;
import com.learninglog.learninglogproject.user.model.dao.UserDao;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RequestDispatcher rd = req.getRequestDispatcher("pages/register.jsp");
        rd.forward(req, resp);
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RequestDispatcher rd = req.getRequestDispatcher("pages/register.jsp");
        String name = req.getParameter("fullname");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if(name.isEmpty() || email.isEmpty() || password.isEmpty()){
            String message = "Kripaya sabai khali thau bharnu hola!";
            req.setAttribute("error",message);
            rd.forward(req,resp);
        }
        UserDao dao = new UserDao();
        User userObj = new User();
        userObj.setName(name);
        userObj.setEmail(email);

        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
        userObj.setPassword(hashedPassword);
        try{
            boolean isInserted = dao.insertUser(userObj);
            if (isInserted==true) {
                req.getRequestDispatcher("pages/login.jsp").forward(req, resp);
            }
            else{
                req.setAttribute("error", "Something went wrong!");
                req.getRequestDispatcher("pages/register").forward(req,resp);
                }
        } catch (Exception ex) {
                req.setAttribute("error",ex.getMessage());
                req.getRequestDispatcher("pages/register.jsp").forward(req,resp);
        }

//        boolean isInserted = dao.insertUser(userObj);
    }

}
