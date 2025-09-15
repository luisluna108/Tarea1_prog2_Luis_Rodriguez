using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2908932024
{
	public partial class Ejercicio4_2908932024 : System.Web.UI.Page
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
                    double valorCompra = Convert.ToDouble(txtCompra.Text);
                    double porcentajeDescuento = 0;

                    // Determinar porcentaje de descuento según tabla
                    if (valorCompra >= 0.01 && valorCompra <= 1000.00)
                    {
                        porcentajeDescuento = 10;
                    }
                    else if (valorCompra >= 1000.01 && valorCompra <= 3000.00)
                    {
                        porcentajeDescuento = 20;
                    }
                    else if (valorCompra >= 3000.01)
                    {
                        porcentajeDescuento = 30;
                    }

                    double valorDescontar = valorCompra * (porcentajeDescuento / 100);
                    double totalPagar = valorCompra - valorDescontar;

                    // Mostrar resultados
                    lblCompraOriginal.Text = valorCompra.ToString("C2");
                    lblPorcentaje.Text = porcentajeDescuento.ToString() + "%";
                    lblValorDescontar.Text = valorDescontar.ToString("C2");
                    lblTotalPagar.Text = totalPagar.ToString("C2");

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