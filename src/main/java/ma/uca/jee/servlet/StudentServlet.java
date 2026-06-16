package ma.uca.jee.servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import ma.uca.jee.dao.*;
import ma.uca.jee.model.Student;

import java.io.IOException;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    private final StudentDAO dao = new StudentDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null || action.isEmpty()) action = "list";

        switch (action) {

            case "list":
                req.setAttribute("students", dao.findAll());
                req.getRequestDispatcher("/views/list.jsp").forward(req, res);
                break;

            case "add":
                req.getRequestDispatcher("/views/form.jsp").forward(req, res);
                break;

            case "edit":
                try {
                    int id = Integer.parseInt(req.getParameter("id"));
                    req.setAttribute("student", dao.findById(id));
                    req.getRequestDispatcher("/views/form.jsp").forward(req, res);
                } catch (Exception e) {
                    res.sendRedirect(req.getContextPath() + "/students?action=list");
                }
                break;

            default:
                res.sendRedirect(req.getContextPath() + "/students?action=list");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String action = req.getParameter("action");

        try {

            if ("delete".equals(action)) {
                int id = Integer.parseInt(req.getParameter("id"));
                dao.delete(id);
            }

            else {
                Student s = new Student();
                s.setFirstName(req.getParameter("firstName"));
                s.setLastName(req.getParameter("lastName"));
                s.setEmail(req.getParameter("email"));

                String ageParam = req.getParameter("age");
                s.setAge(ageParam != null ? Integer.parseInt(ageParam) : 0);

                if ("add".equals(action)) {
                    dao.add(s);
                } else if ("edit".equals(action)) {
                    s.setId(Integer.parseInt(req.getParameter("id")));
                    dao.update(s);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        res.sendRedirect(req.getContextPath() + "/students?action=list");
    }
}