using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2908932024
{
	public partial class Notas : System.Web.UI.Page
	{
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                MostrarResultados();
            }
        }

        private void MostrarResultados()
        {
            try
            {
                if (Session["Nombre"] != null)
                {
                    lblNombre.Text = Session["Nombre"].ToString();
                    lblCarnet.Text = Session["Carnet"].ToString();
                    lblMateria.Text = Session["Materia"].ToString();

                    double parcial1 = Convert.ToDouble(Session["Parcial1"]);
                    double parcial2 = Convert.ToDouble(Session["Parcial2"]);
                    double final = Convert.ToDouble(Session["Final"]);

                    lblParcial1.Text = parcial1.ToString("0.0");
                    lblParcial2.Text = parcial2.ToString("0.0");
                    lblFinal.Text = final.ToString("0.0");

                    // Calcular promedio (30% cada parcial, 40% examen final)
                    double promedio = (parcial1 * 0.3) + (parcial2 * 0.3) + (final * 0.4);
                    lblPromedio.Text = promedio.ToString("0.00");

                    // Determinar estado
                    if (promedio >= 6.0)
                    {
                        lblEstado.Text = "APROBADO";
                        lblEstado.CssClass += " text-success";
                    }
                    else
                    {
                        lblEstado.Text = "REPROBADO";
                        lblEstado.CssClass += " text-danger";
                    }
                }
                else
                {
                    Response.Redirect("Ejercicio5_2908932024.aspx");
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    "alert('Error: " + ex.Message + "');", true);
            }
        }
    }
}