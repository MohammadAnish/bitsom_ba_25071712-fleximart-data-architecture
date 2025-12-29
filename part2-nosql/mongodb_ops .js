
// MongoDB Operations for FlexiMart Product Catalog
// Run this file using: mongosh < mongodb_operations.js


// Use the fleximart_catalog database
use fleximart_catalog


// Operation 1: Load Data
// Import the provided JSON file into collection 'products'

print("=== Operation 1: Loading Data ===")

// First, drop the collection if it exists to start fresh
db.products.drop()

// NOTE: To load the data, run this command in your terminal (NOT in mongosh):
mongoimport --db fleximart_catalog --collection products --file products_catalog.json --jsonArray

// After running mongoimport, verify data was loaded by running the rest of this file
print("After running mongoimport command, total products loaded:")
print(db.products.countDocuments())
print("")



// Operation 2: Basic Query
// Find all products in "Electronics" category with price less than 50000
// Return only: name, price, stock


print("=== Operation 2: Electronics Products under ₹50,000 ===")

db.products.find(
  {
    category: "Electronics",
    price: { $lt: 50000 }
  },
  {
    _id: 0,
    name: 1,
    price: 1,
    stock: 1
  }
).forEach(product => {
  printjson(product)
})

print("")



// Operation 3: Review Analysis
// Find all products that have average rating >= 4.0
// Use aggregation to calculate average from reviews array


print("=== Operation 3: Products with Average Rating >= 4.0 ===")

db.products.aggregate([
  {
    $project: {
      product_id: 1,
      name: 1,
      category: 1,
      price: 1,
      avg_rating: { $avg: "$reviews.rating" },
      review_count: { $size: "$reviews" }
    }
  },
  {
    $match: {
      avg_rating: { $gte: 4.0 }
    }
  },
  {
    $sort: { avg_rating: -1 }
  }
]).forEach(product => {
  printjson(product)
})

print("")



// Operation 4: Update Operation
// Add a new review to product "ELEC001"
// Review: {user: "U999", rating: 4, comment: "Good value", date: ISODate()}


print("=== Operation 4: Adding New Review to ELEC001 ===")

db.products.updateOne(
  { product_id: "ELEC001" },
  {
    $push: {
      reviews: {
        user_id: "U999",
        username: "NewBuyer",
        rating: 4,
        comment: "Good value for money",
        date: new Date().toISOString().split('T')[0]
      }
    }
  }
)

print("Review added successfully!")
print("Updated product:")

db.products.findOne(
  { product_id: "ELEC001" },
  { 
    _id: 0,
    product_id: 1,
    name: 1, 
    reviews: 1 
  }
)

print("")



// Operation 5: Complex Aggregation
// Calculate average price by category
// Return: category, avg_price, product_count
// Sort by avg_price descending


print("=== Operation 5: Average Price by Category ===")

db.products.aggregate([
  {
    $group: {
      _id: "$category",
      avg_price: { $avg: "$price" },
      product_count: { $sum: 1 },
      min_price: { $min: "$price" },
      max_price: { $max: "$price" },
      total_stock: { $sum: "$stock" }
    }
  },
  {
    $project: {
      _id: 0,
      category: "$_id",
      avg_price: { $round: ["$avg_price", 2] },
      product_count: 1,
      min_price: 1,
      max_price: 1,
      total_stock: 1
    }
  },
  {
    $sort: { avg_price: -1 }
  }
]).forEach(result => {
  printjson(result)
})

print("")
print("=== All MongoDB Operations Completed Successfully! ===")