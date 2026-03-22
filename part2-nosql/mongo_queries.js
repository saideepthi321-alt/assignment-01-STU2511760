// OP1: insertMany() — insert all 3 documents from sample_documents.json
db.products.insertMany([
  {
    _id: "ELEC1001",
    name: "Samsung 55-inch 4K Smart TV",
    category: "Electronics",
    price: 52000,
    brand: "Samsung",
    warranty_years: 2,
    specifications: {
      resolution: "4K UHD",
      display_type: "LED",
      voltage: "220-240V",
      hdmi_ports: 3,
      smart_tv: true
    },
    ratings: {
      average: 4.5,
      reviews_count: 1200
    },
    available: true,
    tags: ["tv", "smart tv", "electronics"]
  },
  {
    _id: "CLOT2001",
    name: "Men's Casual Cotton Shirt",
    category: "Clothing",
    price: 1499,
    brand: "Allen Solly",
    size_options: ["S", "M", "L", "XL"],
    colors_available: ["Blue", "White", "Black"],
    material: "100% Cotton",
    fit_type: "Regular Fit",
    care_instructions: {
      wash: "Machine wash",
      iron: "Medium heat",
      dry_clean: false
    },
    ratings: {
      average: 4.2,
      reviews_count: 350
    },
    available: true
  },
  {
    _id: "GROC3001",
    name: "Amul Fresh Milk 1L",
    category: "Groceries",
    price: 60,
    brand: "Amul",
    expiry_date: new Date("2024-12-20"),
    manufacturing_date: new Date("2024-12-15"),
    nutritional_info: {
      calories: 60,
      protein: "3.2g",
      fat: "3.5g",
      calcium: "120mg"
    },
    storage_instructions: "Keep refrigerated",
    quantity: {
      unit: "litre",
      value: 1
    },
    organic: false,
    available: true
  }
]);

// OP2: find() — retrieve all Electronics products with price > 20000
db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});

// OP3: find() — retrieve all Groceries expiring before 2025-01-01
db.products.find({
  category: "Groceries",
  expiry_date: { $lt: new Date("2025-01-01") }
});

// OP4: updateOne() — add a "discount_percent" field to a specific product
db.products.updateOne(
  { _id: "ELEC1001" },
  { $set: { discount_percent: 10 } }
);

// OP5: createIndex() — create an index on category field and explain why
db.products.createIndex({ category: 1 });

/*
Why index on category?
- Improves query performance when filtering by category (very common in e-commerce)
- Faster searches for queries like Electronics, Clothing, etc.
- Reduces scan time on large collections
*/