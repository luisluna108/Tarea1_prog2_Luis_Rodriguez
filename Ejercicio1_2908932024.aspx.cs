using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2908932024
{
    public partial class Ejercicio1_2908932024 : System.Web.UI.Page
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
                    double monto = Convert.ToDouble(txtMonto.Text);
                    double porcentajeDescuento = 0;

                    // Determinar porcentaje de descuento según tabla
                    if (monto >= 1 && monto <= 100)
                    {
                        porcentajeDescuento = 10;
                    }
                    else if (monto >= 100.01 && monto <= 400)
                    {
                        porcentajeDescuento = 15;
                    }
                    else if (monto >= 400.01 && monto <= 600)
                    {
                        porcentajeDescuento = 20;
                    }
                    else if (monto >= 600.01)
                    {
                        porcentajeDescuento = 25;
                    }

                    double montoDescuento = monto * (porcentajeDescuento / 100);
                    double totalPagar = monto - montoDescuento;

                    // Mostrar resultados
                    lblMontoCompra.Text = monto.ToString("C2");
                    lblPorcentaje.Text = porcentajeDescuento.ToString() + "%";
                    lblMontoDescuento.Text = montoDescuento.ToString("C2");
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
