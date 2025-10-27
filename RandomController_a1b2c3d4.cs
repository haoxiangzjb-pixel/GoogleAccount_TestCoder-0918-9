using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomData = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                Timestamp = DateTime.UtcNow
            };

            return Ok(randomData);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomItem = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100
            };

            return Ok(randomItem);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomItemModel model)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            // Process the model (in a real app, you'd likely save to a database)
            var response = new
            {
                Id = new Random().Next(1, 1000),
                Name = model.Name,
                ProcessedAt = DateTime.UtcNow,
                Status = "Created"
            };

            return Ok(response);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomItemModel model)
        {
            if (!ModelState.IsValid)
            {
                return BadRequest(ModelState);
            }

            var response = new
            {
                Id = id,
                Name = model.Name,
                UpdatedAt = DateTime.UtcNow,
                Status = "Updated"
            };

            return Ok(response);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // In a real application, you would delete the item from storage
            var response = new
            {
                Id = id,
                DeletedAt = DateTime.UtcNow,
                Status = "Deleted"
            };

            return Ok(response);
        }
    }

    public class RandomItemModel
    {
        public string Name { get; set; } = string.Empty;
        public double Value { get; set; }
    }
}