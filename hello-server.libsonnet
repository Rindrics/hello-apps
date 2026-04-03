{
  apiVersion: 'argoproj.io/v1alpha1',
  kind: 'Application',
  metadata: {
    name: 'hello-server',
    namespace: 'argocd',
    finalizers: [
      'resources-finalizer.argocd.argoproj.io',
    ],
  },
  spec: {
    project: 'default',
    source: {
      repoURL: 'https://github.com/Rindrics/hello-server',
      targetRevision: 'main',
      path: 'kubernetes',
      directory: {
        jsonnet: {
          tlas: [
            {
              name: 'tag',
              value: '$ARGOCD_APP_REVISION',
            },
          ],
        },
      },
    },
    destination: {
      server: 'https://kubernetes.default.svc',
      namespace: 'hello-server',
    },
    syncPolicy: {
      automated: {
        prune: true,
        selfHeal: true,
      },
    },
  },
}
