package com.campuscare.controller;
import com.campuscare.dao.*; import com.campuscare.model.*;
import jakarta.servlet.*; import jakarta.servlet.annotation.WebServlet; import jakarta.servlet.http.*; import java.io.IOException; import java.sql.Date;
@WebServlet(urlPatterns={"/student/attendance","/faculty/attendance"})
public class AttendanceServlet extends HttpServlet {
 private static final long serialVersionUID=1L; private final AttendanceDAO attendanceDAO=new AttendanceDAO(); private final StudentDAO studentDAO=new StudentDAO(); private final CourseDAO courseDAO=new CourseDAO();
 protected void doGet(HttpServletRequest r,HttpServletResponse s)throws ServletException,IOException{HttpSession se=r.getSession(false);User u=se==null?null:(User)se.getAttribute("user");if(u==null){s.sendRedirect(r.getContextPath()+"/index1.jsp");return;}
  if("STUDENT".equalsIgnoreCase(u.getRole())){r.setAttribute("attendance",attendanceDAO.getForStudent(u.getUserId()));r.getRequestDispatcher("/student/attendance.jsp").forward(r,s);}
  else if("FACULTY".equalsIgnoreCase(u.getRole())){r.setAttribute("students",studentDAO.getAllStudents());r.setAttribute("courses",courseDAO.getAll());r.getRequestDispatcher("/faculty/attendance.jsp").forward(r,s);}
  else s.sendError(403,"Attendance access is restricted to students and faculty.");}
 protected void doPost(HttpServletRequest r,HttpServletResponse s)throws ServletException,IOException{HttpSession se=r.getSession(false);User u=se==null?null:(User)se.getAttribute("user");if(u==null){s.sendRedirect(r.getContextPath()+"/index1.jsp");return;}if(!"FACULTY".equalsIgnoreCase(u.getRole())){s.sendError(403,"Only faculty can record attendance.");return;}try{int studentId=Integer.parseInt(r.getParameter("studentId"));int courseId=Integer.parseInt(r.getParameter("courseId"));Date date=Date.valueOf(r.getParameter("classDate"));boolean present="PRESENT".equalsIgnoreCase(r.getParameter("status"));if(!attendanceDAO.mark(studentId,courseId,date,present))throw new Exception("save failed");s.sendRedirect(r.getContextPath()+"/faculty/attendance?success=1");}catch(Exception e){r.setAttribute("attendanceError","Please select a valid student, course and date.");r.setAttribute("students",studentDAO.getAllStudents());r.setAttribute("courses",courseDAO.getAll());r.getRequestDispatcher("/faculty/attendance.jsp").forward(r,s);}}
}
