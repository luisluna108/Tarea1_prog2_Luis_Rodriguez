using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2908932024
{
	public partial class Ejercicio6_2908932024 : System.Web.UI.Page
	{
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GenerarImagenesNumeros();
            }
        }

        private void GenerarImagenesNumeros()
        {
            // Generar imágenes SVG para cada número del 1 al 10
            img1.ImageUrl = GenerarImagenSVG(1, "#FF6B6B", "#FFF");
            img2.ImageUrl = GenerarImagenSVG(2, "#4ECDC4", "#FFF");
            img3.ImageUrl = GenerarImagenSVG(3, "#45B7D1", "#FFF");
            img4.ImageUrl = GenerarImagenSVG(4, "#96CEB4", "#FFF");
            img5.ImageUrl = GenerarImagenSVG(5, "#FFEAA7", "#333");
            img6.ImageUrl = GenerarImagenSVG(6, "#DDA0DD", "#FFF");
            img7.ImageUrl = GenerarImagenSVG(7, "#98D8C8", "#333");
            img8.ImageUrl = GenerarImagenSVG(8, "#F7DC6F", "#333");
            img9.ImageUrl = GenerarImagenSVG(9, "#BB8FCE", "#FFF");
            img10.ImageUrl = GenerarImagenSVG(10, "#85C1E9", "#FFF");
        }

        private string GenerarImagenSVG(int numero, string colorFondo, string colorTexto)
        {
            string svg = $@"
                <svg width='80' height='80' xmlns='http://www.w3.org/2000/svg'>
                    <defs>
                        <linearGradient id='grad{numero}' x1='0%' y1='0%' x2='100%' y2='100%'>
                            <stop offset='0%' style='stop-color:{colorFondo};stop-opacity:1' />
                            <stop offset='100%' style='stop-color:{OscurecerColor(colorFondo)};stop-opacity:1' />
                        </linearGradient>
                    </defs>
                    <rect width='80' height='80' rx='12' ry='12' fill='url(#grad{numero})' stroke='#333' stroke-width='2'/>
                    <text x='40' y='50' font-family='Arial, sans-serif' font-size='28' font-weight='bold' 
                          text-anchor='middle' fill='{colorTexto}' dominant-baseline='central'>{numero}</text>
                    <circle cx='15' cy='15' r='3' fill='{colorTexto}' opacity='0.7'/>
                    <circle cx='65' cy='65' r='3' fill='{colorTexto}' opacity='0.7'/>
                </svg>";

            return "data:image/svg+xml;base64," + Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(svg));
        }

        private string OscurecerColor(string color)
        {
            // Función simple para oscurecer colores hexadecimales
            switch (color)
            {
                case "#FF6B6B": return "#E74C3C";
                case "#4ECDC4": return "#48C9B0";
                case "#45B7D1": return "#3498DB";
                case "#96CEB4": return "#82E0AA";
                case "#FFEAA7": return "#F4D03F";
                case "#DDA0DD": return "#C39BD3";
                case "#98D8C8": return "#85C1E9";
                case "#F7DC6F": return "#F1C40F";
                case "#BB8FCE": return "#A569BD";
                case "#85C1E9": return "#5DADE2";
                default: return color;
            }
        }

        protected void ImgNumero_Command(object sender, CommandEventArgs e)
        {
            try
            {
                int numeroSeleccionado = Convert.ToInt32(e.CommandArgument);
                GenerarTablaMultiplicar(numeroSeleccionado);

                lblNumeroSeleccionado.Text = numeroSeleccionado.ToString();
                pnlTabla.Visible = true;
                noSelection.Visible = false;

            }
            catch (Exception ex)
            {
                
            }
        }

        private void GenerarTablaMultiplicar(int numero)
        {
            var tablaData = new List<object>();

            for (int i = 1; i <= 10; i++)
            {
                tablaData.Add(new
                {
                    Operacion = $"{numero} × {i}",
                    Resultado = (numero * i).ToString()
                });
            }

            rptTabla.DataSource = tablaData;
            rptTabla.DataBind();
        }
    }
}