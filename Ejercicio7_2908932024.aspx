<%@ Page Title="Ejercicio 7" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio7_2908932024.aspx.cs" Inherits="Tarea2_2908932024.Ejercicio7_2908932024" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <h2 class="text-center mb-4">🔢 Ejercicio 7: Tabla de Multiplicar (1-100) - Con Botones</h2>
        
        <div class="text-center mb-3">
            <p class="lead">Haz clic en cualquier botón para ver su tabla de multiplicar</p>
        </div>
        
        <div class="row">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header bg-primary text-white text-center">
                        <h5><i class="fas fa-th"></i> Selecciona un Número (1-100)</h5>
                        <small>Total de botones: 100</small>
                    </div>
                    <div class="card-body" style="max-height: 500px; overflow-y: auto;">
                        <div class="d-flex flex-wrap justify-content-center gap-1">
                            <!-- Fila 1: Números 1-10 -->
                            <div class="w-100 text-center mb-2">
                                <small class="text-muted">1-10</small>
                            </div>
                            <asp:Button ID="btn1" runat="server" Text="1" CommandArgument="1" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-impar" ToolTip="Tabla del 1" />
                            <asp:Button ID="btn2" runat="server" Text="2" CommandArgument="2" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-primo" ToolTip="Tabla del 2" />
                            <asp:Button ID="btn3" runat="server" Text="3" CommandArgument="3" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-primo" ToolTip="Tabla del 3" />
                            <asp:Button ID="btn4" runat="server" Text="4" CommandArgument="4" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-par" ToolTip="Tabla del 4" />
                            <asp:Button ID="btn5" runat="server" Text="5" CommandArgument="5" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-primo" ToolTip="Tabla del 5" />
                            <asp:Button ID="btn6" runat="server" Text="6" CommandArgument="6" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-par" ToolTip="Tabla del 6" />
                            <asp:Button ID="btn7" runat="server" Text="7" CommandArgument="7" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-primo" ToolTip="Tabla del 7" />
                            <asp:Button ID="btn8" runat="server" Text="8" CommandArgument="8" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-par" ToolTip="Tabla del 8" />
                            <asp:Button ID="btn9" runat="server" Text="9" CommandArgument="9" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-impar" ToolTip="Tabla del 9" />
                            <asp:Button ID="btn10" runat="server" Text="10" CommandArgument="10" OnCommand="BtnNumero_Command" CssClass="btn numero-btn btn-multiplo10" ToolTip="Tabla del 10" />
                            
                            <!-- Separador -->
                            <div class="w-100"><hr /></div>
                            
                            <!-- Usamos Repeater para los números 11-100 -->
                            <div class="w-100 text-center mb-2">
                                <small class="text-muted">11-100</small>
                            </div>
                            <asp:Repeater ID="rptBotones" runat="server">
                                <ItemTemplate>
                                    <asp:Button ID="btnNumero" runat="server" 
                                        Text='<%# Eval("Numero") %>' 
                                        CommandArgument='<%# Eval("Numero") %>'
                                        OnCommand="BtnNumero_Command"
                                        CssClass='<%# "btn numero-btn " + Eval("CssClass") %>'
                                        ToolTip='<%# "Tabla del " + Eval("Numero") %>' />
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5><i class="fas fa-list-ol"></i> Tabla de Multiplicar</h5>
                    </div>
                    <div class="card-body" style="max-height: 500px; overflow-y: auto;">
                        <asp:Panel ID="pnlTabla" runat="server" Visible="false">
                            <div class="text-center mb-3">
                                <h4 class="text-primary">
                                    🎯 Tabla del <asp:Label ID="lblNumeroSeleccionado" runat="server" CssClass="fw-bold text-danger"></asp:Label>
                                </h4>
                                <asp:Label ID="lblTipoNumero" runat="server" CssClass="badge"></asp:Label>
                            </div>
                            
                            <div class="table-responsive">
                                <table class="table table-sm table-striped">
                                    <thead class="table-success">
                                        <tr>
                                            <th>Operación</th>
                                            <th class="text-end">Resultado</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptTabla" runat="server">
                                            <ItemTemplate>
                                                <tr class="tabla-row-7">
                                                    <td class="fw-bold"><%# Eval("Operacion") %></td>
                                                    <td class="text-end text-primary fs-6"><%# Eval("Resultado") %></td>
                                                </tr>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </tbody>
                                </table>
                            </div>
                            
                            <div class="text-center mt-3">
                                <div class="row">
                                    <div class="col-6">
                                        <small class="text-muted">
                                            <strong>Número:</strong><br>
                                            <asp:Label ID="lblNumeroInfo" runat="server" CssClass="text-primary"></asp:Label>
                                        </small>
                                    </div>
                                    <div class="col-6">
                                        <small class="text-muted">
                                            <strong>Tipo:</strong><br>
                                            <asp:Label ID="lblTipoInfo" runat="server"></asp:Label>
                                        </small>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Botón para limpiar selección -->
                            <div class="text-center mt-3">
                                <asp:Button ID="btnLimpiar" runat="server" 
                                    Text="🔄 Nueva Selección" 
                                    CssClass="btn btn-outline-secondary btn-sm"
                                    OnClick="btnLimpiar_Click" />
                            </div>
                        </asp:Panel>
                        
                        <div id="noSelection7" runat="server" visible="true" class="text-center text-muted">
                            <i class="fas fa-hand-pointer fa-4x mb-3 text-warning"></i>
                            <h5>¡Elige un número!</h5>
                            <p>Selecciona cualquier número del 1 al 100 para ver su tabla de multiplicar</p>
                            <div class="mt-3">
                                <small class="text-info">
                                    💡 Los colores de los botones indican:<br>
                                    <span class="badge bg-danger me-1">Rojos</span> Números primos<br>
                                    <span class="badge bg-success me-1">Verdes</span> Números pares<br>
                                    <span class="badge bg-warning text-dark me-1">Amarillos</span> Números impares<br>
                                    <span class="badge bg-purple me-1">Morados</span> Múltiplos de 10
                                </small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <style>
        .numero-btn {
            width: 45px;
            height: 35px;
            font-size: 12px;
            font-weight: bold;
            margin: 2px;
            border: 2px solid transparent;
            transition: all 0.2s ease;
        }
        
        .numero-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }
        
        .numero-btn:active {
            transform: scale(0.95);
        }
        
        .btn-primo {
            background-color: #dc3545 !important;
            color: white !important;
            border-color: #c82333 !important;
        }
        
        .btn-par {
            background-color: #28a745 !important;
            color: white !important;
            border-color: #20c997 !important;
        }
        
        .btn-impar {
            background-color: #ffc107 !important;
            color: #333 !important;
            border-color: #e0a800 !important;
        }
        
        .btn-multiplo10 {
            background-color: #6f42c1 !important;
            color: white !important;
            border-color: #5a32a3 !important;
        }
        
        .bg-purple {
            background-color: #6f42c1 !important;
        }
        
        .tabla-row-7 {
            transition: background-color 0.15s ease;
        }
        
        .tabla-row-7:hover {
            background-color: #e8f5e8 !important;
        }
        
        /* Scrollbar personalizado solo con CSS */
        .card-body::-webkit-scrollbar {
            width: 8px;
        }
        
        .card-body::-webkit-scrollbar-track {
            background: #f1f1f1;
            border-radius: 4px;
        }
        
        .card-body::-webkit-scrollbar-thumb {
            background: #007bff;
            border-radius: 4px;
        }
        
        .card-body::-webkit-scrollbar-thumb:hover {
            background: #0056b3;
        }
        
        /* Efectos de hover sin JavaScript */
        .card {
            transition: all 0.3s ease;
        }
        
        .card:hover {
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }
        
        /* Animación para las filas de la tabla */
        .table tbody tr {
            transition: all 0.2s ease;
        }
        
        .table tbody tr:hover {
            background-color: rgba(0, 123, 255, 0.1) !important;
            transform: translateX(3px);
        }
    </style>
</asp:Content>