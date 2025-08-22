using System;
using System.IO;
using System.Web.Mvc;

namespace WebApplication2.Controllers
{
    public class HomeController : Controller
    {
        public ActionResult Index()
        {
            string angularAppPath = Path.Combine(Server.MapPath("~"), "dist", "angular-poc", "browser", "index.html");
            
            if (System.IO.File.Exists(angularAppPath))
            {
                return File(angularAppPath, "text/html");
            }
            else
            {
                // Fallback if Angular app hasn't been built yet
                return Content("Angular application not found. Please build the Angular app first.", "text/plain");
            }
        }
    }
} 