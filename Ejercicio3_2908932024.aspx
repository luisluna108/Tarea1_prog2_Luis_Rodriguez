<%@ Page Title="Ejercicio 3" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio3_2908932024.aspx.cs" Inherits="Tarea2_2908932024.Ejercicio3_2908932024" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">Ejercicio 3: Descuento por Cantidad de Artículos</h2>
        
        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5>Ingrese los Datos de la Compra</h5>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="txtCantidad" class="form-label">Cantidad de Artículos:</label>
                            <asp:TextBox ID="txtCantidad" runat="server" CssClass="form-control" placeholder="0"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCantidad" runat="server" 
                                ControlToValidate="txtCantidad" 
                                ErrorMessage="La cantidad es requerida" 
                                CssClass="text-danger" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RangeValidator ID="rvCantidad" runat="server" 
                                ControlToValidate="txtCantidad" 
                                MinimumValue="1" 
                                MaximumValue="1000" 
                                Type="Integer" 
                                ErrorMessage="Ingrese una cantidad válida (1-1000)" 
                                CssClass="text-danger" 
                                Display="Dynamic"></asp:RangeValidator>
                        </div>
                        
                        <div class="mb-3">
                            <label for="txtTotalSinDescuento" class="form-label">Total a Pagar (Sin Descuento):</label>
                            <asp:TextBox ID="txtTotalSinDescuento" runat="server" CssClass="form-control" placeholder="0.00"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvTotal" runat="server" 
                                ControlToValidate="txtTotalSinDescuento" 
                                ErrorMessage="El total es requerido" 
                                CssClass="text-danger" 
                                Display="Dynamic"></asp:RequiredFieldValidator>
                            <asp:RangeValidator ID="rvTotal" runat="server" 
                                ControlToValidate="txtTotalSinDescuento" 
                                MinimumValue="0.01" 
                                MaximumValue="999999" 
                                Type="Double" 
                                ErrorMessage="Ingrese un total válido mayor a 0" 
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
                        <h6>Tabla de Descuentos por Cantidad</h6>
                    </div>
                    <div class="card-body">
                        <table class="table table-sm">
                            <thead>
                                <tr>
                                    <th>Cantidad de Artículos</th>
                                    <th>Descuento</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr><td>1 hasta 5</td><td>10%</td></tr>
                                <tr><td>6 hasta 10</td><td>20%</td></tr>
                                <tr><td>11 hasta 15</td><td>30%</td></tr>
                                <tr><td>16 hasta 20</td><td>40%</td></tr>
                                <tr><td>21 en adelante</td><td>50%</td></tr>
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
                                <strong>Cantidad de Artículos:</strong>
                                <asp:Label ID="lblCantidadArticulos" runat="server" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Total Sin Descuento:</strong>
                                <asp:Label ID="lblTotalSinDescuento" runat="server" CssClass="text-secondary"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Porcentaje de Descuento:</strong>
                                <asp:Label ID="lblPorcentajeDescuento" runat="server" CssClass="text-info"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Descuento Aplicado:</strong>
                                <asp:Label ID="lblDescuentoAplicado" runat="server" CssClass="text-warning"></asp:Label>
                            </div>
                            <div class="result-item mb-3">
                                <strong>Total a Pagar con Descuento:</strong>
                                <asp:Label ID="lblTotalConDescuento" runat="server" CssClass="text-success fs-4"></asp:Label>
                            </div>
                            <div class="result-item">
                                <strong>Ahorro Obtenido:</strong>
                                <asp:Label ID="lblAhorro" runat="server" CssClass="text-danger fw-bold"></asp:Label>
                            </div>
                        </asp:Panel>
                        
                        <div id="noResults" runat="server" visible="true" class="text-muted text-center">
                            <i class="fas fa-shopping-cart fa-3x mb-3"></i>
                            <p>Ingrese la cantidad de artículos y el total para calcular el descuento</p>
                        </div>
                    </div>
                </div>
                
                <!-- Panel adicional para mostrar detalles -->
                <asp:Panel ID="pnlDetalles" runat="server" Visible="false" CssClass="mt-3">
                    <div class="card">
                        <div class="card-header bg-warning text-dark">
                            <h6><i class="fas fa-info-circle"></i> Información Adicional</h6>
                        </div>
                        <div class="card-body">
                            <p><strong>Rango de Descuento:</strong> <asp:Label ID="lblRangoDescuento" runat="server"></asp:Label></p>
                            <p><strong>Precio Promedio por Artículo:</strong> <asp:Label ID="lblPrecioPromedio" runat="server"></asp:Label></p>
                            <p><strong>Precio Promedio con Descuento:</strong> <asp:Label ID="lblPrecioPromedioDescuento" runat="server"></asp:Label></p>
                        </div>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>