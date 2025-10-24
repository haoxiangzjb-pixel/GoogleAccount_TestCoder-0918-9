using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private static readonly List<string> SampleData = new List<string>
        {
            "Item 1",
            "Item 2",
            "Item 3",
            "Item 4",
            "Item 5"
        };

        // GET: api/random
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return SampleData;
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= SampleData.Count)
            {
                return NotFound();
            }

            return SampleData[id];
        }

        // POST: api/random
        [HttpPost]
        public ActionResult<string> Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            SampleData.Add(value);
            return CreatedAtAction(nameof(Get), new { id = SampleData.Count - 1 }, value);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (id < 0 || id >= SampleData.Count)
            {
                return NotFound();
            }

            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            SampleData[id] = value;
            return NoContent();
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 0 || id >= SampleData.Count)
            {
                return NotFound();
            }

            SampleData.RemoveAt(id);
            return NoContent();
        }
    }
}