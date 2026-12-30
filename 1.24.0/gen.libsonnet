{
  // [Deployment Strategy](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy).
  deploymentStrategy: {
    // Allowed values: `"Recreate"`, `"RollingUpdate"`
    //
    // Default: `"Recreate"`
    withType(type): { deploymentStrategy+: { type: type } },
  },
  global: {
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Global image pull secrets.
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global image pull secrets.
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
  },
  image: {
    // Image pull policy for the `external-dns` container.
    //
    // Allowed values: `"IfNotPresent"`, `"Always"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Image repository for the `external-dns` container.
    withRepository(repository): { image+: { repository: repository } },
    // Image tag for the `external-dns` container, this will default to `.Chart.AppVersion` if not set.
    withTag(tag): { image+: { tag: tag } },
  },
  // [Liveness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `external-dns` container.
  livenessProbe: {
    httpGet: {
      withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
      withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
    },
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapDomainFilters(f): { domainFilters: std.map(f, super.domainFilters) },
  // Transforms each element using the function f.
  mapEnv(f): { env: std.map(f, super.env) },
  // Transforms each element using the function f.
  mapEventsEmit(f): { eventsEmit: std.map(f, super.eventsEmit) },
  // Transforms each element using the function f.
  mapExcludeDomains(f): { excludeDomains: std.map(f, super.excludeDomains) },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapFqdnTemplates(f): { fqdnTemplates: std.map(f, super.fqdnTemplates) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapManagedRecordTypes(f): { managedRecordTypes: std.map(f, super.managedRecordTypes) },
  // Transforms each element using the function f.
  mapSources(f): { sources: std.map(f, super.sources) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  // [Pod security context](https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.22/#podsecuritycontext-v1-core), this supports full customisation.
  podSecurityContext: {
    seccompProfile: {
      withType(type): { podSecurityContext+: { seccompProfile+: { type: type } } },
    },
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
    withRunAsNonRoot(runAsNonRoot): { podSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    withSeccompProfile(seccompProfile): { podSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { podSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  provider: {
    webhook: {
      image: {
        // Image pull policy for the `webhook` container.
        withPullPolicy(pullPolicy): { provider+: { webhook+: { image+: { pullPolicy: pullPolicy } } } },
        // Image repository for the `webhook` container.
        withRepository(repository): { provider+: { webhook+: { image+: { repository: repository } } } },
        // Image tag for the `webhook` container.
        withTag(tag): { provider+: { webhook+: { image+: { tag: tag } } } },
      },
      limits: {
        withCpu(cpu): { provider+: { webhook+: { limits+: { cpu: cpu } } } },
        withMemory(memory): { provider+: { webhook+: { limits+: { memory: memory } } } },
      },
      // [Liveness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `external-dns` container.
      livenessProbe: {
        httpGet: {
          withPath(path): { provider+: { webhook+: { livenessProbe+: { httpGet+: { path: path } } } } },
          // Default: `"string"`
          withPort(port): { provider+: { webhook+: { livenessProbe+: { httpGet+: { port: port } } } } },
        },
        withFailureThreshold(failureThreshold): { provider+: { webhook+: { livenessProbe+: { failureThreshold: failureThreshold } } } },
        withHttpGet(httpGet): { provider+: { webhook+: { livenessProbe+: { httpGet: httpGet } } } },
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { provider+: { webhook+: { livenessProbe+: { httpGet+: httpGet } } } },
        withInitialDelaySeconds(initialDelaySeconds): { provider+: { webhook+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        withPeriodSeconds(periodSeconds): { provider+: { webhook+: { livenessProbe+: { periodSeconds: periodSeconds } } } },
        withSuccessThreshold(successThreshold): { provider+: { webhook+: { livenessProbe+: { successThreshold: successThreshold } } } },
        withTimeoutSeconds(timeoutSeconds): { provider+: { webhook+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      // Transforms each element using the function f.
      mapArgs(f): { provider+: { webhook+: { args: std.map(f, super.args) } } },
      // Transforms each element using the function f.
      mapEnv(f): { provider+: { webhook+: { env: std.map(f, super.env) } } },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { provider+: { webhook+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // [Readiness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `webhook` container.
      readinessProbe: {
        httpGet: {
          withPath(path): { provider+: { webhook+: { readinessProbe+: { httpGet+: { path: path } } } } },
          // Default: `"string"`
          withPort(port): { provider+: { webhook+: { readinessProbe+: { httpGet+: { port: port } } } } },
        },
        withFailureThreshold(failureThreshold): { provider+: { webhook+: { readinessProbe+: { failureThreshold: failureThreshold } } } },
        withHttpGet(httpGet): { provider+: { webhook+: { readinessProbe+: { httpGet: httpGet } } } },
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { provider+: { webhook+: { readinessProbe+: { httpGet+: httpGet } } } },
        withInitialDelaySeconds(initialDelaySeconds): { provider+: { webhook+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        withPeriodSeconds(periodSeconds): { provider+: { webhook+: { readinessProbe+: { periodSeconds: periodSeconds } } } },
        withSuccessThreshold(successThreshold): { provider+: { webhook+: { readinessProbe+: { successThreshold: successThreshold } } } },
        withTimeoutSeconds(timeoutSeconds): { provider+: { webhook+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      requests: {
        withCpu(cpu): { provider+: { webhook+: { requests+: { cpu: cpu } } } },
        withMemory(memory): { provider+: { webhook+: { requests+: { memory: memory } } } },
      },
      // [Security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/#set-the-security-context-for-a-container) for the `webhook` container.
      securityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { provider+: { webhook+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { provider+: { webhook+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { provider+: { webhook+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { provider+: { webhook+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { provider+: { webhook+: { securityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { provider+: { webhook+: { securityContext+: { capabilities+: capabilities } } } },
        withPrivileged(privileged): { provider+: { webhook+: { securityContext+: { privileged: privileged } } } },
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { provider+: { webhook+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
      },
      service: {
        // Webhook exposed HTTP port for the service.
        withPort(port): { provider+: { webhook+: { service+: { port: port } } } },
      },
      // Optional [Service Monitor](https://prometheus-operator.dev/docs/operator/design/#servicemonitor) configuration for the `webhook` container.
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { provider+: { webhook+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { provider+: { webhook+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        withBearerTokenFile(bearerTokenFile): { provider+: { webhook+: { serviceMonitor+: { bearerTokenFile: bearerTokenFile } } } },
        withInterval(interval): { provider+: { webhook+: { serviceMonitor+: { interval: interval } } } },
        withMetricRelabelings(metricRelabelings): { provider+: { webhook+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { provider+: { webhook+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        withRelabelings(relabelings): { provider+: { webhook+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { provider+: { webhook+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        withScheme(scheme): { provider+: { webhook+: { serviceMonitor+: { scheme: scheme } } } },
        withScrapeTimeout(scrapeTimeout): { provider+: { webhook+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
        withTlsConfig(tlsConfig): { provider+: { webhook+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { provider+: { webhook+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // Extra arguments to provide for the `webhook` container.
      withArgs(args): { provider+: { webhook+: { args: if std.isArray(v=args) then args else [args] } } },
      // Extra arguments to provide for the `webhook` container.
      //
      // **Note:** This function appends passed data to existing values
      withArgsMixin(args): { provider+: { webhook+: { args+: if std.isArray(v=args) then args else [args] } } },
      // [Environment variables](https://kubernetes.io/docs/tasks/inject-data-application/define-environment-variable-container/) for the `webhook` container.
      withEnv(env): { provider+: { webhook+: { env: if std.isArray(v=env) then env else [env] } } },
      // [Environment variables](https://kubernetes.io/docs/tasks/inject-data-application/define-environment-variable-container/) for the `webhook` container.
      //
      // **Note:** This function appends passed data to existing values
      withEnvMixin(env): { provider+: { webhook+: { env+: if std.isArray(v=env) then env else [env] } } },
      // Extra [volume mounts](https://kubernetes.io/docs/concepts/storage/volumes/) for the `webhook` container.
      withExtraVolumeMounts(extraVolumeMounts): { provider+: { webhook+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra [volume mounts](https://kubernetes.io/docs/concepts/storage/volumes/) for the `webhook` container.
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { provider+: { webhook+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      withImage(image): { provider+: { webhook+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { provider+: { webhook+: { image+: image } } },
      withLimits(limits): { provider+: { webhook+: { limits: limits } } },
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { provider+: { webhook+: { limits+: limits } } },
      // [Liveness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `external-dns` container.
      withLivenessProbe(livenessProbe): { provider+: { webhook+: { livenessProbe: livenessProbe } } },
      // [Liveness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `external-dns` container.
      //
      // **Note:** This function merges passed data with existing values
      withLivenessProbeMixin(livenessProbe): { provider+: { webhook+: { livenessProbe+: livenessProbe } } },
      // [Readiness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `webhook` container.
      withReadinessProbe(readinessProbe): { provider+: { webhook+: { readinessProbe: readinessProbe } } },
      // [Readiness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `webhook` container.
      //
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { provider+: { webhook+: { readinessProbe+: readinessProbe } } },
      withRequests(requests): { provider+: { webhook+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { provider+: { webhook+: { requests+: requests } } },
      // [Resources](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/) for the `webhook` container.
      withResources(resources): { provider+: { webhook+: { resources: resources } } },
      // [Resources](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/) for the `webhook` container.
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { provider+: { webhook+: { resources+: resources } } },
      // [Security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/#set-the-security-context-for-a-container) for the `webhook` container.
      withSecurityContext(securityContext): { provider+: { webhook+: { securityContext: securityContext } } },
      // [Security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/#set-the-security-context-for-a-container) for the `webhook` container.
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { provider+: { webhook+: { securityContext+: securityContext } } },
      withService(service): { provider+: { webhook+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { provider+: { webhook+: { service+: service } } },
      // Optional [Service Monitor](https://prometheus-operator.dev/docs/operator/design/#servicemonitor) configuration for the `webhook` container.
      withServiceMonitor(serviceMonitor): { provider+: { webhook+: { serviceMonitor: serviceMonitor } } },
      // Optional [Service Monitor](https://prometheus-operator.dev/docs/operator/design/#servicemonitor) configuration for the `webhook` container.
      //
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { provider+: { webhook+: { serviceMonitor+: serviceMonitor } } },
    },
    // _ExternalDNS_ provider name; for the available providers and how to configure them see [README](https://github.com/kubernetes-sigs/external-dns/blob/master/charts/external-dns/README.md#providers).
    withName(name): { provider+: { name: name } },
    withWebhook(webhook): { provider+: { webhook: webhook } },
    // **Note:** This function merges passed data with existing values
    withWebhookMixin(webhook): { provider+: { webhook+: webhook } },
  },
  rbac: {
    // Transforms each element using the function f.
    mapAdditionalPermissions(f): { rbac+: { additionalPermissions: std.map(f, super.additionalPermissions) } },
    // Additional rules to add to the `ClusterRole`.
    withAdditionalPermissions(additionalPermissions): { rbac+: { additionalPermissions: if std.isArray(v=additionalPermissions) then additionalPermissions else [additionalPermissions] } },
    // Additional rules to add to the `ClusterRole`.
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalPermissionsMixin(additionalPermissions): { rbac+: { additionalPermissions+: if std.isArray(v=additionalPermissions) then additionalPermissions else [additionalPermissions] } },
    // If `true`, create a `ClusterRole` & `ClusterRoleBinding` with access to the Kubernetes API.
    withCreate(create): { rbac+: { create: create } },
  },
  // [Readiness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `external-dns` container.
  readinessProbe: {
    httpGet: {
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
    },
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // [Resources](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/) for the `external-dns` container.
  resources: {
    limits: {
      withCpu(cpu): { resources+: { limits+: { cpu: cpu } } },
      withMemory(memory): { resources+: { limits+: { memory: memory } } },
    },
    requests: {
      withCpu(cpu): { resources+: { requests+: { cpu: cpu } } },
      withMemory(memory): { resources+: { requests+: { memory: memory } } },
    },
    withLimits(limits): { resources+: { limits: limits } },
    // **Note:** This function merges passed data with existing values
    withLimitsMixin(limits): { resources+: { limits+: limits } },
    withRequests(requests): { resources+: { requests: requests } },
    // **Note:** This function merges passed data with existing values
    withRequestsMixin(requests): { resources+: { requests+: requests } },
  },
  secretConfiguration: {
    // `Secret` data.
    withData(data): { secretConfiguration+: { data: data } },
    // `Secret` data.
    //
    // **Note:** This function merges passed data with existing values
    withDataMixin(data): { secretConfiguration+: { data+: data } },
    // If `true`, create a `Secret` to store sensitive provider configuration (**DEPRECATED**).
    withEnabled(enabled): { secretConfiguration+: { enabled: enabled } },
    // Mount path for the `Secret`, this can be templated.
    withMountPath(mountPath): { secretConfiguration+: { mountPath: mountPath } },
    // Sub-path for mounting the `Secret`, this can be templated.
    withSubPath(subPath): { secretConfiguration+: { subPath: subPath } },
  },
  // [Security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/#set-the-security-context-for-a-container) for the `external-dns` container.
  securityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
    withPrivileged(privileged): { securityContext+: { privileged: privileged } },
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    withRunAsGroup(runAsGroup): { securityContext+: { runAsGroup: runAsGroup } },
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
  },
  service: {
    // Transforms each element using the function f.
    mapIpFamilies(f): { service+: { ipFamilies: std.map(f, super.ipFamilies) } },
    // Service annotations.
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Service annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // If `true`, create a `Service` Kubernetes.
    withEnabled(enabled): { service+: { enabled: enabled } },
    // Service IP families (e.g. IPv4 and/or IPv6).
    withIpFamilies(ipFamilies): { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // Service IP families (e.g. IPv4 and/or IPv6).
    //
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // Service IP family policy.
    //
    // Allowed values: `"SingleStack"`, `"PreferDualStack"`, `"RequireDualStack"`, `null`
    withIpFamilyPolicy(ipFamilyPolicy): { service+: { ipFamilyPolicy: ipFamilyPolicy } },
    // Service HTTP port.
    //
    // Default: `7979`
    withPort(port): { service+: { port: port } },
  },
  serviceAccount: {
    // Annotations to add to the service account. Templates are allowed in both the key and the value. Example: `example.com/annotation/{{ .Values.nameOverride }}: {{ .Values.nameOverride }}`
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations to add to the service account. Templates are allowed in both the key and the value. Example: `example.com/annotation/{{ .Values.nameOverride }}: {{ .Values.nameOverride }}`
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Set this to `false` to [opt out of API credential automounting](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/#opt-out-of-api-credential-automounting) for the `ServiceAccount`.
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // If `true`, create a new `ServiceAccount`.
    withCreate(create): { serviceAccount+: { create: create } },
    // Labels to add to the service account.
    withLabels(labels): { serviceAccount+: { labels: labels } },
    // Labels to add to the service account.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceAccount+: { labels+: labels } },
    // If this is set and `serviceAccount.create` is `true` this will be used for the created `ServiceAccount` name, if set and `serviceAccount.create` is `false` then this will define an existing `ServiceAccount` to use.
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceMonitor: {
    // Transforms each element using the function f.
    mapMetricRelabelings(f): { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } },
    // Transforms each element using the function f.
    mapRelabelings(f): { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } },
    // Transforms each element using the function f.
    mapTargetLabels(f): { serviceMonitor+: { targetLabels: std.map(f, super.targetLabels) } },
    // Additional labels for the `ServiceMonitor`.
    withAdditionalLabels(additionalLabels): { serviceMonitor+: { additionalLabels: additionalLabels } },
    // Additional labels for the `ServiceMonitor`.
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { serviceMonitor+: { additionalLabels+: additionalLabels } },
    // Annotations to add to the `ServiceMonitor`.
    withAnnotations(annotations): { serviceMonitor+: { annotations: annotations } },
    // Annotations to add to the `ServiceMonitor`.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceMonitor+: { annotations+: annotations } },
    // Provide a bearer token file for the `ServiceMonitor`.
    withBearerTokenFile(bearerTokenFile): { serviceMonitor+: { bearerTokenFile: bearerTokenFile } },
    // If `true`, create a `ServiceMonitor` resource to support the _Prometheus Operator_.
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // If set override the _Prometheus_ default interval.
    withInterval(interval): { serviceMonitor+: { interval: interval } },
    // [Metric relabel configs](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#metric_relabel_configs) to apply to samples before ingestion.
    withMetricRelabelings(metricRelabelings): { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // [Metric relabel configs](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#metric_relabel_configs) to apply to samples before ingestion.
    //
    // **Note:** This function appends passed data to existing values
    withMetricRelabelingsMixin(metricRelabelings): { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } },
    // If set create the `ServiceMonitor` in an alternate namespace.
    withNamespace(namespace): { serviceMonitor+: { namespace: namespace } },
    // [Relabel configs](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#relabel_config) to apply to samples before ingestion.
    withRelabelings(relabelings): { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // [Relabel configs](https://prometheus.io/docs/prometheus/latest/configuration/configuration/#relabel_config) to apply to samples before ingestion.
    //
    // **Note:** This function appends passed data to existing values
    withRelabelingsMixin(relabelings): { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } },
    // If set overrides the _Prometheus_ default scheme.
    withScheme(scheme): { serviceMonitor+: { scheme: scheme } },
    // If set override the _Prometheus_ default scrape timeout.
    withScrapeTimeout(scrapeTimeout): { serviceMonitor+: { scrapeTimeout: scrapeTimeout } },
    // Provide target labels for the `ServiceMonitor`.
    withTargetLabels(targetLabels): { serviceMonitor+: { targetLabels: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } },
    // Provide target labels for the `ServiceMonitor`.
    //
    // **Note:** This function appends passed data to existing values
    withTargetLabelsMixin(targetLabels): { serviceMonitor+: { targetLabels+: if std.isArray(v=targetLabels) then targetLabels else [targetLabels] } },
    // Configure the `ServiceMonitor` [TLS config](https://github.com/coreos/prometheus-operator/blob/master/Documentation/api.md#tlsconfig).
    withTlsConfig(tlsConfig): { serviceMonitor+: { tlsConfig: tlsConfig } },
    // Configure the `ServiceMonitor` [TLS config](https://github.com/coreos/prometheus-operator/blob/master/Documentation/api.md#tlsconfig).
    //
    // **Note:** This function merges passed data with existing values
    withTlsConfigMixin(tlsConfig): { serviceMonitor+: { tlsConfig+: tlsConfig } },
  },
  // Affinity settings for `Pod` [scheduling](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/). If an explicit label selector is not provided for pod affinity or pod anti-affinity one will be created from the pod selector labels.
  withAffinity(affinity): { affinity: affinity },
  // Affinity settings for `Pod` [scheduling](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/). If an explicit label selector is not provided for pod affinity or pod anti-affinity one will be created from the pod selector labels.
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Filter resources queried for endpoints by annotation selector.
  withAnnotationFilter(annotationFilter): { annotationFilter: annotationFilter },
  // Annotation prefix for external-dns annotations (useful for split horizon DNS with multiple instances).
  withAnnotationPrefix(annotationPrefix): { annotationPrefix: annotationPrefix },
  // Set this to `false` to [opt out of API credential automounting](https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/#opt-out-of-api-credential-automounting) for the `Pod`.
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  // Labels to add to all chart resources.
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to add to all chart resources.
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Annotations to add to the `Deployment`.
  withDeploymentAnnotations(deploymentAnnotations): { deploymentAnnotations: deploymentAnnotations },
  // Annotations to add to the `Deployment`.
  //
  // **Note:** This function merges passed data with existing values
  withDeploymentAnnotationsMixin(deploymentAnnotations): { deploymentAnnotations+: deploymentAnnotations },
  // [Deployment Strategy](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy).
  withDeploymentStrategy(deploymentStrategy): { deploymentStrategy: deploymentStrategy },
  // [Deployment Strategy](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy).
  //
  // **Note:** This function merges passed data with existing values
  withDeploymentStrategyMixin(deploymentStrategy): { deploymentStrategy+: deploymentStrategy },
  // [DNS config](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config) for the pod, if not set the default will be used.
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // [DNS config](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config) for the pod, if not set the default will be used.
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // [DNS policy](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-s-dns-policy) for the pod, if not set the default will be used.
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // Limit possible target zones by domain suffixes.
  withDomainFilters(domainFilters): { domainFilters: if std.isArray(v=domainFilters) then domainFilters else [domainFilters] },
  // Limit possible target zones by domain suffixes.
  //
  // **Note:** This function appends passed data to existing values
  withDomainFiltersMixin(domainFilters): { domainFilters+: if std.isArray(v=domainFilters) then domainFilters else [domainFilters] },
  // if `true`, the Gateway API ListenerSet flag will be enabled.
  withEnableGatewayListenerSets(enableGatewayListenerSets): { enableGatewayListenerSets: enableGatewayListenerSets },
  // No effect - reserved for use in sub-charting
  withEnabled(enabled): { enabled: enabled },
  // [Environment variables](https://kubernetes.io/docs/tasks/inject-data-application/define-environment-variable-container/) for the `external-dns` container.
  withEnv(env): { env: if std.isArray(v=env) then env else [env] },
  // [Environment variables](https://kubernetes.io/docs/tasks/inject-data-application/define-environment-variable-container/) for the `external-dns` container.
  //
  // **Note:** This function appends passed data to existing values
  withEnvMixin(env): { env+: if std.isArray(v=env) then env else [env] },
  // _Kubernetes_ events to emit; valid values are `RecordReady`, `RecordDeleted` & `RecordError`. Setting this also grants the RBAC permission to create `events.k8s.io` events.
  withEventsEmit(eventsEmit): { eventsEmit: if std.isArray(v=eventsEmit) then eventsEmit else [eventsEmit] },
  // _Kubernetes_ events to emit; valid values are `RecordReady`, `RecordDeleted` & `RecordError`. Setting this also grants the RBAC permission to create `events.k8s.io` events.
  //
  // **Note:** This function appends passed data to existing values
  withEventsEmitMixin(eventsEmit): { eventsEmit+: if std.isArray(v=eventsEmit) then eventsEmit else [eventsEmit] },
  // Intentionally exclude domains from being managed.
  withExcludeDomains(excludeDomains): { excludeDomains: if std.isArray(v=excludeDomains) then excludeDomains else [excludeDomains] },
  // Intentionally exclude domains from being managed.
  //
  // **Note:** This function appends passed data to existing values
  withExcludeDomainsMixin(excludeDomains): { excludeDomains+: if std.isArray(v=excludeDomains) then excludeDomains else [excludeDomains] },
  // Extra arguments to provide to _ExternalDNS_. An array or map can be used, with maps allowing for value overrides; maps also support slice values to use the same arg multiple times.
  withExtraArgs(extraArgs): { extraArgs: extraArgs },
  // Extra arguments to provide to _ExternalDNS_. An array or map can be used, with maps allowing for value overrides; maps also support slice values to use the same arg multiple times.
  //
  // **Note:** This function merges passed data with existing values
  withExtraArgsMixin(extraArgs): { extraArgs+: extraArgs },
  // Extra containers to add to the `Deployment`.
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Extra containers to add to the `Deployment`.
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Extra [volume mounts](https://kubernetes.io/docs/concepts/storage/volumes/) for the `external-dns` container.
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Extra [volume mounts](https://kubernetes.io/docs/concepts/storage/volumes/) for the `external-dns` container.
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Extra [volumes](https://kubernetes.io/docs/concepts/storage/volumes/) for the `Pod`.
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Extra [volumes](https://kubernetes.io/docs/concepts/storage/volumes/) for the `Pod`.
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // [FQDN templates](https://kubernetes-sigs.github.io/external-dns/latest/docs/advanced/fqdn-templating) to use for generating DNS records.
  withFqdnTemplates(fqdnTemplates): { fqdnTemplates: if std.isArray(v=fqdnTemplates) then fqdnTemplates else [fqdnTemplates] },
  // [FQDN templates](https://kubernetes-sigs.github.io/external-dns/latest/docs/advanced/fqdn-templating) to use for generating DNS records.
  //
  // **Note:** This function appends passed data to existing values
  withFqdnTemplatesMixin(fqdnTemplates): { fqdnTemplates+: if std.isArray(v=fqdnTemplates) then fqdnTemplates else [fqdnTemplates] },
  // Override the full name of the chart.
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // _Gateway API_ gateway namespace to watch. When `namespaced=true`, setting this value avoids creating any cluster-scoped RBAC (no ClusterRole/ClusterRoleBinding) for Gateway sources.
  withGatewayNamespace(gatewayNamespace): { gatewayNamespace: gatewayNamespace },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // [Host aliases](https://kubernetes.io/docs/tasks/network/customize-hosts-file-for-pods/) to add to the `Pod` definition, injected into the pod's `/etc/hosts`.
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // [Host aliases](https://kubernetes.io/docs/tasks/network/customize-hosts-file-for-pods/) to add to the `Pod` definition, injected into the pod's `/etc/hosts`.
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Whether the `Pod` shares the host's [user namespace](https://kubernetes.io/docs/concepts/workloads/pods/user-namespaces/). Set to `false` to run the `Pod` in its own user namespace, if not set the Kubernetes default will be used.
  withHostUsers(hostUsers): { hostUsers: hostUsers },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Image pull secrets.
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Image pull secrets.
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // [Init containers](https://kubernetes.io/docs/concepts/workloads/pods/init-containers/) to add to the `Pod` definition.
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // [Init containers](https://kubernetes.io/docs/concepts/workloads/pods/init-containers/) to add to the `Pod` definition.
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Interval for DNS updates.
  withInterval(interval): { interval: interval },
  // Filter resources queried for endpoints by label selector.
  withLabelFilter(labelFilter): { labelFilter: labelFilter },
  // [Liveness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `external-dns` container.
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // [Liveness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `external-dns` container.
  //
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Log format.
  //
  // Allowed values: `"text"`, `"json"`
  //
  // Default: `"text"`
  withLogFormat(logFormat): { logFormat: logFormat },
  // Log level.
  //
  // Allowed values: `"panic"`, `"debug"`, `"info"`, `"warning"`, `"error"`, `"fatal"`
  //
  // Default: `"info"`
  withLogLevel(logLevel): { logLevel: logLevel },
  // Record types to manage (default: A, AAAA, CNAME)
  withManagedRecordTypes(managedRecordTypes): { managedRecordTypes: if std.isArray(v=managedRecordTypes) then managedRecordTypes else [managedRecordTypes] },
  // Record types to manage (default: A, AAAA, CNAME)
  //
  // **Note:** This function appends passed data to existing values
  withManagedRecordTypesMixin(managedRecordTypes): { managedRecordTypes+: if std.isArray(v=managedRecordTypes) then managedRecordTypes else [managedRecordTypes] },
  // Override the name of the chart.
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Override the namespace that chart resources are rendered into. Defaults to the release namespace. Useful when installing the chart as a subchart that should live in its own namespace, separate from the umbrella release namespace.
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  // if `true`, _ExternalDNS_ will run in a namespaced scope (`Role`` and `Rolebinding`` will be namespaced too).
  withNamespaced(namespaced): { namespaced: namespaced },
  // Node labels to match for `Pod` [scheduling](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels to match for `Pod` [scheduling](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // Annotations to add to the `Pod`.
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations to add to the `Pod`.
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Labels to add to the `Pod`.
  withPodLabels(podLabels): { podLabels: podLabels },
  // Labels to add to the `Pod`.
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  // [Pod security context](https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.22/#podsecuritycontext-v1-core), this supports full customisation.
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // [Pod security context](https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.22/#podsecuritycontext-v1-core), this supports full customisation.
  //
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // How DNS records are synchronized between sources and providers; must be set explicitly to one of `create-only`, `sync`, or `upsert-only`.
  //
  // Allowed values: `"create-only"`, `"sync"`, `"upsert-only"`
  withPolicy(policy): { policy: policy },
  // Priority class name for the `Pod`.
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withProvider(provider): { provider: provider },
  // **Note:** This function merges passed data with existing values
  withProviderMixin(provider): { provider+: provider },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  // [Readiness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `external-dns` container.
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // [Readiness probe](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/) configuration for the `external-dns` container.
  //
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Specify the registry for storing ownership and labels. Valid values are `txt`, `aws-sd`, `crd`, `dynamodb` & `noop`.
  //
  // Allowed values: `"txt"`, `"aws-sd"`, `"crd"`, `"dynamodb"`, `"noop"`
  //
  // Default: `"txt"`
  withRegistry(registry): { registry: registry },
  // Number of replicas of the `external-dns` `Deployment`. external-dns does not support leader election, so this must be `0` or `1` to avoid duplicate or conflicting DNS record updates. Set to `0` to scale the `Deployment` down.
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // [Resources](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/) for the `external-dns` container.
  withResources(resources): { resources: resources },
  // [Resources](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/) for the `external-dns` container.
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Specify the number of old `ReplicaSets` to retain to allow rollback of the `Deployment``.
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  withSecretConfiguration(secretConfiguration): { secretConfiguration: secretConfiguration },
  // **Note:** This function merges passed data with existing values
  withSecretConfigurationMixin(secretConfiguration): { secretConfiguration+: secretConfiguration },
  // [Security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/#set-the-security-context-for-a-container) for the `external-dns` container.
  withSecurityContext(securityContext): { securityContext: securityContext },
  // [Security context](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/#set-the-security-context-for-a-container) for the `external-dns` container.
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  // If `true`, the `Pod` will have [process namespace sharing](https://kubernetes.io/docs/tasks/configure-pod-container/share-process-namespace/) enabled.
  withShareProcessNamespace(shareProcessNamespace): { shareProcessNamespace: shareProcessNamespace },
  // Source namespace to watch for Kubernetes resources other than Gateway API gateways. Used only when `namespaced=true`. Defaults to Release.Namespace
  withSourceNamespace(sourceNamespace): { sourceNamespace: sourceNamespace },
  // _Kubernetes_ resources to monitor for DNS entries.
  withSources(sources): { sources: if std.isArray(v=sources) then sources else [sources] },
  // _Kubernetes_ resources to monitor for DNS entries.
  //
  // **Note:** This function appends passed data to existing values
  withSourcesMixin(sources): { sources+: if std.isArray(v=sources) then sources else [sources] },
  // Termination grace period for the `Pod` in seconds.
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  // Node taints which will be tolerated for `Pod` [scheduling](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Node taints which will be tolerated for `Pod` [scheduling](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology spread constraints for `Pod` [scheduling](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/). If an explicit label selector is not provided one will be created from the pod selector labels.
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Topology spread constraints for `Pod` [scheduling](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/). If an explicit label selector is not provided one will be created from the pod selector labels.
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // If `true`, triggers run loop on create/update/delete events in addition of regular interval.
  withTriggerLoopOnEvent(triggerLoopOnEvent): { triggerLoopOnEvent: triggerLoopOnEvent },
  // Specify an identifier for this instance of _ExternalDNS_ when using a registry other than `noop`.
  withTxtOwnerId(txtOwnerId): { txtOwnerId: txtOwnerId },
  // Specify a prefix for the domain names of TXT records created for the `txt` registry. Mutually exclusive with `txtSuffix`.
  withTxtPrefix(txtPrefix): { txtPrefix: txtPrefix },
  // Specify a suffix for the domain names of TXT records created for the `txt` registry. Mutually exclusive with `txtPrefix`.
  withTxtSuffix(txtSuffix): { txtSuffix: txtSuffix },
}
