package com.udb.rrhh.controllers;

import com.udb.rrhh.datos.DepartamentoDAO;
import com.udb.rrhh.modelo.Departamento;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "DeptoController", urlPatterns = {"/DeptoController"})
public class DeptoController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        DepartamentoDAO dao = new DepartamentoDAO();

        if (accion == null || accion.equals("listar")) {
            request.setAttribute("listaDeptos", dao.listar());
            request.getRequestDispatcher("lista_deptos.jsp").forward(request, response);
        } 
        else if (accion.equals("guardar")) {
            Departamento d = new Departamento();
            d.setNombreDepartamento(request.getParameter("nombreDepto"));
            dao.insertar(d);
            response.sendRedirect("DeptoController?accion=listar");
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