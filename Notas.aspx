<%@ Page Title="Resultados de Notas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Notas.aspx.cs" Inherits="Tarea2_2908932024.Notas" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">Resultados del Cálculo de Notas</h2>
        
        <div class="row">
            <div class="col-md-8 mx-auto">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5><i class="fas fa-chart-line"></i> Información del Estudiante</h5>
                    </div>
                    <div class="card-body">
                        <asp:Panel ID="pnlResultados" runat="server">
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <strong>Nombre del Estudiante:</strong><br>
                                    <asp:Label ID="lblNombre" runat="server" CssClass="text-primary fs-5"></asp:Label>
                                </div>
                                <div class="col-md-6">
                                    <strong>Carnet:</strong><br>
                                    <asp:Label ID="lblCarnet" runat="server" CssClass="text-info"></asp:Label>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <strong>Materia:</strong><br>
                                <asp:Label ID="lblMateria" runat="server" CssClass="text-secondary"></asp:Label>
                            </div>
                            
                            <hr>
                            
                            <h6 class="text-primary">Detalles de Notas:</h6>
                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <div class="text-center p-3 bg-light rounded">
                                        <strong>Parcial 1</strong><br>
                                        <span class="fs-4 text-warning"><asp:Label ID="lblParcial1" runat="server"></asp:Label></span>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="text-center p-3 bg-light rounded">
                                        <strong>Parcial 2</strong><br>
                                        <span class="fs-4 text-warning"><asp:Label ID="lblParcial2" runat="server"></asp:Label></span>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="text-center p-3 bg-light rounded">
                                        <strong>Examen Final</strong><br>
                                        <span class="fs-4 text-warning"><asp:Label ID="lblFinal" runat="server"></asp:Label></span>
                                    </div>
                                </div>
                            </div>
                            
                            <hr>
                            
                            <div class="text-center">
                                <div class="p-4 bg-primary text-white rounded">
                                    <h5>Promedio Final</h5>
                                    <h2><asp:Label ID="lblPromedio" runat="server" CssClass="fw-bold"></asp:Label></h2>
                                    <p class="mb-0">Estado: <asp:Label ID="lblEstado" runat="server" CssClass="fw-bold"></asp:Label></p>
                                </div>
                            </div>
                            
                            <div class="text-center mt-3">
                                <a href="Ejercicio5_2908932024.aspx" class="btn btn-secondary">Calcular Otro Alumno</a>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>