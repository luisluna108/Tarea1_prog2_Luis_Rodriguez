<%@ Page Title="Ejercicio 6" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ejercicio6_2908932024.aspx.cs" Inherits="Tarea2_2908932024.Ejercicio6_2908932024" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h2 class="text-center mb-4">🎨 Ejercicio 6: Tabla de Multiplicar (1-10) - Con Imágenes</h2>
        
        <div class="text-center mb-4">
            <p class="lead">Haz clic en cualquier imagen con número para ver su tabla de multiplicar</p>
        </div>
        
        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-primary text-white text-center">
                        <h5><i class="fas fa-images"></i> Selecciona un Número (1-10)</h5>
                    </div>
                    <div class="card-body">
                        <div class="d-flex flex-wrap justify-content-center gap-2">
                            <asp:ImageButton ID="img1" runat="server" CommandArgument="1" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 1" />
                            <asp:ImageButton ID="img2" runat="server" CommandArgument="2" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 2" />
                            <asp:ImageButton ID="img3" runat="server" CommandArgument="3" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 3" />
                            <asp:ImageButton ID="img4" runat="server" CommandArgument="4" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 4" />
                            <asp:ImageButton ID="img5" runat="server" CommandArgument="5" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 5" />
                            <asp:ImageButton ID="img6" runat="server" CommandArgument="6" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 6" />
                            <asp:ImageButton ID="img7" runat="server" CommandArgument="7" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 7" />
                            <asp:ImageButton ID="img8" runat="server" CommandArgument="8" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 8" />
                            <asp:ImageButton ID="img9" runat="server" CommandArgument="9" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 9" />
                            <asp:ImageButton ID="img10" runat="server" CommandArgument="10" OnCommand="ImgNumero_Command" CssClass="numero-imagen" ToolTip="Tabla del 10" />
                        </div>
                        
                        <div class="text-center mt-3">
                            <small class="text-muted">💡 Tip: Pasa el mouse sobre las imágenes para ver efectos</small>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5><i class="fas fa-calculator"></i> Tabla de Multiplicar</h5>
                    </div>
                    <div class="card-body" style="max-height: 400px; overflow-y: auto;">
                        <asp:Panel ID="pnlTabla" runat="server" Visible="false">
                            <h4 class="text-center mb-3 text-primary">
                                🔢 Tabla del <asp:Label ID="lblNumeroSeleccionado" runat="server" CssClass="fw-bold"></asp:Label>
                            </h4>
                            
                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead class="table-primary">
                                        <tr>
                                            <th class="text-center">Operación</th>
                                            <th class="text-center">Resultado</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptTabla" runat="server">
                                            <ItemTemplate>
                                                <tr class="tabla-row">
                                                    <td class="text-center fw-bold"><%# Eval("Operacion") %></td>
                                                    <td class="text-center text-primary fs-5"><%# Eval("Resultado") %></td>
                                                </tr>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </tbody>
                                </table>
                            </div>
                        </asp:Panel>
                        
                        <div id="noSelection" runat="server" visible="true" class="text-center text-muted">
                            <i class="fas fa-mouse-pointer fa-4x mb-3 text-info"></i>
                            <h5>¡Selecciona una imagen!</h5>
                            <p>Haz clic en cualquier número para ver su tabla de multiplicar</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <style>
        .numero-imagen {
            width: 80px;
            height: 80px;
            border: 3px solid #007bff;
            border-radius: 15px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin: 5px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        .numero-imagen:hover {
            transform: scale(1.15) rotate(5deg);
            box-shadow: 0 8px 25px rgba(0, 123, 255, 0.4);
            border-color: #0056b3;
        }
        
        .numero-imagen:active {
            transform: scale(1.05);
        }
        
        .tabla-row {
            transition: all 0.2s ease;
        }
        
        .tabla-row:hover {
            background-color: #e3f2fd !important;
            transform: scale(1.02);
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
    </style>
</asp:Content>