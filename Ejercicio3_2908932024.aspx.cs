using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2908932024
{
	public partial class Ejercicio3_2908932024 : System.Web.UI.Page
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
                    int cantidadArticulos = Convert.ToInt32(txtCantidad.Text);
                    double totalSinDescuento = Convert.ToDouble(txtTotalSinDescuento.Text);
                    double porcentajeDescuento = 0;
                    string rangoDescuento = "";

                    // Determinar porcentaje de descuento según la cantidad de artículos
                    if (cantidadArticulos >= 1 && cantidadArticulos <= 5)
                    {
                        porcentajeDescuento = 10;
                        rangoDescuento = "1 hasta 5 artículos";
                    }
                    else if (cantidadArticulos >= 6 && cantidadArticulos <= 10)
                    {
                        porcentajeDescuento = 20;
                        rangoDescuento = "6 hasta 10 artículos";
                    }
                    else if (cantidadArticulos >= 11 && cantidadArticulos <= 15)
                    {
                        porcentajeDescuento = 30;
                        rangoDescuento = "11 hasta 15 artículos";
                    }
                    else if (cantidadArticulos >= 16 && cantidadArticulos <= 20)
                    {
                        porcentajeDescuento = 40;
                        rangoDescuento = "16 hasta 20 artículos";
                    }
                    else if (cantidadArticulos >= 21)
                    {
                        porcentajeDescuento = 50;
                        rangoDescuento = "21 o más artículos";
                    }

                    // Realizar cálculos
                    double descuentoAplicado = totalSinDescuento * (porcentajeDescuento / 100);
                    double totalConDescuento = totalSinDescuento - descuentoAplicado;
                    double precioPromedio = totalSinDescuento / cantidadArticulos;
                    double precioPromedioDescuento = totalConDescuento / cantidadArticulos;

                    // Mostrar resultados principales
                    lblCantidadArticulos.Text = cantidadArticulos.ToString() + " artículos";
                    lblTotalSinDescuento.Text = totalSinDescuento.ToString("C2");
                    lblPorcentajeDescuento.Text = porcentajeDescuento.ToString() + "%";
                    lblDescuentoAplicado.Text = descuentoAplicado.ToString("C2");
                    lblTotalConDescuento.Text = totalConDescuento.ToString("C2");
                    lblAhorro.Text = descuentoAplicado.ToString("C2");

                    // Mostrar detalles adicionales
                    lblRangoDescuento.Text = rangoDescuento;
                    lblPrecioPromedio.Text = precioPromedio.ToString("C2");
                    lblPrecioPromedioDescuento.Text = precioPromedioDescuento.ToString("C2");

                    // Hacer visibles los paneles de resultados
                    pnlResultados.Visible = true;
                    pnlDetalles.Visible = true;
                    noResults.Visible = false;

                }
                catch (Exception ex)
                {

                }
            }
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            // Agregar estilos adicionales si es necesario
            if (pnlResultados.Visible)
            {
                // Añadir clase CSS para animación de resultados
                pnlResultados.CssClass += " fade-in";
            }
        }
    }
}