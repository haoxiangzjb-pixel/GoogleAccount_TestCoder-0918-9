using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Linq;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        private static List<string> items = new List<string> { "Item1", "Item2", "Item3" };

        // GET: api/sample
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return items;
        }

        // GET: api/sample/5
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= items.Count)
            {
                return NotFound();
            }
            
            return items[id];
        }

        // POST: api/sample
        [HttpPost]
        public ActionResult<string> Post([FromBody] string value)
        {
            items.Add(value);
            return CreatedAtAction(nameof(Get), new { id = items.Count - 1 }, value);
        }

        // PUT: api/sample/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (id < 0 || id >= items.Count)
            {
                return NotFound();
            }
            
            items[id] = value;
            return NoContent();
        }

        // DELETE: api/sample/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 0 || id >= items.Count)
            {
                return NotFound();
            }
            
            items.RemoveAt(id);
            return NoContent();
        }
    }
}