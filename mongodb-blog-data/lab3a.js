use blogger
// Create 3 users
db.users.insertMany([
  {
    _id: ObjectId("5bb26043708926e438db6cad"),
    name: "Ava Carter",
    email: "ava.carter@example.com"
  },
  {
    _id: ObjectId("5bb26043708926e438db6cae"),
    name: "Marcus Reed",
    email: "marcus.reed@example.com"
  },
  {
    _id: ObjectId("5bb26043708926e438db6caf"),
    name: "Jordan Miles",
    email: "jordan.miles@example.com"
  }
]);

// List users in pretty form
db.users.find().pretty();

// Search for user 5bb26043708926e438db6cad
db.users.find({
  _id: ObjectId("5bb26043708926e438db6cad")
}).pretty();

// Create 3 blog posts
db.blogs.insertMany([
  {
    title: "Why JavaScript Frameworks Matter",
    body: "A modern framework can help developers organize applications and build features faster.",
    slug: "why-javascript-frameworks-matter",
    author: ObjectId("5bb26043708926e438db6cad"),
    comments: [
      {
        user_id: ObjectId("5bb26043708926e438db6caf"),
        comment: "This was helpful and easy to understand.",
        approved: true,
        created_at: ISODate("2026-10-01T12:00:00Z")
      }
    ],
    category: [
      { name: "Technology" }
    ]
  },
  {
    title: "Learning MongoDB",
    body: "MongoDB stores information as flexible documents made up of key-value pairs.",
    slug: "learning-mongodb",
    author: ObjectId("5bb26043708926e438db6cae"),
    comments: [
      {
        user_id: ObjectId("5bb26043708926e438db6cad"),
        comment: "I like the document database approach.",
        approved: true,
        created_at: ISODate("2026-10-02T14:30:00Z")
      }
    ],
    category: [
      { name: "Databases" }
    ]
  },
  {
    title: "Building Better Web Applications",
    body: "Developers can combine databases, APIs, and good application design to build useful web applications.",
    slug: "building-better-web-applications",
    author: ObjectId("5bb26043708926e438db6caf"),
    comments: [
      {
        user_id: ObjectId("5bb26043708926e438db6caf"),
        comment: "Good explanation of how the pieces work together.",
        approved: true,
        created_at: ISODate("2026-10-03T16:15:00Z")
      }
    ],
    category: [
      { name: "Web Development" }
    ]
  }
]);

// Get all posts with comments by user 5bb26043708926e438db6caf
// Display only title and slug
db.blogs.find(
  {
    "comments.user_id": ObjectId("5bb26043708926e438db6caf")
  },
  {
    _id: 0,
    title: 1,
    slug: 1
  }
).pretty();

// Find blogs containing "Framework" in the body, case-insensitive
// Display only title and body
db.blogs.find(
  {
    body: { $regex: "Framework", $options: "i" }
  },
  {
    _id: 0,
    title: 1,
    body: 1
  }
).pretty();

