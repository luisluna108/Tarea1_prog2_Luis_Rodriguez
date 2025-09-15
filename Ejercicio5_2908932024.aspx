<%@ Page Title="Ejercicio 5" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio5_2908932024.aspx.cs" Inherits="Tarea2_2908932024.Ejercicio5_2908932024" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">Ejercicio 5: Captura de Datos del Alumno</h2>
        
        <div class="row">
            <div class="col-md-8 mx-auto">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5><i class="fas fa-user-graduate"></i> Información del Estudiante</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">Nombre del Alumno:</label>
                                    <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Ingrese el nombre completo"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvNombre" runat="server" 
                                        ControlToValidate="txtNombre" 
                                        ErrorMessage="El nombre es requerido" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"></asp:RequiredFieldValidator>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label">Carnet:</label>
                                    <asp:TextBox ID="txtCarnet" runat="server" CssClass="form-control" placeholder="XX-XXXX-XXXX"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvCarnet" runat="server" 
                                        ControlToValidate="txtCarnet" 
                                        ErrorMessage="El carnet es requerido" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"></asp:RequiredFieldValidator>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label">Materia:</label>
                                    <asp:TextBox ID="txtMateria" runat="server" CssClass="form-control" Text="Programación 2"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvMateria" runat="server" 
                                        ControlToValidate="txtMateria" 
                                        ErrorMessage="La materia es requerida" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"></asp:RequiredFieldValidator>
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">Nota Parcial 1 (0-10):</label>
                                    <asp:TextBox ID="txtParcial1" runat="server" CssClass="form-control" placeholder="0.0"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvParcial1" runat="server" 
                                        ControlToValidate="txtParcial1" 
                                        ErrorMessage="La nota del parcial 1 es requerida" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RangeValidator ID="rvParcial1" runat="server" 
                                        ControlToValidate="txtParcial1" 
                                        MinimumValue="0" 
                                        MaximumValue="10" 
                                        Type="Double" 
                                        ErrorMessage="La nota debe estar entre 0 y 10" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"></asp:RangeValidator>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label">Nota Parcial 2 (0-10):</label>
                                    <asp:TextBox ID="txtParcial2" runat="server" CssClass="form-control" placeholder="0.0"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvParcial2" runat="server" 
                                        ControlToValidate="txtParcial2" 
                                        ErrorMessage="La nota del parcial 2 es requerida" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RangeValidator ID="rvParcial2" runat="server" 
                                        ControlToValidate="txtParcial2" 
                                        MinimumValue="0" 
                                        MaximumValue="10" 
                                        Type="Double" 
                                        ErrorMessage="La nota debe estar entre 0 y 10" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"></asp:RangeValidator>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label">Nota Final (0-10):</label>
                                    <asp:TextBox ID="txtFinal" runat="server" CssClass="form-control" placeholder="0.0"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvFinal" runat="server" 
                                        ControlToValidate="txtFinal" 
                                        ErrorMessage="La nota final es requerida" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"></asp:RequiredFieldValidator>
                                    <asp:RangeValidator ID="rvFinal" runat="server" 
                                        ControlToValidate="txtFinal" 
                                        MinimumValue="0" 
                                        MaximumValue="10" 
                                        Type="Double" 
                                        ErrorMessage="La nota debe estar entre 0 y 10" 
                                        CssClass="text-danger" 
                                        Display="Dynamic"></asp:RangeValidator>
                                </div>
                            </div>
                        </div>
                        
                        <div class="text-center">
                            <asp:Button ID="btnCalcular" runat="server" 
                                Text="Calcular Promedio" 
                                CssClass="btn btn-success btn-lg px-4" 
                                OnClick="btnCalcular_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>