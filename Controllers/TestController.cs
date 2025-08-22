using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Http;

namespace WebApplication2.Controllers
{
    public class TestController : ApiController
    {
        public IHttpActionResult Get()
        {
            return Ok(new { message = "Hello from .NET Web API!", timestamp = DateTime.Now });
        }

        public IHttpActionResult GetHello(string name)
        {
            return Ok(new { message = $"Hello {name} from .NET Web API!", timestamp = DateTime.Now });
        }
    }
} 