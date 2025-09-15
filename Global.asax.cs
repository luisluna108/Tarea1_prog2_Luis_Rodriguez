using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.SessionState;

namespace Tarea2_2908932024
{
    public class Global : System.Web.HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
            // Agrega este mapeo para resolver el error de UnobtrusiveValidationMode
            System.Web.UI.ScriptManager.ScriptResourceMapping.AddDefinition(
                "jquery",
                new System.Web.UI.ScriptResourceDefinition
                {
                    Path = "~/Scripts/jquery-3.7.1.min.js", // Asegúrate de que esta ruta sea correcta
                    DebugPath = "~/Scripts/jquery-3.7.1.js",
                    CdnPath = "https://code.jquery.com/jquery-3.7.1.min.js",
                    CdnDebugPath = "https://code.jquery.com/jquery-3.7.1.js"
                });
        }
    }
}