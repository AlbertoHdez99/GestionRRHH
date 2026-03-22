<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema RRHH - UDB</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        .card-menu {
            transition: transform 0.3s;
            cursor: pointer;
        }
        .card-menu:hover {
            transform: translateY(-10px);
        }
    </style>
</head>
<body class="bg-light">

    <div class="container py-5">
        <div class="text-center mb-5">
            <h1 class="display-4 fw-bold text-primary">Panel de Control RRHH</h1>
            <p class="lead text-muted">Universidad Don Bosco - Gestión de Personal</p>
            <hr class="w-25 mx-auto">
        </div>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="card h-100 shadow-sm border-0 card-menu text-center">
                    <div class="card-body py-4">
                        <i class="bi bi-people-fill display-3 text-primary mb-3"></i>
                        <h4>Empleados</h4>
                        <p class="text-muted small">Registro y edición de datos personales del personal.</p>
                        <a href="EmpleadoController?accion=listar" class="btn btn-outline-primary w-100 mt-3">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card h-100 shadow-sm border-0 card-menu text-center">
                    <div class="card-body py-4">
                        <i class="bi bi-building display-3 text-info mb-3"></i>
                        <h4>Departamentos</h4>
                        <p class="text-muted small">Administración de áreas y unidades organizativas.</p>
                        <a href="DeptoController?accion=listar" class="btn btn-outline-info w-100 mt-3 text-dark">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card h-100 shadow-sm border-0 card-menu text-center">
                    <div class="card-body py-4">
                        <i class="bi bi-briefcase-fill display-3 text-success mb-3"></i>
                        <h4>Cargos</h4>
                        <p class="text-muted small">Configuración de puestos y perfiles laborales.</p>
                        <a href="CargoController?accion=listar" class="btn btn-outline-success w-100 mt-3 text-dark">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card h-100 shadow-sm border-0 card-menu text-center">
                    <div class="card-body py-4">
                        <i class="bi bi-clipboard-check display-3 text-secondary mb-3"></i>
                        <h4>Tipos de Contratación</h4>
                        <p class="text-muted small">Configuración de modalidades legales de contrato.</p>
                        <a href="TipoController?accion=listar" class="btn btn-outline-secondary w-100 mt-3">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card h-100 shadow shadow-sm border-0 card-menu text-center bg-dark text-white">
                    <div class="card-body py-4">
                        <i class="bi bi-file-earmark-medical display-3 text-warning mb-3"></i>
                        <h4>Contrataciones</h4>
                        <p class="small text-light">Asignación de cargos, departamentos y salarios.</p>
                        <a href="ContrataController?accion=listar" class="btn btn-warning w-100 mt-3">Abrir Registro</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>