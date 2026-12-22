# gams-engine

Official Helm chart for GAMS Engine. A scalable job and user management system for GAMS optimization models in Kubernetes.

## `chart.version`

0.25.0

## `chart.type`

application

## `chart.appVersion`

26.12.22

## `chart.kubeVersion`

>= 1.29.0-0

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| GAMS Development Corp. | <support@gams.com> | <https://gams.com> |

# Introduction

Welcome to the official Helm chart for **gams-engine**.
This chart bootstraps a GAMS Engine deployment on a Kubernetes cluster using the Helm package manager.

It deploys the complete GAMS Engine stack, including:
- **Broker**: The core API and job manager.
- **Job Spawner**: Manages Kubernetes Jobs for optimization models.
- **Database**: PostgreSQL and MongoDB.
- **Queue**: RabbitMQ for message passing.

# Prerequisites

- Kubernetes >= 1.29.0-0
- Helm 3.0+
- PV provisioner in the cluster

# Installing the Chart

To install the chart with the release name `my-engine`:

```console
# 1. Add the GAMS Helm repository
helm repo add gams https://charts.gams.com/
helm repo update

# 2. Install the chart
helm install my-engine gams/gams-engine --namespace gams --create-namespace
```
# Configuration

The following table lists the configurable parameters of the GAMS Engine chart and their default values.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| broker.affinity | object | `{}` | Affinity settings for pod assignment |
| broker.apiVersion2.affinity | object | `{}` | Affinity settings for pod assignment |
| broker.apiVersion2.enabled | bool | `false` | Enable Broker API Version 2 (beta) |
| broker.apiVersion2.extraEnv | list | `[]` | Extra environment variables for broker v2 |
| broker.apiVersion2.image.pullSecrets | list | `[]` | Image pull secrets |
| broker.apiVersion2.image.registry | string | `"docker.io/gams"` | Image registry |
| broker.apiVersion2.image.repository | string | `"engine-brokerv2"` | Image repository |
| broker.apiVersion2.image.tag | string | `""` | Image tag |
| broker.apiVersion2.maxReplicas | int | `3` | Max replicas for Broker API Version 2 HPA |
| broker.apiVersion2.minReplicas | int | `1` | Min replicas for Broker API Version 2 HPA |
| broker.apiVersion2.networkPolicy.extraEgress | list | `[]` | Extra egress rules |
| broker.apiVersion2.networkPolicy.extraIngress | list | `[]` | Extra ingress rules |
| broker.apiVersion2.networkPolicy.ingress | list | `[{"ports":[{"port":5000,"protocol":"TCP"}]}]` | Ingress rules for the Broker V2 |
| broker.apiVersion2.resources.limits | object | `{"memory":"1000Mi"}` | Resource limits |
| broker.apiVersion2.resources.requests | object | `{"cpu":"600m","memory":"1000Mi"}` | Resource requests |
| broker.apiVersion2.service.annotations | object | `{}` |  |
| broker.apiVersion2.service.port | int | `5000` | Service Port |
| broker.apiVersion2.service.type | string | `"ClusterIP"` | Service Type (ClusterIP, NodePort, LoadBalancer) |
| broker.extraEnv | list | `[]` | Extra environment variables for broker |
| broker.maxReplicas | int | `10` | Max replicas for Broker HPA |
| broker.minReplicas | int | `1` | Min replicas for Broker HPA |
| broker.monitoring.metricsEnabled | bool | `false` | Expose metrics at /api/metrics |
| broker.monitoring.podMonitorEnabled | bool | `false` | Create a Prometheus Operator PodMonitor |
| broker.networkPolicy.extraEgress | list | `[]` | Extra egress rules |
| broker.networkPolicy.extraIngress | list | `[]` | Extra ingress rules |
| broker.networkPolicy.ingress | list | `[{"ports":[{"port":4000,"protocol":"TCP"}]}]` | Ingress rules for the Broker |
| broker.nginx.disableRequestLimit | bool | `false` | Disable nginx request rate limiting (5r/s, burst 20) on the Broker |
| broker.nginx.image.pullSecrets | list | `[]` | Image pull secrets |
| broker.nginx.image.registry | string | `"docker.io/gams"` | Image registry |
| broker.nginx.image.repository | string | `"engine-nginx"` | Image repository |
| broker.nginx.image.tag | string | `""` | Image tag |
| broker.nginx.resources.limits | object | `{"memory":"200Mi"}` | Resource limits |
| broker.nginx.resources.requests | object | `{"cpu":"100m","memory":"100Mi"}` | Resource requests |
| broker.service.annotations | object | `{}` |  |
| broker.service.port | int | `4000` | Service Port |
| broker.service.type | string | `"ClusterIP"` | Service Type (ClusterIP, NodePort, LoadBalancer) |
| broker.uwsgi.image.pullSecrets | list | `[]` | Image pull secrets |
| broker.uwsgi.image.registry | string | `"docker.io/gams"` | Image registry |
| broker.uwsgi.image.repository | string | `"engine-broker"` | Image repository |
| broker.uwsgi.image.tag | string | `""` | Image tag |
| broker.uwsgi.numProcesses | int | `1` | Number of uWSGI worker processes the broker runs (defaults to 1) |
| broker.uwsgi.resources.limits | object | `{"memory":"1000Mi"}` | Resource limits |
| broker.uwsgi.resources.requests | object | `{"cpu":"600m","memory":"1000Mi"}` | Resource requests |
| cleaner.affinity | object | `{}` | Affinity settings for pod assignment |
| cleaner.extraEnv | list | `[]` | Extra environment variables for cleaner |
| cleaner.image.pullSecrets | list | `[]` | Image pull secrets |
| cleaner.image.registry | string | `"docker.io/gams"` | Image registry |
| cleaner.image.repository | string | `"engine-cleaner"` | Image repository |
| cleaner.image.tag | string | `""` | Image tag |
| cleaner.resources.limits | object | `{"memory":"1000Mi"}` | Resource limits |
| cleaner.resources.requests | object | `{"cpu":"100m","memory":"1000Mi"}` | Resource requests |
| config.cleanerHeartbeatSeconds | int | `300` | Interval (seconds) for the background cleaner process |
| config.disable_x509_strict_validation_k8s_client | string | `"false"` | Disables strict X509 certificate validation for the K8s client |
| config.licenseCheck.blockingMode | bool | `true` | If reservation fails, when blockingMode is true it will not try next job but it will keep on trying to get reservation for current one |
| config.licenseCheck.enabled | bool | `true` | Should job spawner check license and get reservation before creating the pod |
| config.licenseCheck.licenseServerTimeoutSeconds | int | `10` | How much time to wait for the license server to reply |
| config.licenseCheck.retryBackoffSeconds | int | `5` | How much time to wait before retrying in the blocking mode |
| config.maxDataSize | string | `"1000"` | Max combined size of model and its data in MB. |
| config.maxPendingJobDurationSeconds | int | `120` | Max duration (seconds) a job can remain pending |
| config.maxPendingJobs | int | `5` | Max pending jobs in the queue before new ones are held |
| config.workerStartupDurationSeconds | int | `0` | Volume quota deduction per worker spawned |
| containerSecurityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}` | securityContext of all containers, compliant with the "restricted" Pod Security Standard |
| dependencyChecker.affinity | object | `{}` | Affinity settings for pod assignment |
| dependencyChecker.extraEnv | list | `[]` | Extra environment variables for dependencyChecker |
| dependencyChecker.image.pullSecrets | list | `[]` | Image pull secrets |
| dependencyChecker.image.registry | string | `"docker.io/gams"` | Image registry |
| dependencyChecker.image.repository | string | `"engine-dependency-checker"` | Image repository |
| dependencyChecker.image.tag | string | `""` | Image tag |
| dependencyChecker.resources.limits | object | `{"memory":"250Mi"}` | Resource limits |
| dependencyChecker.resources.requests | object | `{"cpu":"50m","memory":"250Mi"}` | Resource requests |
| eventManager.affinity | object | `{}` | Affinity settings for pod assignment |
| eventManager.extraEnv | list | `[]` | Extra environment variables for eventManager |
| eventManager.image.pullSecrets | list | `[]` | Image pull secrets |
| eventManager.image.registry | string | `"docker.io/gams"` | Image registry |
| eventManager.image.repository | string | `"engine-event-manager"` | Image repository |
| eventManager.image.tag | string | `""` | Image tag |
| eventManager.networkPolicy.extraEgress | list | `[{"ports":[{"port":443,"protocol":"TCP"}],"to":[{"ipBlock":{"cidr":"0.0.0.0/0","except":["10.0.0.0/8","172.16.0.0/12","192.168.0.0/16"]}}]}]` | Extra egress rules |
| eventManager.resources.limits | object | `{"memory":"100Mi"}` | Resource limits |
| eventManager.resources.requests | object | `{"cpu":"100m","memory":"100Mi"}` | Resource requests |
| forwardProxy.affinity | object | `{}` | Affinity settings for pod assignment |
| forwardProxy.extraEnv | list | `[]` | Extra environment variables for forwardProxy |
| forwardProxy.image.pullSecrets | list | `[]` | Image pull secrets |
| forwardProxy.image.registry | string | `"docker.io/gams"` | Image registry |
| forwardProxy.image.repository | string | `"engine-forward-proxy"` | Image repository |
| forwardProxy.image.tag | string | `""` | Image tag |
| forwardProxy.networkPolicy.extraEgress | list | `[{"ports":[{"port":443,"protocol":"TCP"}],"to":[{"ipBlock":{"cidr":"0.0.0.0/0","except":["10.0.0.0/8","172.16.0.0/12","192.168.0.0/16"]}}]}]` | Extra egress rules |
| forwardProxy.networkPolicy.extraIngress | list | `[]` | Extra ingress rules |
| forwardProxy.resources.limits | object | `{"memory":"100Mi"}` | Resource limits |
| forwardProxy.resources.requests | object | `{"cpu":"50m","memory":"100Mi"}` | Resource requests |
| gams-license-server.cnpgDatabase.enabled | bool | `false` |  |
| gams-license-server.externalDatabase.database | string | `"license_server"` |  |
| gams-license-server.externalDatabase.generatePassword | bool | `true` | Do not change this value, unless you know what you are doing. The license server chart generates the database password and stores it in the Secret <release>-ls-db-credentials, which the license-server-db-setup Job reads. |
| gams-license-server.externalDatabase.host | string | `"license-server-database"` | Engine's own PostgreSQL, through a Service with this fixed name. With an external Engine database (postgresql.externalDatabase.enabled), set it to that database. |
| gams-license-server.externalDatabase.port | int | `5432` |  |
| gams-license-server.externalDatabase.user | string | `"license_server"` |  |
| gams-license-server.licenseServer.networkPolicy.extraEgress | list | `[{"ports":[{"port":5432,"protocol":"TCP"}],"to":[{"podSelector":{"matchLabels":{"app.kubernetes.io/name":"gams-engine"}}}]}]` | Lets the license server and its migration Job reach Engine's PostgreSQL. With an external Engine database, replace it with a rule for that database. |
| gams-license-server.licenseServer.replicaCount | int | `1` |  |
| gamsLicenseServer.enabled | bool | `false` | Enable to install the bundled GAMS License Server |
| global | object | `{"compatibility":{"openshift":{"adaptSecurityContext":"auto"}},"dnsNamespace":"kube-system","imagePullSecrets":[],"imageRegistry":"","nodeSelector":{},"nodeSelectorSts":{},"tolerations":[],"tolerationsSts":[],"useNetworkPolicies":true}` | --------------------------------------------------------------- |
| global.compatibility.openshift.adaptSecurityContext | string | `"auto"` | Drop runAsUser, runAsGroup and fsGroup from the security contexts on OpenShift so that the SCC assigns them (auto: if OpenShift is detected, force: e.g. for `helm template`, which cannot detect it, disabled: e.g. if the namespace uses the anyuid SCC) |
| global.dnsNamespace | string | `"kube-system"` | Namespace of the cluster DNS pods (k8s-app: kube-dns), used in NetworkPolicy DNS egress rules |
| global.imagePullSecrets | list | `[]` | List of image pull secrets |
| global.imageRegistry | string | `""` | Global Docker image registry |
| global.nodeSelector | object | `{}` | Node labels for pod assignment |
| global.nodeSelectorSts | object | `{}` | Node labels for StatefulSets (Databases) |
| global.tolerations | list | `[]` | Tolerations for pod assignment |
| global.tolerationsSts | list | `[]` | Tolerations for StatefulSets (Databases) |
| global.useNetworkPolicies | bool | `true` | Enable/Disable NetworkPolicies globally |
| hypercubeAppender.affinity | object | `{}` | Affinity settings for pod assignment |
| hypercubeAppender.extraEnv | list | `[]` | Extra environment variables for hypercubeAppender |
| hypercubeAppender.image.pullSecrets | list | `[]` | Image pull secrets |
| hypercubeAppender.image.registry | string | `"docker.io/gams"` | Image registry |
| hypercubeAppender.image.repository | string | `"engine-hypercube-appender"` | Image repository |
| hypercubeAppender.image.tag | string | `""` | Image tag |
| hypercubeAppender.resources.limits | object | `{"ephemeral-storage":"4Gi","memory":"100Mi"}` | Resource limits |
| hypercubeAppender.resources.requests | object | `{"cpu":"50m","ephemeral-storage":"512Mi","memory":"100Mi"}` | Resource requests |
| hypercubeUnpacker.affinity | object | `{}` | Affinity settings for pod assignment |
| hypercubeUnpacker.extraEnv | list | `[]` | Extra environment variables for hypercubeUnpacker |
| hypercubeUnpacker.image.pullSecrets | list | `[]` | Image pull secrets |
| hypercubeUnpacker.image.registry | string | `"docker.io/gams"` | Image registry |
| hypercubeUnpacker.image.repository | string | `"engine-hypercube-unpacker"` | Image repository |
| hypercubeUnpacker.image.tag | string | `""` | Image tag |
| hypercubeUnpacker.resources.limits | object | `{"memory":"100Mi"}` | Resource limits |
| hypercubeUnpacker.resources.requests | object | `{"cpu":"50m","memory":"100Mi"}` | Resource requests |
| image.tag | string | `""` | Default image tag for all components |
| ingress.annotations | object | `{}` | Annotations for the Ingress resource |
| ingress.enabled | bool | `false` | Enable or disable the Ingress resource |
| ingress.hosts | list | `[]` | Hostnames to route traffic for |
| ingress.ingressClassName | string | `""` | The IngressClass to use (e.g. "nginx", "alb") |
| ingress.labels | object | `{}` | Labels for the Ingress resource |
| ingress.path | string | `"/"` | The default path for all hosts |
| ingress.pathType | string | `"Prefix"` | The path matching type (e.g. Prefix) |
| ingress.tls | list | `[]` | TLS configuration |
| jobCanceler.affinity | object | `{}` | Affinity settings for pod assignment |
| jobCanceler.extraEnv | list | `[]` | Extra environment variables for jobCanceler |
| jobCanceler.image.pullSecrets | list | `[]` | Image pull secrets |
| jobCanceler.image.registry | string | `"docker.io/gams"` | Image registry |
| jobCanceler.image.repository | string | `"engine-job-canceler"` | Image repository |
| jobCanceler.image.tag | string | `""` | Image tag |
| jobCanceler.networkPolicy.extraEgress | list | `[]` | Extra egress rules |
| jobCanceler.resources.limits | object | `{"memory":"400Mi"}` | Resource limits |
| jobCanceler.resources.requests | object | `{"cpu":"50m","memory":"400Mi"}` | Resource requests |
| jobSpawner.affinity | object | `{}` | Affinity settings for pod assignment |
| jobSpawner.extraEnv | list | `[]` | Extra environment variables for jobSpawner |
| jobSpawner.image.pullSecrets | list | `[]` | Image pull secrets |
| jobSpawner.image.registry | string | `"docker.io/gams"` | Image registry |
| jobSpawner.image.repository | string | `"engine-job-spawner"` | Image repository |
| jobSpawner.image.tag | string | `""` | Image tag |
| jobSpawner.networkPolicy.extraEgress | list | `[]` | Extra egress rules |
| jobSpawner.resources.limits | object | `{"memory":"500Mi"}` | Resource limits |
| jobSpawner.resources.requests | object | `{"cpu":"100m","memory":"500Mi"}` | Resource requests |
| jobSpawner.workerImage | object | `{"pullSecrets":[],"registry":"docker.io/gams","repository":"engine-worker-main","tag":""}` | The worker pod's main container - supervisor. |
| jobSpawner.workerImage.pullSecrets | list | `[]` | Worker Image pull secrets |
| jobSpawner.workerImage.registry | string | `"docker.io/gams"` | Worker Image registry |
| jobSpawner.workerImage.repository | string | `"engine-worker-main"` | Worker Image repository |
| jobSpawner.workerImage.tag | string | `""` | Worker Image tag |
| jobSpawner.workerImageSidecar | object | `{"pullSecrets":[],"registry":"docker.io/gams","repository":"engine-worker-sidecar","tag":""}` | The worker pod's sidecar container - where a job actually runs. |
| jobSpawner.workerImageSidecar.pullSecrets | list | `[]` | Worker sidecar image pull secrets |
| jobSpawner.workerImageSidecar.registry | string | `"docker.io/gams"` | Worker sidecar image registry |
| jobSpawner.workerImageSidecar.repository | string | `"engine-worker-sidecar"` | Worker sidecar image repository |
| jobSpawner.workerImageSidecar.tag | string | `""` | Worker sidecar image tag |
| jobSpawner.workerNetworkPolicy.extraEgress | list | `[]` | Extra egress rules for workers |
| jobWatcher.affinity | object | `{}` | Affinity settings for pod assignment |
| jobWatcher.extraEnv | list | `[]` | Extra environment variables for jobWatcher |
| jobWatcher.image.pullSecrets | list | `[]` | Image pull secrets |
| jobWatcher.image.registry | string | `"docker.io/gams"` | Image registry |
| jobWatcher.image.repository | string | `"engine-job-watcher"` | Image repository |
| jobWatcher.image.tag | string | `""` | Image tag. |
| jobWatcher.networkPolicy.extraEgress | list | `[]` | Extra egress rules |
| jobWatcher.resources.limits | object | `{"memory":"250Mi"}` | Resource limits |
| jobWatcher.resources.requests | object | `{"cpu":"50m","memory":"250Mi"}` | Resource requests |
| mongoMigrate.image.registry | string | `"docker.io/gams"` | Image registry |
| mongoMigrate.image.repository | string | `"engine-mongo-migrate"` | Image repository |
| mongoMigrate.image.tag | string | `""` | Image tag |
| mongodb.affinity | object | `{}` | Affinity settings for pod assignment |
| mongodb.database | string | `"gams_worker"` | The default MongoDB database name. Only used if the chart-managed internal MongoDB database is used (if mongodb.externalDatabase.enabled: false). |
| mongodb.externalDatabase.connectionString | string | `""` | Admin connection string for the database initialization and migration jobs |
| mongodb.externalDatabase.enabled | bool | `false` | Enable to use an external MongoDB instance instead of the chart's internal database |
| mongodb.externalDatabase.networkPolicy.namespaceSelector | object | `{"matchLabels":{}}` | Namespace Selector labels. |
| mongodb.externalDatabase.networkPolicy.podSelector | object | `{"matchLabels":{}}` | Pod Selector labels. |
| mongodb.externalDatabase.networkPolicy.port | string | `"27017"` | Fallback NetworkPolicy egress port to the external MongoDB if the connection string has no port (e.g. mongodb+srv). |
| mongodb.image.pullSecrets | list | `[]` | Image pull secrets |
| mongodb.image.registry | string | `"docker.io"` | Image registry |
| mongodb.image.repository | string | `"library/mongo"` | Image repository |
| mongodb.image.tag | string | `"8.2-noble"` | Image tag |
| mongodb.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the volume |
| mongodb.persistence.size | string | `"8Gi"` | Size of the persistent volume |
| mongodb.persistence.storageClassName | string | `""` | Storage Class to use |
| mongodb.podSecurityContext | object | `{"fsGroup":999,"fsGroupChangePolicy":"OnRootMismatch","runAsGroup":999,"runAsUser":999}` | Merged into the global podSecurityContext; the image's own user, so that existing data stays accessible |
| mongodb.resources.limits | object | `{"memory":"6Gi"}` | Resource limits |
| mongodb.resources.requests | object | `{"cpu":"500m","memory":"5Gi"}` | Resource requests |
| pgBouncer.affinity | object | `{}` | Affinity settings for pod assignment |
| pgBouncer.image.pullSecrets | list | `[]` | Image pull secrets |
| pgBouncer.image.registry | string | `"docker.io/gams"` | Image registry |
| pgBouncer.image.repository | string | `"engine-pgbouncer"` | Image repository |
| pgBouncer.image.tag | string | `""` | Image tag |
| pgBouncer.networkPolicy.extraEgress | list | `[]` | Extra egress rules |
| pgBouncer.resources.limits | object | `{"memory":"300Mi"}` | Resource limits |
| pgBouncer.resources.requests | object | `{"cpu":"100m","memory":"200Mi"}` | Resource requests |
| podSecurityContext | object | `{"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}` | Pod securityContext of all pods, compliant with the "restricted" Pod Security Standard |
| postgresql.affinity | object | `{}` | Affinity settings for pod assignment |
| postgresql.database | string | `"gams_engine"` | The default database name. Only used if the chart-managed internal PostgreSQL database is used (if postgresql.externalDatabase.enabled: false). |
| postgresql.databaseUser | string | `"gams_engine"` | The default database user. Only used if the chart-managed internal PostgreSQL database is used (if postgresql.externalDatabase.enabled: false). |
| postgresql.externalDatabase.connectionString | string | `""` | Admin connection string for the database initialization and migration jobs |
| postgresql.externalDatabase.enabled | bool | `false` | Enable to use an external PostgreSQL |
| postgresql.externalDatabase.networkPolicy.namespaceSelector | object | `{"matchLabels":{}}` | Namespace Selector labels. |
| postgresql.externalDatabase.networkPolicy.podSelector | object | `{"matchLabels":{}}` | Pod Selector labels. |
| postgresql.image.pullSecrets | list | `[]` | Image pull secrets |
| postgresql.image.registry | string | `"docker.io"` | Image registry |
| postgresql.image.repository | string | `"library/postgres"` | Image repository |
| postgresql.image.tag | string | `"18-alpine"` | Image tag |
| postgresql.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the volume |
| postgresql.persistence.size | string | `"4Gi"` | Size of the persistent volume |
| postgresql.persistence.storageClassName | string | `""` | Storage Class to use |
| postgresql.podSecurityContext | object | `{"fsGroup":70,"fsGroupChangePolicy":"OnRootMismatch","runAsGroup":70,"runAsUser":70}` | Merged into the global podSecurityContext; the image's own user, so that existing data stays accessible |
| postgresql.resources.limits | object | `{"memory":"3Gi"}` | Resource limits |
| postgresql.resources.requests | object | `{"cpu":"500m","memory":"2Gi"}` | Resource requests |
| postgresqlMigrate.image.registry | string | `"docker.io/gams"` | Image registry |
| postgresqlMigrate.image.repository | string | `"engine-postgres-migrate"` | Image repository |
| postgresqlMigrate.image.tag | string | `""` | Image tag |
| rabbitmq.advancedConfig | string | `""` | advanced.config content. If empty, the chart's built-in default is used (consumer_timeout: undefined — no limit). When using RabbitMQ 4.4+, consider setting an explicit limit, e.g.:   advancedConfig: |-     %% advanced.config     [       {rabbit, [         {consumer_timeout, 604800000}       ]}     ]. |
| rabbitmq.affinity | object | `{}` | Affinity settings for pod assignment |
| rabbitmq.image.pullSecrets | list | `[]` | Image pull secrets |
| rabbitmq.image.registry | string | `"docker.io"` | Image registry |
| rabbitmq.image.repository | string | `"library/rabbitmq"` | Image repository |
| rabbitmq.image.tag | string | `"4.2-management-alpine"` | Image tag |
| rabbitmq.initImage.pullSecrets | list | `[]` | Image pull secrets |
| rabbitmq.initImage.registry | string | `"docker.io"` | Image registry |
| rabbitmq.initImage.repository | string | `"library/python"` | Image repository |
| rabbitmq.initImage.tag | string | `"3.13-alpine"` | Image tag |
| rabbitmq.monitoring.podMonitorEnabled | bool | `false` | Enable monitoring (Requires Prometheus Operator) |
| rabbitmq.networkPolicy.extraIngress | list | `[]` | Add extra ingress rules |
| rabbitmq.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the volume |
| rabbitmq.persistence.size | string | `"4Gi"` | Size of the persistent volume |
| rabbitmq.persistence.storageClassName | string | `""` | Storage Class to use |
| rabbitmq.podSecurityContext | object | `{"fsGroup":101,"fsGroupChangePolicy":"OnRootMismatch","runAsGroup":101,"runAsUser":100}` | Merged into the global podSecurityContext; the image's own user, so that existing data stays accessible |
| rabbitmq.rabbitmqConf | string | `""` | rabbitmq.conf content. If empty, the chart's built-in default is used |
| rabbitmq.resources.limits | object | `{"memory":"6Gi"}` | Resource limits |
| rabbitmq.resources.requests | object | `{"cpu":"500m","memory":"5Gi"}` | Resource requests |
| rabbitmqMigrate.image.registry | string | `"docker.io/gams"` | Image registry |
| rabbitmqMigrate.image.repository | string | `"engine-queue-migrate"` | Image repository |
| rabbitmqMigrate.image.tag | string | `""` | Image tag |
| useDefaultDenyNetworkPolicy | bool | `false` | If true, blocks all traffic in the namespace unless explicitly allowed. |

# Legal Notice

### End User License Agreement (EULA)
By installing and using GAMS Engine, you agree to the terms and conditions outlined in the **GAMS Engine EULA**.
A copy of the EULA is included in this chart: [GAMS_Engine_EULA.pdf](./GAMS_Engine_EULA.pdf).

### Third-Party Licenses
GAMS Engine bundles several third-party open-source components. For a comprehensive list of these components and their respective licenses, please refer to the [LICENSE](./LICENSE) file included in the root of this chart.

# Next Steps
Once the installation is complete, please refer to the output of `helm install` for instructions on how to access the UI and API.

---
*Copyright © 2026 GAMS Development Corp.*
