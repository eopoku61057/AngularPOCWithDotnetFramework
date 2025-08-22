using System;
using System.Collections.Generic;
using System.Web.Http;

namespace WebApplication2.Controllers
{
    public class ContentController : ApiController
    {
        [HttpGet]
        [Route("api/content")]
        public IHttpActionResult GetContent()
        {
            var content = new
            {
                title = "Welcome to .NET + Angular Integration!",
                subtitle = "Your full-stack application is running successfully! 🎉",
                features = new List<string>
                {
                    "Angular 18 Frontend",
                    ".NET Framework Web API",
                    "Real-time Development Scripts",
                    "Full-Stack Monitoring",
                    "Hot Reload Development"
                },
                stats = new
                {
                    angularVersion = "18.0.0",
                    dotnetVersion = "4.8",
                    lastUpdated = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss"),
                    status = "Running"
                },
                links = new List<object>
                {
                    new { title = "Angular Documentation", url = "https://angular.dev" },
                    new { title = ".NET Documentation", url = "https://docs.microsoft.com/dotnet" },
                    new { title = "GitHub Repository", url = "https://github.com/eopoku61057/AngularPOCWithDotnetFramework" }
                }
            };

            return Ok(content);
        }

        [HttpGet]
        [Route("api/content/features")]
        public IHttpActionResult GetFeatures()
        {
            var features = new List<object>
            {
                new { 
                    name = "Angular Development", 
                    description = "Modern frontend framework with hot reload",
                    icon = "🚀",
                    status = "Active"
                },
                new { 
                    name = ".NET Web API", 
                    description = "Robust backend with RESTful endpoints",
                    icon = "🔧",
                    status = "Active"
                },
                new { 
                    name = "Development Scripts", 
                    description = "Automated setup and monitoring",
                    icon = "📱",
                    status = "Active"
                },
                new { 
                    name = "Full-Stack Integration", 
                    description = "Seamless frontend-backend communication",
                    icon = "⚡",
                    status = "Active"
                }
            };

            return Ok(features);
        }

        [HttpGet]
        [Route("api/content/status")]
        public IHttpActionResult GetStatus()
        {
            var status = new
            {
                timestamp = DateTime.Now,
                environment = "Development",
                angularServer = "Running on port 4200",
                dotnetServer = "Running on port 44351",
                database = "Not configured",
                version = "1.0.0"
            };

            return Ok(status);
        }
    }
} 