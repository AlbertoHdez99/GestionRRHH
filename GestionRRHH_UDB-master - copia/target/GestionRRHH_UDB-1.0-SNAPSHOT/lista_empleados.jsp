<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Recursos Humanos - Empleados</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-primary mb-4 shadow">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="bi bi-person-badge"></i> RRHH Don Bosco - Gestión de Personal
        </a>
    </div>
</nav>

<div class="container">
    <div class="row">
        <div class="col-md-4">
            <div class="card shadow border-0">
                <div class="card-header ${empty empEditar ? 'bg-dark' : 'bg-warning'} text-white">
                    <h5 class="mb-0">
                        <i class="bi bi-pencil-square"></i> ${empty empEditar ? 'Registrar Empleado' : 'Modificar Empleado'}
                    </h5>
                </div>
                <div class="card-body">
                    <form action="EmpleadoController" method="POST">
                        <input type="hidden" name="accion" value="guardar">
                        <input type="hidden" name="id" value="${empEditar.idEmpleado}">
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">Nombre Completo</label>
                            <input type="text" name="nombre" class="form-control" 
                                   value="${empEditar.nombrePersona}" required 
                                   placeholder="Nombre y Apellido">
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label fw-bold">DUI</label>
                            <input type="text" name="dui" class="form-control" 
                                   value="${empEditar.numeroDui}" required 
                                   placeholder="00000000-0">
                        </div>
                        
                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary shadow-sm">
                                <i class="bi bi-save"></i> ${empty empEditar ? 'Guardar Registro' : 'Actualizar Datos'}
                            </button>
                            <c:if test="${not empty empEditar}">
                                <a href="EmpleadoController?accion=listar" class="btn btn-outline-secondary">
                                    Cancelar Edición
                                </a>
                            </c:if>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card shadow border-0">
                <div class="card-header bg-white py-3">
                    <h5 class="mb-0 text-primary fw-bold text-center">Empleados Registrados</h5>
                </div>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>DUI</th>
                                <th class="text-center">Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="emp" items="${listaEmpleados}">
                                <tr>
                                    <td><span class="badge bg-secondary">${emp.idEmpleado}</span></td>
                                    <td>${emp.nombrePersona}</td>
                                    <td>${emp.numeroDui}</td>
                                    <td class="text-center">
                                        <a href="EmpleadoController?accion=editar&id=${emp.idEmpleado}" 
                                           class="btn btn-outline-warning btn-sm mx-1" title="Editar">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <a href="EmpleadoController?accion=eliminar&id=${emp.idEmpleado}" 
                                           class="btn btn-outline-danger btn-sm mx-1" 
                                           onclick="return confirm('¿Deseas eliminar este registro?')" title="Eliminar">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty listaEmpleados}">
                                <tr>
                                    <td colspan="4" class="text-center py-4 text-muted">
                                        No hay empleados en la base de datos.
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>