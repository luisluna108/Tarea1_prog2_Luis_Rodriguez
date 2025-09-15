using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2908932024
{
	public partial class Ejercicio2_2908932024 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{

		}

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    double salarioBruto = Convert.ToDouble(txtSalario.Text);

                    // Calcular descuentos
                    double isss = (salarioBruto > 657.25) ? salarioBruto * 0.03 : 0;
                    double renta = (salarioBruto > 857.15) ? salarioBruto * 0.10 : 0;
                    double afp = (salarioBruto > 450.00) ? salarioBruto * 0.05 : 0;
                    double seguro = (salarioBruto < 1000) ? salarioBruto * 0.04 : salarioBruto * 0.06;

                    double totalDescuentos = isss + renta + afp + seguro;
                    double salarioNeto = salarioBruto - totalDescuentos;

                    // Mostrar resultados
                    lblSalarioBruto.Text = salarioBruto.ToString("C2");
                    lblISSS.Text = isss.ToString("C2");
                    lblRenta.Text = renta.ToString("C2");
                    lblAFP.Text = afp.ToString("C2");
                    lblSeguro.Text = seguro.ToString("C2");
                    lblTotalDescuentos.Text = totalDescuentos.ToString("C2");
                    lblSalarioNeto.Text = salarioNeto.ToString("C2");

                    pnlResultados.Visible = true;
                    noResults.Visible = false;
                }
                catch (Exception ex)
                {

                }
            }
        }
    }
}