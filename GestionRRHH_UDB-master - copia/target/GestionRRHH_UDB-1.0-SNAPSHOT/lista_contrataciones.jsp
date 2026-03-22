<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Contrataciones - UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="bi bi-file-earmark-medical"></i> Registro de Contrataciones - RRHH
        </a>
    </div>
</nav>

<div class="container">
    <div class="row">
        <div class="col-md-4">
            <div class="card shadow-sm border-primary">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">Nueva Contratación</h5>
                </div>
                <div class="card-body">
                    <form action="ContrataController" method="POST">
                        <input type="hidden" name="accion" value="guardar">
                        
                        <div class="mb-2">
                            <label class="form-label">Empleado</label>
                            <select name="idEmpleado" class="form-select" required>
                                <c:forEach var="e" items="${empleados}">
                                    <option value="${e.idEmpleado}">${e.nombrePersona}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-2">
                            <label class="form-label">Departamento</label>
                            <select name="idDepto" class="form-select" required>
                                <c:forEach var="d" items="${deptos}">
                                    <option value="${d.idDepartamento}">${d.nombreDepartamento}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-2">
                            <label class="form-label">Cargo</label>
                            <select name="idCargo" class="form-select" required>
                                <c:forEach var="c" items="${cargos}">
                                    <option value="${c.idCargo}">${c.nombreCargo}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-2">
                            <label class="form-label">Tipo de Contrato</label>
                            <select name="idTipo" class="form-select" required>
                                <c:forEach var="t" items="${tipos}">
                                    <option value="${t.idTipoContratacion}">${t.nombreTipo}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-2">
                            <label class="form-label">Fecha de Inicio</label>
                            <input type="date" name="fecha" class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Salario Mensual</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <input type="number" step="0.01" name="salario" class="form-control" placeholder="0.00" required>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-primary w-100">
                            <i class="bi bi-check-circle"></i> Registrar Contrato
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Contrataciones Activas</h5>
                    <a href="ContrataController?accion=listar" class="btn btn-sm btn-light">Actualizar</a>
                </div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="table-dark">
                            <tr>
                                <th>Empleado</th>
                                <th>Departamento</th>
                                <th>Fecha Inicio</th>
                                <th>Salario</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="c" items="${listaContrataciones}">
                                <tr>
                                    <td>${c.nombreEmpleado}</td>
                                    <td>${c.nombreDepto}</td>
                                    <td>${c.fechaContratacion}</td>
                                    <td class="fw-bold text-success">$${c.salario}</td>
                                </tr>
                            </c:forEach>
                            
                            <c:if test="${empty listaContrataciones}">
                                <tr>
                                    <td colspan="4" class="text-center text-muted p-4">
                                        No se han registrado contrataciones aún.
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