package com.udb.rrhh.controllers;

import com.udb.rrhh.datos.CargoDAO;
import com.udb.rrhh.modelo.Cargo;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "CargoController", urlPatterns = {"/CargoController"})
public class CargoController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        CargoDAO dao = new CargoDAO();

        if (accion == null || accion.equals("listar")) {
            request.setAttribute("listaCargos", dao.listar());
            request.getRequestDispatcher("lista_cargos.jsp").forward(request, response);
        } 
        else if (accion.equals("guardar")) {
            Cargo c = new Cargo();
            c.setNombreCargo(request.getParameter("nombreCargo"));
            dao.insertar(c);
            response.sendRedirect("CargoController?accion=listar");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        processRequest(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        processRequest(req, resp);
    }
}