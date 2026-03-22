package com.udb.rrhh.controllers;

import com.udb.rrhh.datos.*;
import com.udb.rrhh.modelo.Contratacion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "ContrataController", urlPatterns = {"/ContrataController"})
public class ContrataController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        ContratacionDAO dao = new ContratacionDAO();

        if (accion == null || accion.equals("listar")) {
            request.setAttribute("listaContrataciones", dao.listar());
            request.setAttribute("empleados", new EmpleadoDAO().listar());
            request.setAttribute("deptos", new DepartamentoDAO().listar());
            request.setAttribute("cargos", new CargoDAO().listar());
            request.setAttribute("tipos", new TipoContratacionDAO().listar());
            
            request.getRequestDispatcher("lista_contrataciones.jsp").forward(request, response);
        } 
        else if (accion.equals("guardar")) {
            Contratacion c = new Contratacion();
            c.setIdEmpleado(Integer.parseInt(request.getParameter("idEmpleado")));
            c.setIdDepartamento(Integer.parseInt(request.getParameter("idDepto")));
            c.setIdCargo(Integer.parseInt(request.getParameter("idCargo")));
            c.setIdTipoContratacion(Integer.parseInt(request.getParameter("idTipo")));
            c.setFechaContratacion(request.getParameter("fecha")); 
            c.setSalario(Double.parseDouble(request.getParameter("salario")));
            
            dao.insertar(c);
            response.sendRedirect("ContrataController?accion=listar");
        }
    }

    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
}