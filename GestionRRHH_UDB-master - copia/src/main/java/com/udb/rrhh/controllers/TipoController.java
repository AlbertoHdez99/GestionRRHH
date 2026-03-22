package com.udb.rrhh.controllers;

import com.udb.rrhh.datos.TipoContratacionDAO;
import com.udb.rrhh.modelo.TipoContratacion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "TipoController", urlPatterns = {"/TipoController"})
public class TipoController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        TipoContratacionDAO dao = new TipoContratacionDAO();

        if (accion == null || accion.equals("listar")) {
            request.setAttribute("listaTipos", dao.listar());
            request.getRequestDispatcher("lista_tipos.jsp").forward(request, response);
        } 
        else if (accion.equals("guardar")) {
            TipoContratacion t = new TipoContratacion();
            t.setNombreTipo(request.getParameter("nombreTipo"));
            dao.insertar(t);
            response.sendRedirect("TipoController?accion=listar");
        }
    }

    // AQUÍ ESTABA EL ERROR: Asegúrate de que diga (HttpServletRequest req, HttpServletResponse resp)
    @Override 
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException { 
        processRequest(req, resp); 
    }

    @Override 
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException { 
        processRequest(req, resp); 
    }
}