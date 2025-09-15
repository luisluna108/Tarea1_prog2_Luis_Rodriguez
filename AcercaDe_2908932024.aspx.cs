using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace Tarea2_2908932024
{
	public partial class AcercaDe_2908932024 : System.Web.UI.Page
	{
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                InicializarPagina();
            }
        }

        private void InicializarPagina()
        {
            // Aquí puedes agregar lógica adicional si necesitas
            // Por ejemplo, obtener información dinámica, fechas, etc.

            // Establecer el título de la página
            Page.Title = "Acerca de - Luis Antonio Rodriguez Luna";

            // Agregar meta descripción
            HtmlMeta metaDescription = new HtmlMeta();
            metaDescription.Name = "description";
            metaDescription.Content = "Información del estudiante Luis Antonio Rodriguez Luna - Carnet 29-0893-2024 - Programación 2";
            Page.Header.Controls.Add(metaDescription);

        }

        protected override void OnPreRender(EventArgs e)
        {
            base.OnPreRender(e);

        }
    }
}