package com.campuscare.controller;
import com.campuscare.dao.*; import com.campuscare.model.User;
import jakarta.servlet.*; import jakarta.servlet.annotation.WebServlet; import jakarta.servlet.http.*; import java.io.IOException; import java.sql.SQLException;
@WebServlet("/courses")
public class CourseServlet extends HttpServlet {
 private static final long serialVersionUID=1L; private final CourseDAO courseDAO=new CourseDAO(); private final DepartmentDAO departmentDAO=new DepartmentDAO();
 private void load(HttpServletRequest r){r.setAttribute("courses",courseDAO.getAll());r.setAttribute("departments",departmentDAO.getAll());}
 protected void doGet(HttpServletRequest r,HttpServletResponse s)throws ServletException,IOException{load(r);r.getRequestDispatcher("/courses.jsp").forward(r,s);}
 protected void doPost(HttpServletRequest r,HttpServletResponse s)throws ServletException,IOException{
  HttpSession se=r.getSession(false);User u=se==null?null:(User)se.getAttribute("user");
  if(u==null){s.sendRedirect(r.getContextPath()+"/index1.jsp");return;} if(!"ADMIN".equalsIgnoreCase(u.getRole())){s.sendError(403,"Only administrators can add courses.");return;}
  String code=r.getParameter("courseCode"),name=r.getParameter("courseName");
  try{int dept=Integer.parseInt(r.getParameter("departmentId"));int credits=Integer.parseInt(r.getParameter("credits"));
   if(code==null||code.trim().isEmpty()||name==null||name.trim().isEmpty()||dept<=0||credits<=0)throw new IllegalArgumentException();
   if(!courseDAO.add(code.trim(),name.trim(),dept,credits))throw new SQLException("Course insert failed");
   s.sendRedirect(r.getContextPath()+"/courses?success=course");return;
  }catch(Exception e){r.setAttribute("courseError","Course could not be saved. Please select a valid department and enter valid credits.");load(r);r.getRequestDispatcher("/courses.jsp").forward(r,s);}
 }
}
