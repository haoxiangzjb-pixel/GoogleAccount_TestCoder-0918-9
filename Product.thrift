/*
 * Product.thrift
 * Defines the Product struct for inventory management.
 */

namespace java com.example.product
namespace py product_service

// Represents a product in the inventory
struct Product {
  1: required i64 id,           // Unique identifier for the product
  2: required string name,      // Name of the product
  3: optional string description, // Description of the product (can be empty)
  4: required double price,     // Price of the product
  5: optional i32 stock = 0,    // Number of items in stock, defaults to 0 if not set
  6: optional bool isActive = 1 // Whether the product is active for sale, defaults to true
}