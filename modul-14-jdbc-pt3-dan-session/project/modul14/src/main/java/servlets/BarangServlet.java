package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BarangServlet")
public class BarangServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        JDBC db = new JDBC();
        if (db.isConnected) {
            String menu = request.getParameter("m");
            if ("del".equals(menu)) {
                String id = request.getParameter("id");
                db.runQuery("delete from barang where id = '" + id + "'");
            } else {
                String nama = request.getParameter("nama");
                db.runQuery("insert into barang (nama) values ('" + nama + "')");
            }
            db.disconnect();
        }
        response.sendRedirect("daftarbarang.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}