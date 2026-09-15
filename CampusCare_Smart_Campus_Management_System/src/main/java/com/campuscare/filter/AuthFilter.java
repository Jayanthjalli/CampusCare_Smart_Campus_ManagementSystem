package com.campuscare.filter;

import com.campuscare.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebFilter(urlPatterns = {
    "/admin/*",
    "/student/*",
    "/faculty/*",
    "/complaints",
    "/feedback",
    "/courses",
    "/notices",
    "/student/attendance",
    "/faculty/attendance"
})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);
        User user = session == null ? null : (User) session.getAttribute("user");

        if (user == null) {
            res.sendRedirect(req.getContextPath() + "/index1.jsp");
            return;
        }

        String uri = req.getRequestURI();

        if (uri.contains("/admin/")) {
            boolean isAdmin = "ADMIN".equalsIgnoreCase(user.getRole());
            boolean isFacultyStudentDirectory =
                    "FACULTY".equalsIgnoreCase(user.getRole())
                    && uri.endsWith("/admin/students");

            if (!isAdmin && !isFacultyStudentDirectory) {
                res.sendError(HttpServletResponse.SC_FORBIDDEN, "Admin access required.");
                return;
            }
        }

        if (uri.contains("/student/") && !"STUDENT".equalsIgnoreCase(user.getRole())) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN, "Student access required.");
            return;
        }

        if (uri.contains("/faculty/") && !"FACULTY".equalsIgnoreCase(user.getRole())) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN, "Faculty access required.");
            return;
        }

        chain.doFilter(request, response);
    }
}
