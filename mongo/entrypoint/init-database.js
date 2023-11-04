db.createCollection('users');
db.users.createIndex({ user_id: "hashed" });

db.createCollection('poll_votes');
db.poll_votes.createIndex({ poll_id: 1, vote_time: 1 }, {});
