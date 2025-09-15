using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_2908932024
{
	public partial class Ejercicio5_2908932024 : System.Web.UI.Page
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
                    // Guardar datos en Session para pasarlos a notas.aspx
                    Session["Nombre"] = txtNombre.Text;
                    Session["Carnet"] = txtCarnet.Text;
                    Session["Materia"] = txtMateria.Text;
                    Session["Parcial1"] = Convert.ToDouble(txtParcial1.Text);
                    Session["Parcial2"] = Convert.ToDouble(txtParcial2.Text);
                    Session["Final"] = Convert.ToDouble(txtFinal.Text);

                    // Redirigir a la página de resultados
                    Response.Redirect("notas.aspx");
                }
                catch (Exception ex)
                {

                }
            }
        }
    }
}