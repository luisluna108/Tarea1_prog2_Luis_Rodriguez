<%@ Page Title="Ejercicio 2" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio2_2908932024.aspx.cs" Inherits="Tarea2_2908932024.Ejercicio2_2908932024" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">Ejercicio 2: Cálculo de Salario Neto</h2>
        
        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5>Ingrese el Salario</h5>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="txtSalario" class="form-label">Salario Bruto:</label>
                            <asp:TextBox ID="txtSalario" runat="server" CssClass="form-control" placeholder="0.00"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvSalario" runat="server" 
                                ControlToValidate="txtSalario" 
                                ErrorMessage="El salario es requerido" 
                                CssClass="text-danger" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RangeValidator ID="rvSalario" runat="server" 
                                ControlToValidate="txtSalario" 
                                MinimumValue="0.01" 
                                MaximumValue="999999" 
                                Type="Double" 
                                ErrorMessage="Ingrese un salario válido mayor a 0" 
                                CssClass="text-danger" 
                                Display="Dynamic"></asp:RangeValidator>
                        </div>
                        <asp:Button ID="btnCalcular" runat="server" 
                            Text="Calcular Salario Neto" 
                            CssClass="btn btn-success w-100" 
                            OnClick="btnCalcular_Click" />
                    </div>
                </div>
                
                <div class="card mt-3">
                    <div class="card-header bg-info text-white">
                        <h6>Tabla de Descuentos</h6>
                    </div>
                    <div class="card-body">
                        <table class="table table-sm">
                            <thead>
                                <tr>
                                    <th>Descuento</th>
                                    <th>Condición</th>
                                    <th>%</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr><td>ISSS</td><td>Si salario > $657.25</td><td>3%</td></tr>
                                <tr><td>Renta</td><td>Si salario > $857.15</td><td>10%</td></tr>
                                <tr><td>AFP</td><td>Si salario > $450.00</td><td>5%</td></tr>
                                <tr><td>Seguro</td><td>Si salario < $1000</td><td>4%</td></tr>
                                <tr><td>Seguro</td><td>Si salario >= $1000</td><td>6%</td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5>Detalles del Cálculo</h5>
                    </div>
                    <div class="card-body">
                        <asp:Panel ID="pnlResultados" runat="server" Visible="false">
                            <div class="mb-3">
                                <strong>Salario Bruto:</strong>
                                <asp:Label ID="lblSalarioBruto" runat="server" CssClass="text-primary"></asp:Label>
                            </div>
                            
                            <hr />
                            <h6 class="text-info">Descuentos Aplicados:</h6>
                            
                            <div class="row mb-2">
                                <div class="col-6">ISSS (3%):</div>
                                <div class="col-6"><asp:Label ID="lblISSS" runat="server" CssClass="text-warning"></asp:Label></div>
                            </div>
                            
                            <div class="row mb-2">
                                <div class="col-6">Renta (10%):</div>
                                <div class="col-6"><asp:Label ID="lblRenta" runat="server" CssClass="text-warning"></asp:Label></div>
                            </div>
                            
                            <div class="row mb-2">
                                <div class="col-6">AFP (5%):</div>
                                <div class="col-6"><asp:Label ID="lblAFP" runat="server" CssClass="text-warning"></asp:Label></div>
                            </div>
                            
                            <div class="row mb-3">
                                <div class="col-6">Seguro:</div>
                                <div class="col-6"><asp:Label ID="lblSeguro" runat="server" CssClass="text-warning"></asp:Label></div>
                            </div>
                            
                            <hr />
                            
                            <div class="row mb-2">
                                <div class="col-6"><strong>Total Descuentos:</strong></div>
                                <div class="col-6"><strong><asp:Label ID="lblTotalDescuentos" runat="server" CssClass="text-danger"></asp:Label></strong></div>
                            </div>
                            
                            <div class="row">
                                <div class="col-6"><strong>Salario Neto:</strong></div>
                                <div class="col-6"><strong><asp:Label ID="lblSalarioNeto" runat="server" CssClass="text-success fs-5"></asp:Label></strong></div>
                            </div>
                        </asp:Panel>
                        
                        <div id="noResults" runat="server" visible="true" class="text-muted text-center">
                            <i class="fas fa-money-bill-wave fa-3x mb-3"></i>
                            <p>Ingrese un salario para calcular los descuentos</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>