<%@ Page Title="Acerca de" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AcercaDe_2908932024.aspx.cs" Inherits="Tarea2_2908932024.AcercaDe_2908932024" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="text-center mb-5">
            <h1 class="display-4 text-primary mb-3">
                <i class="fas fa-user-graduate"></i> Acerca de
            </h1>
            <p class="lead text-muted">Información del estudiante y detalles del proyecto</p>
        </div>
        
        <div class="row">
            <!-- Columna Izquierda: Información Personal -->
            <div class="col-md-6 mb-4">
                <div class="card shadow-lg border-0 h-100">
                    <div class="card-header bg-gradient-primary text-white text-center">
                        <h4 class="mb-0">
                            <i class="fas fa-id-card"></i> Información Personal
                        </h4>
                    </div>
                    <div class="card-body">
                        <div class="text-center mb-4">
                            <div class="avatar-placeholder mx-auto mb-3">
                                <i class="fas fa-user fa-4x text-primary"></i>
                            </div>
                            <h3 class="text-primary">Luis Antonio Rodriguez Luna</h3>
                            <p class="text-muted">Estudiante</p>
                        </div>
                        
                        <div class="info-section">
                            <div class="info-item mb-3">
                                <div class="row align-items-center">
                                    <div class="col-4">
                                        <i class="fas fa-id-badge text-primary"></i>
                                        <strong>Carnet:</strong>
                                    </div>
                                    <div class="col-8">
                                        <span class="badge bg-primary fs-6">29-0893-2024</span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="info-item mb-3">
                                <div class="row align-items-center">
                                    <div class="col-4">
                                        <i class="fas fa-book text-success"></i>
                                        <strong>Materia:</strong>
                                    </div>
                                    <div class="col-8">
                                        <span class="badge bg-success fs-6">Programación 2</span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="info-item mb-3">
                                <div class="row align-items-center">
                                    <div class="col-4">
                                        <i class="fas fa-users text-info"></i>
                                        <strong>Sección:</strong>
                                    </div>
                                    <div class="col-8">
                                        <span class="badge bg-info fs-6">02</span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="info-item mb-3">
                                <div class="row align-items-center">
                                    <div class="col-4">
                                        <i class="fas fa-calendar-alt text-warning"></i>
                                        <strong>Ciclo:</strong>
                                    </div>
                                    <div class="col-8">
                                        <span class="badge bg-warning text-dark fs-6">02-2025</span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="row align-items-center">
                                    <div class="col-4">
                                        <i class="fas fa-chalkboard-teacher text-danger"></i>
                                        <strong>Docente:</strong>
                                    </div>
                                    <div class="col-8">
                                        <span class="badge bg-danger fs-6">Ing. Hugo Joel Ortiz</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Columna Derecha: Información del Proyecto -->
            <div class="col-md-6 mb-4">
                <div class="card shadow-lg border-0 h-100">
                    <div class="card-header bg-gradient-success text-white text-center">
                        <h4 class="mb-0">
                            <i class="fas fa-project-diagram"></i> Información del Proyecto
                        </h4>
                    </div>
                    <div class="card-body">
                        <div class="project-info">
                            <div class="mb-4">
                                <h5 class="text-success">
                                    <i class="fas fa-laptop-code"></i> Detalles Técnicos
                                </h5>
                                <ul class="list-unstyled ms-3">
                                    <li class="mb-2">
                                        <i class="fas fa-code text-primary"></i> 
                                        <strong>Lenguaje:</strong> C# ASP.NET Web Forms
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-window-restore text-info"></i>
                                        <strong>Framework:</strong> .NET Framework
                                    </li>
                                    <li class="mb-2">
                                        <i class="fas fa-palette text-warning"></i>
                                        <strong>Frontend:</strong> Bootstrap 5 + CSS3
                                    </li>
                                </ul>
                            </div>
                            
                            <div class="mb-4">
                                <h5 class="text-success">
                                    <i class="fas fa-tasks"></i> Ejercicios Incluidos
                                </h5>
                                <div class="exercise-grid">
                                    <div class="exercise-item">
                                        <span class="badge bg-primary">Ejercicio 1</span>
                                        <small>Descuentos por Monto</small>
                                    </div>
                                    <div class="exercise-item">
                                        <span class="badge bg-primary">Ejercicio 2</span>
                                        <small>Salario Neto</small>
                                    </div>
                                    <div class="exercise-item">
                                        <span class="badge bg-primary">Ejercicio 3</span>
                                        <small>Descuento por Artículos</small>
                                    </div>
                                    <div class="exercise-item">
                                        <span class="badge bg-primary">Ejercicio 4</span>
                                        <small>Rangos de Compra</small>
                                    </div>
                                    <div class="exercise-item">
                                        <span class="badge bg-primary">Ejercicio 5</span>
                                        <small>Notas de Alumno</small>
                                    </div>
                                    <div class="exercise-item">
                                        <span class="badge bg-primary">Ejercicio 6</span>
                                        <small>Tabla con Imágenes</small>
                                    </div>
                                    <div class="exercise-item">
                                        <span class="badge bg-primary">Ejercicio 7</span>
                                        <small>Tabla con Botones</small>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <style>
        .bg-gradient-primary {
            background: linear-gradient(45deg, #007bff, #0056b3) !important;
        }
        
        .bg-gradient-success {
            background: linear-gradient(45deg, #28a745, #20c997) !important;
        }
        
        .bg-gradient-info {
            background: linear-gradient(45deg, #17a2b8, #138496) !important;
        }
        
        .avatar-placeholder {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }
        
        .info-item {
            padding: 10px;
            border-radius: 8px;
            transition: all 0.3s ease;
            background: rgba(0, 0, 0, 0.02);
        }
        
        .info-item:hover {
            background: rgba(0, 123, 255, 0.1);
            transform: translateX(5px);
        }
        
        .exercise-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 10px;
        }
        
        .exercise-item {
            text-align: center;
            padding: 10px;
            background: rgba(0, 0, 0, 0.05);
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        
        .exercise-item:hover {
            background: rgba(0, 123, 255, 0.1);
            transform: translateY(-3px);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }
        
        .stat-item {
            padding: 20px;
            border-radius: 10px;
            background: rgba(0, 0, 0, 0.02);
            transition: all 0.3s ease;
        }
        
        .stat-item:hover {
            background: rgba(0, 0, 0, 0.05);
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        }
        
        .card {
            transition: all 0.3s ease;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1) !important;
        }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .card {
            animation: fadeInUp 0.6s ease-out;
        }
        
        .card:nth-child(2) {
            animation-delay: 0.2s;
        }
        
        .card:nth-child(3) {
            animation-delay: 0.4s;
        }
    </style>
</asp:Content>