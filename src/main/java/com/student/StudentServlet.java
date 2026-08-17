package com.student;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.student.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/StudentServlet")
public class StudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String firstName =
                request.getParameter("firstname");

        String lastName =
                request.getParameter("lastname");

        String gender=request.getParameter("gender");

        String school=request.getParameter("schoolname");

        String class_no=request.getParameter("classno");

        String section=request.getParameter("section");

        String aspiration=request.getParameter("aspiration");

        String email=request.getParameter("emailid");

        String team_leader=request.getParameter("leader");

        if(team_leader==null){
                team_leader="No";
        }

        String guardian_name=request.getParameter("guardianname");

        String guardian_relation=request.getParameter("relation");

        String guardian_email=request.getParameter("guardianemail");

        String comments=request.getParameter("comments");

        PrintWriter out =
                response.getWriter();

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO students(firstname,lastname,gender,schoolname,class,section,aspiration,leader,emailid,guardianname,relation,guardianemail,comments) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, firstName);
            ps.setString(2, lastName);
            ps.setString(3, gender);
            ps.setString(4, school);
            ps.setString(5, class_no);
            ps.setString(6, section);
            ps.setString(7, aspiration);
            ps.setString(8, team_leader);
            ps.setString(9, email);
            ps.setString(10, guardian_name);
            ps.setString(11, guardian_relation);
            ps.setString(12, guardian_email);
            ps.setString(13,comments);


            int rows =
                    ps.executeUpdate();

                response.sendRedirect("success.jsp");

            if(rows>0){

                out.println("<h2>Inserted Successfully</h2>");

            }

            else{

                out.println("<h2>Insertion Failed</h2>");

            }

            ps.close();

            con.close();

        }

        catch(Exception e){

            out.println(e);

        }

    }

}