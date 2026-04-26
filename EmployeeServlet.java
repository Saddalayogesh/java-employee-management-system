import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id"); // Capture the ID parameter to check for updates
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String department = request.getParameter("department");
        double salary = Double.parseDouble(request.getParameter("salary"));

        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/employee_management", "root", "Yogesh@123")) {
            
            if (idParam != null && !idParam.isEmpty()) {
                // If idParam is provided, update the existing employee
                int id = Integer.parseInt(idParam);
                PreparedStatement ps = conn.prepareStatement("UPDATE employees SET name=?, email=?, department=?, salary=? WHERE id=?");
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, department);
                ps.setDouble(4, salary);
                ps.setInt(5, id);
                ps.executeUpdate();
            } else {
                // If idParam is not provided, add a new employee
                PreparedStatement ps = conn.prepareStatement("INSERT INTO employees (name, email, department, salary) VALUES (?, ?, ?, ?)");
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, department);
                ps.setDouble(4, salary);
                ps.executeUpdate();
            }
            response.sendRedirect("index.jsp");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        int id = Integer.parseInt(request.getParameter("id"));

        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/employee_management", "root", "Yogesh@123")) {
            
            if ("delete".equals(action)) {
                // Delete employee by ID
                PreparedStatement ps = conn.prepareStatement("DELETE FROM employees WHERE id = ?");
                ps.setInt(1, id);
                ps.executeUpdate();
                response.sendRedirect("index.jsp");
                
            } else if ("edit".equals(action)) {
                // Fetch employee details by ID for editing
                PreparedStatement ps = conn.prepareStatement("SELECT * FROM employees WHERE id = ?");
                ps.setInt(1, id);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    // Set attributes for editEmployee.jsp
                    request.setAttribute("id", rs.getInt("id"));
                    request.setAttribute("name", rs.getString("name"));
                    request.setAttribute("email", rs.getString("email"));
                    request.setAttribute("department", rs.getString("department"));
                    request.setAttribute("salary", rs.getDouble("salary"));
                    
                    // Forward to editEmployee.jsp to display the employee's data in the form
                    request.getRequestDispatcher("editEmployee.jsp").forward(request, response);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}