set -e

mongosh -u $MONGO_INITDB_ROOT_USERNAME -p $MONGO_INITDB_ROOT_PASSWORD<<EOF
use admin

db.createUser({
  user: '$BL_MONGO_USERNAME',
  pwd: '$BL_MONGO_PASSWORD',
  roles: [{
    role: 'readWrite',
    db: '$BL_MONGO_DATABASE'
  }]
})

use $BL_MONGO_DATABASE

db.createCollection('users');
db.users.createIndex({ user_id: "hashed" });

db.createCollection('poll_votes');
db.poll_votes.createIndex({ poll_id: 1, vote_time: 1 }, {});

EOF
