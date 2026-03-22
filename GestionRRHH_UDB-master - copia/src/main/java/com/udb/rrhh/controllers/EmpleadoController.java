package com.udb.rrhh.controllers;

import com.udb.rrhh.datos.EmpleadoDAO;
import com.udb.rrhh.modelo.Empleado;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "EmpleadoController", urlPatterns = {"/EmpleadoController"})
public class EmpleadoController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");
        EmpleadoDAO dao = new EmpleadoDAO();

        // 1. Acción por defecto: Listar
        if (accion == null || accion.equals("listar")) {
            request.setAttribute("listaEmpleados", dao.listar());
            request.getRequestDispatcher("lista_empleados.jsp").forward(request, response);
        } 
        
        // 2. Acción: Guardar (Nuevo o Editar)
        else if (accion.equals("guardar")) {
            Empleado e = new Empleado();
            String idStr = request.getParameter("id");
            e.setNombrePersona(request.getParameter("nombre"));
            e.setNumeroDui(request.getParameter("dui")); // Usando el nombre de tu MySQL

            if (idStr != null && !idStr.isEmpty()) {
                // Si hay ID, es una actualización
                e.setIdEmpleado(Integer.parseInt(idStr));
                dao.actualizar(e);
            } else {
                // Si no hay ID, es un registro nuevo
                dao.insertar(e);
            }
            response.sendRedirect("EmpleadoController?accion=listar");
        }
        
        // 3. Acción: Eliminar
        else if (accion.equals("eliminar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.eliminar(id);
            response.sendRedirect("EmpleadoController?accion=listar");
        }
        
        // 4. Acción: Editar (Cargar datos en el formulario)
        else if (accion.equals("editar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Empleado emp = dao.obtenerPorId(id);
            request.setAttribute("empEditar", emp);
            request.setAttribute("listaEmpleados", dao.listar());
            request.getRequestDispatcher("lista_empleados.jsp").forward(request, response);
        }
    }

    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
    @Override protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException { processRequest(req, resp); }
}