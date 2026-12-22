#!/bin/bash
set -euo pipefail

if [ -z "${GMS_RUNNER_MONGO_ADMIN_URI:-}" ]; then
    echo "No connection string provided. Connecting using root credentials."
    MONGO_ARGS=(-u "mongo_broker" -p "$MONGO_INITDB_ROOT_PASSWORD")
else
    echo "Connecting to external MongoDB using Connection String."
    MONGO_ARGS=("$GMS_RUNNER_MONGO_ADMIN_URI")
fi

# Skip setup if the database has already been initialized
SCHEMA_EXISTS=$(mongosh "${MONGO_ARGS[@]}" --quiet --eval "
  print(db.getSiblingDB('${MONGO_DATABASE}')
          .getCollectionInfos({ name: 'schema_migrations' }).length > 0)
" | tail -n 1 | tr -d '[:space:]')

if [ "$SCHEMA_EXISTS" = "true" ]; then
    echo "schema_migrations already exists in '${MONGO_DATABASE}'. Skipping Mongo setup."
    exit 0
fi

echo "schema_migrations not found. Running initial Mongo setup."

mongosh "${MONGO_ARGS[@]}" << EOF
db = db.getSiblingDB("${MONGO_DATABASE}");

db.createRole({
  role: "job_watcher",
  roles: [],
  privileges: [
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "fs.files"
      },
      actions: ["find", "update"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "hypercubes",
      },
      actions: ["find", "update"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "job_labels",
      },
      actions: ["find", "update"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "instance_info",
      },
      actions: ["find", "update"],
    }
  ],
});


db.createRole({
  role: "job_spawner",
  roles: [],
  privileges: [
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "fs.files",
      },
      actions: ["find"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "job_labels",
      },
      actions: ["find", "update"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "instance_info",
      },
      actions: ["find", "update"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "hypercubes",
      },
      actions: ["find", "update"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "dependencies",
      },
      actions: ["find", "remove"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "license_relations",
      },
      actions: ["find"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "licenses",
      },
      actions: ["find"],
    },
  ],
});

db.createRole({
  role: "dependency_handler",
  roles: [],
  privileges: [
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "dependencies",
      },
      actions: ["find", "update", "remove"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "hypercubes",
      },
      actions: ["update"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "engine_config",
      },
      actions: ["find"],
    },
  ],
});

db.createRole({
  role: "event_manager",
  roles: [],
  privileges: [
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "hypercubes",
      },
      actions: ["find"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "engine_config",
      },
      actions: ["find"],
    },
  ],
});

db.createRole({
  role: "event_manager_role2",
  roles: [],
  privileges: [
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "job_labels",
      },
      actions: ["find"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "webhook_events_disabled",
      },
      actions: ["find", "insert", "update"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "webpush_config",
      },
      actions: ["find", "insert"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "secrets",
      },
      actions: ["find"],
    },
  ],
});

db.createRole({
  role: "forward_proxy_role",
  roles: [],
  privileges: [
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "engine_config",
      },
      actions: ["find"],
    },
  ],
});


db.createRole({
  role: "job_canceler",
  roles: [],
  privileges: [
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "hypercubes",
      },
      actions: ["find", "update"],
    },
    {
      resource: {
        db: "${MONGO_DATABASE}",
        collection: "dependencies",
      },
      actions: ["find", "remove"],
    },
  ],
});

db.createUser({
  user: "k8s_job_watcher",
  pwd: "${GMS_RUNNER_MONGO_K8S_JOB_WATCHER_PWD}",
  roles: ["job_watcher"],
});


db.createUser({
  user: "job_spawner",
  pwd: "${GMS_RUNNER_MONGO_SPWN_PWD}",
  roles: ["job_spawner"],
});

db.createUser({
  user: "dep_check",
  pwd: "${GMS_RUNNER_MONGO_DEPENDENCY_CHECK_PWD}",
  roles: ["dependency_handler"],
});

db.createUser({
  user: "event_manager",
  pwd: "${GMS_RUNNER_MONGO_EVENT_MANAGER_PWD}",
  roles: ["event_manager", "event_manager_role2"],
});

db.createUser({
  user: "forward_proxy",
  pwd: "${GMS_RUNNER_MONGO_FORWARD_PROXY_PWD}",
  roles: ["forward_proxy_role"],
});

db.createUser({
  user: "k8s_job_canceler",
  pwd: "${GMS_RUNNER_MONGO_K8S_CANCEL_PWD}",
  roles: ["job_canceler"],
});

db.namespaces.drop();
db.namespaces.createIndex({ name: 1 }, { unique: true });
db.namespaces.insertOne({ name: "global", permissions: {} });

db.instance_info.createIndex({ label: 1 }, { unique: true });

db.fs.files.createIndex(
  { filename: 1, "metadata.namespace_id": 1 },
  { unique: true }
);
db.fs.files.createIndex(
  {
    "metadata.submission_id": 1,
    "metadata.type": 1,
    "metadata.namespace_id": 1
  },
  {
    name: "files_subid_type_ns",
    partialFilterExpression: {
      "metadata.submission_id": { \$exists: true },
      "metadata.type": { \$exists: true }
    }
  }
);
db.fs.files.createIndex(
  { "metadata.app_user_id": 1, "metadata.type": 1 },
  { name: "disk_quota_usage_index" }
);
db.fs.files.createIndex(
  { "metadata.upload_id": 1 },
  {
    name: "files_upload_id",
    partialFilterExpression: { "metadata.upload_id": { \$exists: true } }
  }
);

db.secrets.drop();
db.secrets.createIndex({ type: 1 }, { unique: true });

db.job_labels.drop()
db.job_labels.createIndex({ submission_id: 1 });

db.hypercubes.createIndex({ "base_definition.status": 1 }, { name: "hypercubes_status_index" });
db.hypercube_jobs.createIndex(
  { hypercube_id: 1, job_number: 1 },
  { name: "hypercube_jobs_hypercube_index" }
);

db.createUser({
  user: "mongo_broker",
  pwd: "${GMS_RUNNER_MONGO_BROKER_PWD}",
  roles: [
    {
      role: "readWrite",
      db: "${MONGO_DATABASE}",
    },
  ],
});

db.createUser({
  user: "mongo_worker",
  pwd: "${GMS_RUNNER_MONGO_WORKER_PWD}",
  roles: [
    {
      role: "readWrite",
      db: "${MONGO_DATABASE}",
    },
  ],
});

db.createUser({
  user: "stein",
  pwd: "${GMS_RUNNER_MONGO_HYPERCUBE_APPENDER_PWD}",
  roles: [
    {
      role: "readWrite",
      db: "${MONGO_DATABASE}",
    },
  ],
});

db.createUser({
  user: "jack",
  pwd: "${GMS_RUNNER_MONGO_CLEANER_PWD}",
  roles: [
    {
      role: "readWrite",
      db: "${MONGO_DATABASE}",
    },
  ],
});

db.schema_migrations.drop();
db.schema_migrations.insertOne({
  dirty: false,
  version: 16,
});


EOF
echo "Mongo setup complete"
