<%@ Page Title="Ejercicio 1" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio1_2908932024.aspx.cs" Inherits="Tarea2_2908932024.Ejercicio1_2908932024" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">Ejercicio 1: Cálculo de Descuentos por Monto de Compra</h2>
        
        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5>Ingrese los Datos</h5>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="txtMonto" class="form-label">Monto de la Compra:</label>
                            <asp:TextBox ID="txtMonto" runat="server" CssClass="form-control" placeholder="0.00"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvMonto" runat="server" 
                                ControlToValidate="txtMonto" 
                                ErrorMessage="El monto es requerido" 
                                CssClass="text-danger" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RangeValidator ID="rvMonto" runat="server" 
                                ControlToValidate="txtMonto" 
                                MinimumValue="0.01" 
                                MaximumValue="999999" 
                                Type="Double" 
                                ErrorMessage="Ingrese un monto válido mayor a 0" 
                                CssClass="text-danger" 
                                Display="Dynamic"></asp:RangeValidator>
                        </div>
                        <asp:Button ID="btnCalcular" runat="server" 
                            Text="Calcular Descuento" 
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
                                    <th>Monto</th>
                                    <th>Descuento</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr><td>$1.00 - $100.00</td><td>10%</td></tr>
                                <tr><td>$100.01 - $400.00</td><td>15%</td></tr>
                                <tr><td>$400.01 - $600.00</td><td>20%</td></tr>
                                <tr><td>$600.01 en adelante</td><td>25%</td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5>Resultados</h5>
                    </div>
                    <div class="card-body">
                        <asp:Panel ID="pnlResultados" runat="server" Visible="false">
                            <div class="result-item mb-3">
                                <strong>Monto de la Compra:</strong>
                                <asp:Label ID="lblMontoCompra" runat="server" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Porcentaje de Descuento:</strong>
                                <asp:Label ID="lblPorcentaje" runat="server" CssClass="text-info"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Monto del Descuento:</strong>
                                <asp:Label ID="lblMontoDescuento" runat="server" CssClass="text-warning"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Total a Pagar:</strong>
                                <asp:Label ID="lblTotalPagar" runat="server" CssClass="text-success fs-4"></asp:Label>
                            </div>
                        </asp:Panel>
                        
                        <div id="noResults" runat="server" visible="true" class="text-muted text-center">
                            <i class="fas fa-calculator fa-3x mb-3"></i>
                            <p>Ingrese un monto para calcular el descuento</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>