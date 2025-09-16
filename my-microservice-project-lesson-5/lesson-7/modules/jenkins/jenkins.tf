resource "helm_release" "jenkins" {
  name             = "jenkins"
  repository       = "https://charts.jenkins.io"
  chart            = "jenkins"
  version          = "5.2.0"
  namespace        = "jenkins"
  create_namespace = true

  wait              = false
  timeout           = 900
  atomic            = false
  cleanup_on_fail   = true
  dependency_update = true

  values = [
    <<-EOT
      controller:
        image:
          registry: docker.io
          repository: jenkins/jenkins
          tag: lts-jdk17

        serviceType: LoadBalancer
        testEnabled: false

        # 🔴 Вимикаємо JCasC повністю
        JCasC:
          enabled: false
          defaultConfig: false

        # 🔴 Вимикаємо сайдкари для reload
        sidecars:
          configAutoReload:
            enabled: false

        # 🔴 Вимикаємо PVC, щоб уникнути помилок з ebs-csi
        persistence:
          enabled: false

        resources:
          requests:
            cpu: "300m"
            memory: "512Mi"
          limits:
            cpu: "1000m"
            memory: "1Gi"
    EOT
  ]
}
