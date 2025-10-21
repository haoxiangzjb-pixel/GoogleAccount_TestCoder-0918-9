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
                Id = Guid.NewGuid(),
                Value = new Random().Next(1, 100),
                Timestamp = DateTime.UtcNow
            };
            
            _logger.LogInformation("Random data requested: {Id}", randomData.Id);
            return Ok(randomData);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomData = new
            {
                Id = id,
                Value = new Random().Next(1, 100),
                Message = $"Data for ID: {id}"
            };

            return Ok(randomData);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomRequest request)
        {
            if (request == null)
            {
                return BadRequest("Request body cannot be null");
            }

            var response = new RandomResponse
            {
                Id = Guid.NewGuid(),
                InputValue = request.Value,
                ProcessedValue = request.Value * 2,
                Status = "Processed"
            };

            return CreatedAtAction(nameof(Get), new { id = response.Id }, response);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomRequest request)
        {
            if (request == null || id <= 0)
            {
                return BadRequest("Invalid input data");
            }

            var response = new RandomResponse
            {
                Id = id,
                InputValue = request.Value,
                ProcessedValue = request.Value * 3,
                Status = "Updated"
            };

            return Ok(response);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new
            {
                Id = id,
                Status = "Deleted",
                Message = $"Resource with ID {id} has been deleted"
            };

            _logger.LogInformation("Resource deleted: {Id}", id);
            return Ok(result);
        }
    }

    public class RandomRequest
    {
        public int Value { get; set; }
    }

    public class RandomResponse
    {
        public Guid Id { get; set; }
        public int InputValue { get; set; }
        public int ProcessedValue { get; set; }
        public string Status { get; set; }
    }
}