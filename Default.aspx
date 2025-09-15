<%@ Page Title="Inicio" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Tarea2_2908932024.Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="text-center">
        <h1 class="display-4 text-primary mb-4">Bienvenido a la Tarea de Programación 2</h1>
        <div class="row">
            <div class="col-md-8 mx-auto">
                <div class="card border-0 shadow-lg">
                    <div class="card-body p-4">
                        <h3 class="text-secondary mb-4">Ejercicios Disponibles</h3>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <div class="list-group">
                                    <a href="Ejercicio1_2908932024.aspx" class="list-group-item list-group-item-action">
                                        <strong>Ejercicio 1:</strong> Cálculo de Descuentos por Monto
                                    </a>
                                    <a href="Ejercicio2_2908932024.aspx" class="list-group-item list-group-item-action">
                                        <strong>Ejercicio 2:</strong> Cálculo de Salario Neto
                                    </a>
                                    <a href="Ejercicio3_2908932024.aspx" class="list-group-item list-group-item-action">
                                        <strong>Ejercicio 3:</strong> Descuento por Cantidad de Artículos
                                    </a>
                                    <a href="Ejercicio4_2908932024.aspx" class="list-group-item list-group-item-action">
                                        <strong>Ejercicio 4:</strong> Descuentos por Rangos de Compra
                                    </a>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="list-group">
                                    <a href="Ejercicio5_2908932024.aspx" class="list-group-item list-group-item-action">
                                        <strong>Ejercicio 5:</strong> Captura de Notas de Alumno
                                    </a>
                                    <a href="Ejercicio6_2908932024.aspx" class="list-group-item list-group-item-action">
                                        <strong>Ejercicio 6:</strong> Tabla de Multiplicar (Imágenes)
                                    </a>
                                    <a href="Ejercicio7_2908932024.aspx" class="list-group-item list-group-item-action">
                                        <strong>Ejercicio 7:</strong> Tabla de Multiplicar (Botones)
                                    </a>
                                    <a href="AcercaDe_2908932024.aspx" class="list-group-item list-group-item-action">
                                        <strong>Acerca de:</strong> Información del Estudiante
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>