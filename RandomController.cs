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
            var randomNumbers = new int[5];
            var random = new Random();
            for (int i = 0; i < 5; i++)
            {
                randomNumbers[i] = random.Next(1, 100);
            }
            
            return Ok(randomNumbers);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }
            
            var randomValue = new Random().Next(1, id + 1);
            return Ok(new { id = id, randomValue = randomValue });
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomRequest request)
        {
            if (request == null || request.Count <= 0)
            {
                return BadRequest("Request must include a positive count value");
            }

            var randomValues = new List<int>();
            var random = new Random();
            for (int i = 0; i < request.Count; i++)
            {
                randomValues.Add(random.Next(request.MinValue ?? 1, request.MaxValue ?? 100));
            }
            
            return Ok(randomValues);
        }
    }

    public class RandomRequest
    {
        public int Count { get; set; }
        public int? MinValue { get; set; }
        public int? MaxValue { get; set; }
    }
}