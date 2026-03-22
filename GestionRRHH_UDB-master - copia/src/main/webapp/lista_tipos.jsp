<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Configuración de Contratos - UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="row">
        <div class="col-md-4">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-dark text-white"><h5>Nuevo Tipo de Contrato</h5></div>
                <div class="card-body">
                    <form action="TipoController" method="POST">
                        <input type="hidden" name="accion" value="guardar">
                        <div class="mb-3">
                            <label class="form-label">Descripción del Tipo</label>
                            <input type="text" name="nombreTipo" class="form-control" placeholder="Ej: Permanente" required>
                        </div>
                        <button type="submit" class="btn btn-success w-100 shadow-sm">Guardar Tipo</button>
                    </form>
                </div>
            </div>
        </div>
        <div class="col-md-8">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-white"><h5 class="text-success mb-0">Tipos Registrados</h5></div>
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr><th>ID</th><th>Nombre del Tipo</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="t" items="${listaTipos}">
                            <tr>
                                <td><strong>${t.idTipoContratacion}</strong></td>
                                <td>${t.nombreTipo}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
</body>
</html>