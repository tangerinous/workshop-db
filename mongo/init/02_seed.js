db = db.getSiblingDB("marketplace");

const BATCH_SIZE = 500;
const TOTAL_ORDERS = 50000;

let batch = [];

for (let i = 0; i < TOTAL_ORDERS; i++) {
  batch.push({
    userId: Math.floor(Math.random() * 5000),
    status: Math.random() < 0.7 ? "PAID" : "CREATED",
    totalAmount: Math.round(Math.random() * 500 * 100) / 100,
    createdAt: new Date(Date.now() - Math.random() * 90 * 86400000),
    items: [
      {
        productId: Math.floor(Math.random() * 100),
        price: Math.round(Math.random() * 100 * 100) / 100,
        qty: Math.floor(Math.random() * 3) + 1
      }
    ],
    events: Math.random() < 0.5
      ? [{ from: "CREATED", to: "PAID", at: new Date() }]
      : []
  });

  if (batch.length === BATCH_SIZE) {
    db.orders.insertMany(batch);
    batch = [];
  }
}

if (batch.length > 0) {
  db.orders.insertMany(batch);
}
