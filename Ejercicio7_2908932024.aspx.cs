using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2908932024
{
	public partial class Ejercicio7_2908932024 : System.Web.UI.Page
	{
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GenerarBotonesRepeater();
            }
        }

        private void GenerarBotonesRepeater()
        {
            // Generar datos para el Repeater (números 11-100)
            var botonesData = new List<object>();

            for (int i = 11; i <= 100; i++)
            {
                string cssClass = DeterminarClaseCSS(i);
                botonesData.Add(new
                {
                    Numero = i,
                    CssClass = cssClass
                });
            }

            rptBotones.DataSource = botonesData;
            rptBotones.DataBind();
        }

        private string DeterminarClaseCSS(int numero)
        {
            if (EsPrimo(numero))
                return "btn-primo";
            else if (numero % 10 == 0)
                return "btn-multiplo10";
            else if (numero % 2 == 0)
                return "btn-par";
            else
                return "btn-impar";
        }

        private bool EsPrimo(int numero)
        {
            if (numero < 2) return false;
            if (numero == 2) return true;
            if (numero % 2 == 0) return false;

            for (int i = 3; i * i <= numero; i += 2)
            {
                if (numero % i == 0) return false;
            }
            return true;
        }

        protected void BtnNumero_Command(object sender, CommandEventArgs e)
        {
            try
            {
                int numeroSeleccionado = Convert.ToInt32(e.CommandArgument);
                GenerarTablaMultiplicar(numeroSeleccionado);

                // Actualizar labels con información del número
                lblNumeroSeleccionado.Text = numeroSeleccionado.ToString();
                lblNumeroInfo.Text = numeroSeleccionado.ToString();

                // Determinar y mostrar el tipo de número
                string tipoNumero = ObtenerTipoNumero(numeroSeleccionado);
                lblTipoNumero.Text = tipoNumero;
                lblTipoNumero.CssClass = "badge " + ObtenerClaseTipo(numeroSeleccionado);
                lblTipoInfo.Text = tipoNumero;

                // Mostrar información adicional
                MostrarInformacionAdicional(numeroSeleccionado);

                // Mostrar panel de resultados
                pnlTabla.Visible = true;
                noSelection7.Visible = false;

            }
            catch (Exception ex)
            {

            }
        }

        private void MostrarInformacionAdicional(int numero)
        {
            // Aquí puedes agregar más lógica para mostrar información adicional
            // Por ejemplo, si es cuadrado perfecto, factorial, etc.

            string infoExtra = "";

            // Verificar si es cuadrado perfecto
            double raiz = Math.Sqrt(numero);
            if (raiz == Math.Floor(raiz))
            {
                infoExtra += $" (Cuadrado perfecto: {raiz}²)";
            }

            // Verificar si es múltiplo de 5
            if (numero % 5 == 0 && numero % 10 != 0)
            {
                infoExtra += " (Múltiplo de 5)";
            }

            if (!string.IsNullOrEmpty(infoExtra))
            {
                lblTipoInfo.Text += infoExtra;
            }
        }

        private string ObtenerTipoNumero(int numero)
        {
            if (EsPrimo(numero))
                return "Número Primo";
            else if (numero % 10 == 0)
                return "Múltiplo de 10";
            else if (numero % 2 == 0)
                return "Número Par";
            else
                return "Número Impar";
        }

        private string ObtenerClaseTipo(int numero)
        {
            if (EsPrimo(numero))
                return "bg-danger";
            else if (numero % 10 == 0)
                return "bg-purple text-white";
            else if (numero % 2 == 0)
                return "bg-success";
            else
                return "bg-warning text-dark";
        }

        private void GenerarTablaMultiplicar(int numero)
        {
            var tablaData = new List<object>();

            for (int i = 1; i <= 10; i++)
            {
                int resultado = numero * i;
                tablaData.Add(new
                {
                    Operacion = $"{numero} × {i}",
                    Resultado = resultado.ToString()
                });
            }

            rptTabla.DataSource = tablaData;
            rptTabla.DataBind();
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            // Limpiar selección y volver al estado inicial
            pnlTabla.Visible = false;
            noSelection7.Visible = true;

            // Limpiar labels
            lblNumeroSeleccionado.Text = "";
            lblNumeroInfo.Text = "";
            lblTipoNumero.Text = "";
            lblTipoInfo.Text = "";

            // Limpiar tabla
            rptTabla.DataSource = null;
            rptTabla.DataBind();

          
        }

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);
        }
    }
}