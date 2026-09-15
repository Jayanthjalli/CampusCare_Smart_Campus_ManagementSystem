package com.campuscare.controller;

import com.campuscare.dao.StudentDAO;
import com.campuscare.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/students")
public class StudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final StudentDAO studentDAO=new StudentDAO();
    protected void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException{
        String search=req.getParameter("search");
        req.setAttribute("students",search==null||search.trim().isEmpty()?studentDAO.getAllStudents():studentDAO.search(search.trim()));
        req.getRequestDispatcher("/admin/students.jsp").forward(req,res);
    }
    protected void doPost(HttpServletRequest req,HttpServletResponse res)throws IOException{
        HttpSession session=req.getSession(false); User u=session==null?null:(User)session.getAttribute("user");
        if(u==null){res.sendRedirect(req.getContextPath()+"/index1.jsp");return;}
        boolean admin="ADMIN".equalsIgnoreCase(u.getRole()), faculty="FACULTY".equalsIgnoreCase(u.getRole());
        if(!admin&&!faculty){res.sendError(403,"Only administrators or faculty can manage students.");return;}
        String action=req.getParameter("action");
        try{
            int id=Integer.parseInt(req.getParameter("id"));
            if("deactivate".equalsIgnoreCase(action)){studentDAO.deactivate(id);}
            else if("activate".equalsIgnoreCase(action)&&admin){studentDAO.activate(id);}
            else if("delete".equalsIgnoreCase(action)&&admin){studentDAO.delete(id);}
            else if("delete".equalsIgnoreCase(action)){res.sendError(403,"Only administrators can permanently delete students.");return;}
        }catch(NumberFormatException e){res.sendError(400,"Invalid student ID.");return;}
        res.sendRedirect(req.getContextPath()+"/admin/students");
    }
}
