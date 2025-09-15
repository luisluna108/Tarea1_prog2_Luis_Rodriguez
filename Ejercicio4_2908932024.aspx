<%@ Page Title="Ejercicio 4" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio4_2908932024.aspx.cs" Inherits="Tarea2_2908932024.Ejercicio4_2908932024" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">Ejercicio 4: Descuentos por Rangos de Compra</h2>
        
        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5>Ingrese el Monto de Compra</h5>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="txtCompra" class="form-label">Valor de la Compra:</label>
                            <asp:TextBox ID="txtCompra" runat="server" CssClass="form-control" placeholder="0.00"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCompra" runat="server" 
                                ControlToValidate="txtCompra" 
                                ErrorMessage="El valor de compra es requerido" 
                                CssClass="text-danger" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RangeValidator ID="rvCompra" runat="server" 
                                ControlToValidate="txtCompra" 
                                MinimumValue="0.01" 
                                MaximumValue="999999" 
                                Type="Double" 
                                ErrorMessage="Ingrese un valor válido mayor a 0" 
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
                                    <th>Desde</th>
                                    <th>Hasta</th>
                                    <th>Descuento</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr><td>$0.01</td><td>$1,000.00</td><td>10%</td></tr>
                                <tr><td>$1,000.01</td><td>$3,000.00</td><td>20%</td></tr>
                                <tr><td>$3,000.01</td><td>En adelante</td><td>30%</td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5>Resultados del Cálculo</h5>
                    </div>
                    <div class="card-body">
                        <asp:Panel ID="pnlResultados" runat="server" Visible="false">
                            <div class="result-item mb-3">
                                <strong>Valor Original de Compra:</strong>
                                <asp:Label ID="lblCompraOriginal" runat="server" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Porcentaje de Descuento Aplicado:</strong>
                                <asp:Label ID="lblPorcentaje" runat="server" CssClass="text-info"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Valor a Descontar:</strong>
                                <asp:Label ID="lblValorDescontar" runat="server" CssClass="text-warning"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Total a Pagar:</strong>
                                <asp:Label ID="lblTotalPagar" runat="server" CssClass="text-success fs-4"></asp:Label>
                            </div>
                        </asp:Panel>
                        
                        <div id="noResults" runat="server" visible="true" class="text-muted text-center">
                            <i class="fas fa-percentage fa-3x mb-3"></i>
                            <p>Ingrese el valor de compra para calcular el descuento</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>