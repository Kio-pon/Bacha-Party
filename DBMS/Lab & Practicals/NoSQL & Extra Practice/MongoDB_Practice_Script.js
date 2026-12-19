// =====================================================================
//  CS/CE 355/373 Database Systems - Fall 2026
//  MongoDB Queries: practice file
//
//  HOW TO USE
//  1. Open https://www.mycompiler.io/new/mongodb and paste this whole file.
//  2. All queries are commented out (they start with //).
//  3. Remove the // in front of the query you want to try, then press Run.
//  4. Put the // back before trying the next one, so you only see one result.
//
//  The data is deleted and inserted again every time you press Run,
//  so you always start from the same 10 sales.
//
//  Why printjson( ... .toArray() )?  In a file, MongoDB does not show
//  results by itself, so we wrap each query in printjson() to print it.
// =====================================================================


// ------------------------------- DATA --------------------------------
// (Do not comment this part. It creates the sales collection.)

db.sales.drop();

db.sales.insertMany([
  { _id: 1, saleDate: "2025-01-05", storeLocation: "Denver", purchaseMethod: "Online",
    items: [ { name: "laptop", price: 1500, quantity: 1 }, { name: "pens", price: 3, quantity: 10 } ],
    customer: { age: 34, satisfaction: 5 }, couponUsed: false,
    tags: ["electronics", "stationery"] },
  { _id: 2, saleDate: "2025-01-12", storeLocation: "Denver", purchaseMethod: "In store",
    items: [ { name: "notepad", price: 25, quantity: 4 }, { name: "pens", price: 3, quantity: 20 } ],
    customer: { age: 22, satisfaction: 4 }, couponUsed: true,
    tags: ["stationery"] },
  { _id: 3, saleDate: "2025-02-03", storeLocation: "London", purchaseMethod: "Online",
    items: [ { name: "laptop", price: 1800, quantity: 1 }, { name: "backpack", price: 80, quantity: 1 } ],
    customer: { age: 41, satisfaction: 4 }, couponUsed: false,
    tags: ["electronics", "bags"] },
  { _id: 4, saleDate: "2025-02-14", storeLocation: "Seattle", purchaseMethod: "In store",
    items: [ { name: "pens", price: 3, quantity: 5 }, { name: "printer", price: 350, quantity: 1 } ],
    customer: { age: 29, satisfaction: 3 }, couponUsed: false,
    tags: ["stationery", "electronics"] },
  { _id: 5, saleDate: "2025-03-01", storeLocation: "Austin", purchaseMethod: "Online",
    items: [ { name: "monitor", price: 1200, quantity: 2 } ],
    customer: { age: 38, satisfaction: 5 }, couponUsed: true,
    tags: ["electronics"] },
  { _id: 6, saleDate: "2025-03-09", storeLocation: "Denver", purchaseMethod: "Phone",
    items: [ { name: "laptop", price: 2500, quantity: 1 }, { name: "mouse", price: 40, quantity: 1 } ],
    customer: { age: 52, satisfaction: 2 }, couponUsed: false,
    tags: ["electronics"] },
  { _id: 7, saleDate: "2025-03-20", storeLocation: "London", purchaseMethod: "In store",
    items: [ { name: "notepad", price: 25, quantity: 10 }, { name: "pens", price: 3, quantity: 10 } ],
    customer: { age: 26, satisfaction: 4 }, couponUsed: true,
    tags: ["stationery"] },
  { _id: 8, saleDate: "2025-04-02", storeLocation: "Denver", purchaseMethod: "Online",
    items: [ { name: "backpack", price: 80, quantity: 2 }, { name: "pens", price: 3, quantity: 6 } ],
    customer: { age: 31, satisfaction: 5 }, couponUsed: false,
    tags: ["bags", "stationery"] },
  { _id: 9, saleDate: "2025-04-18", storeLocation: "Denver", purchaseMethod: "In store",
    items: [ { name: "monitor", price: 1200, quantity: 1 } ],
    customer: { age: 45, satisfaction: 3 }, couponUsed: false,
    tags: ["electronics"] },
  { _id: 10, saleDate: "2025-05-07", storeLocation: "Seattle", purchaseMethod: "Online",
    items: [ { name: "mouse", price: 40, quantity: 3 }, { name: "pens", price: 3, quantity: 12 } ],
    customer: { age: 23, satisfaction: 4 }, couponUsed: true,
    tags: ["electronics", "stationery"] }
]);


// =====================================================================
//  PART A - find(), projection, limit, skip
//  Pattern: db.collection.find( filter, projection ).sort().limit()
// =====================================================================

// Q1. Display all documents.   SQL: SELECT * FROM sales;
// printjson(db.sales.find().toArray());

// Q2. Count all documents.
// printjson(db.sales.countDocuments());

// Q3. Show only saleDate, storeLocation and purchaseMethod (_id is shown by default).
// printjson(db.sales.find({}, { saleDate: 1, storeLocation: 1, purchaseMethod: 1 }).toArray());

// Q4. Same fields, but hide _id.
// printjson(db.sales.find({}, { _id: 0, saleDate: 1, storeLocation: 1, purchaseMethod: 1 }).toArray());

// Q5. All sales in Denver.   SQL: WHERE storeLocation = 'Denver'
// printjson(db.sales.find({ storeLocation: "Denver" }).toArray());

// Q6. First 2 Denver sales.   SQL: LIMIT 2
// printjson(db.sales.find({ storeLocation: "Denver" }).limit(2).toArray());

// Q7. Next 2 Denver sales (skip the first 2).   SQL: LIMIT 2 OFFSET 2
// printjson(db.sales.find({ storeLocation: "Denver" }).skip(2).limit(2).toArray());


// =====================================================================
//  PART B - Comparison operators: $gt $gte $lt $lte $ne $in
//  Dot notation ("customer.age") reaches inside a nested document.
// =====================================================================

// Q8. Customers older than 40 ($gt).
// printjson(db.sales.find({ "customer.age": { $gt: 40 } }).toArray());

// Q9. Customers aged 30 to 40 inclusive (two conditions on one field).
// printjson(db.sales.find({ "customer.age": { $gte: 30, $lte: 40 } }).toArray());

// Q10. Sales NOT in Denver ($ne).
// printjson(db.sales.find({ storeLocation: { $ne: "Denver" } }).toArray());

// Q11. Sales in Denver, London or Austin ($in).
// printjson(db.sales.find({ storeLocation: { $in: ["Denver", "London", "Austin"] } }).toArray());

// Q12. Filter AND projection together (no _id):
//    Denver sales where the customer is older than 30.
//    Show only saleDate, purchaseMethod and customer.
// printjson(db.sales.find({ storeLocation: "Denver", "customer.age": { $gt: 30 } }, { _id: 0, saleDate: 1, purchaseMethod: 1, customer: 1 }).toArray());


// =====================================================================
//  PART C - Arrays
// =====================================================================

// Q13. tags is a simple array of text values. A plain value matches if
//    it is ANY element of the array: sales tagged "stationery".
// printjson(db.sales.find({ tags: "stationery" }).toArray());

// Q14. Array value + another condition + projection:
//    sales tagged "electronics" where the customer is older than 35.
//    Show only storeLocation and tags (no _id).
// printjson(db.sales.find({ tags: "electronics", "customer.age": { $gt: 35 } }, { _id: 0, storeLocation: 1, tags: 1 }).toArray());

// Q15. items is an array of documents. Use dot notation to match a field
//    inside it: sales that include a monitor.
// printjson(db.sales.find({ "items.name": "monitor" }).toArray());


// =====================================================================
//  PART D - AND and OR
// =====================================================================

// Q16. AND: fields written in the same filter are combined with AND.
//    Online sales with satisfaction 4 or more.
// printjson(db.sales.find({ purchaseMethod: "Online", "customer.satisfaction": { $gte: 4 } }).toArray());

// Q17. Filter on a true/false field: coupon used, but not in Seattle.
// printjson(db.sales.find({ couponUsed: true, storeLocation: { $ne: "Seattle" } }).toArray());

// Q18. OR: Online AND (Denver OR London). $or takes an array of conditions.
// printjson(db.sales.find({ purchaseMethod: "Online", $or: [ { storeLocation: "Denver" }, { storeLocation: "London" } ] }).toArray());

// Q19. OR between two groups, each group has its own AND conditions:
//    (Denver AND satisfaction 5)  OR  (London AND customer older than 40).
// printjson(db.sales.find({ $or: [ { storeLocation: "Denver", "customer.satisfaction": 5 }, { storeLocation: "London", "customer.age": { $gt: 40 } } ] }).toArray());


// =====================================================================
//  PART E - Sorting: 1 = ascending (A-Z, oldest first), -1 = descending
// =====================================================================

// Q20. All sales, oldest first.
// printjson(db.sales.find({}, { _id: 0, saleDate: 1, storeLocation: 1 }).sort({ saleDate: 1 }).toArray());

// Q21. Top 3 oldest customers: sort descending + limit + projection (no _id).
// printjson(db.sales.find({}, { _id: 0, storeLocation: 1, purchaseMethod: 1, customer: 1 }).sort({ "customer.age": -1 }).limit(3).toArray());

// Q22. Sort by two fields: location A-Z, then newest date first inside each location.
//    SQL: ORDER BY storeLocation ASC, saleDate DESC
// printjson(db.sales.find({}, { storeLocation: 1, saleDate: 1 }).sort({ storeLocation: 1, saleDate: -1 }).toArray());


// =====================================================================
//  PART F - INSERT
//  For insert, update and delete, uncomment BOTH lines:
//  the first makes the change, the second shows the result.
// =====================================================================

// Q23. Insert one sale with _id 11.
// printjson(db.sales.insertOne({ _id: 11, saleDate: "2025-05-20", storeLocation: "Austin", purchaseMethod: "Online", items: [ { name: "pens", price: 3, quantity: 8 } ], customer: { age: 28, satisfaction: 4 }, couponUsed: false, tags: ["stationery"] }));
// printjson(db.sales.find({ _id: 11 }).toArray());

// Q24. Insert two sales without _id: MongoDB creates an ObjectId for each.
// printjson(db.sales.insertMany([ { saleDate: "2025-05-21", storeLocation: "Denver", purchaseMethod: "In store", customer: { age: 35, satisfaction: 5 }, couponUsed: true }, { saleDate: "2025-05-22", storeLocation: "London", purchaseMethod: "Phone", customer: { age: 47, satisfaction: 3 }, couponUsed: false } ]));
// printjson(db.sales.countDocuments());


// =====================================================================
//  PART G - UPDATE
// =====================================================================

// Q25. updateOne with $set: change two fields of sale 4.
//    SQL: UPDATE sales SET ... WHERE id = 4
// printjson(db.sales.updateOne({ _id: 4 }, { $set: { couponUsed: true, "customer.satisfaction": 5 } }));
// printjson(db.sales.find({ _id: 4 }).toArray());

// Q26. updateMany with $inc: add 1 to the satisfaction of every London sale.
// printjson(db.sales.updateMany({ storeLocation: "London" }, { $inc: { "customer.satisfaction": 1 } }));
// printjson(db.sales.find({ storeLocation: "London" }).toArray());

// Q27. updateMany on a true/false field: for every sale where NO coupon was used,
//    change purchaseMethod to "Online" AND add a NEW field loyaltyPoints = 50.
//    ($set creates the field if it does not exist yet.)
// printjson(db.sales.updateMany({ couponUsed: false }, { $set: { purchaseMethod: "Online", loyaltyPoints: 50 } }));
// printjson(db.sales.find({ couponUsed: false }).toArray());


// =====================================================================
//  PART H - DELETE
//  Good habit: run find() with the same filter first to see what will go.
// =====================================================================

// Q28. Delete sale 9.
// printjson(db.sales.deleteOne({ _id: 9 }));
// printjson(db.sales.countDocuments());

// Q29. Delete all Seattle sales.
// printjson(db.sales.deleteMany({ storeLocation: "Seattle" }));
// printjson(db.sales.find().toArray());
