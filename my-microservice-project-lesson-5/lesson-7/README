# Lesson 7–9: Terraform + Jenkins + Argo CD

## 🚀 1. Деплой інфраструктури через Terraform

1. Ініціалізація провайдерів:
   ```bash
   terraform init -upgrade

2. Форматування і перевірка синтаксису:
terraform fmt -recursive
terraform validate

3. Застосувати конфіг:
terraform apply -auto-approve

Terraform створює:

VPC, підмережі, IAM ролі

EKS кластер з EBS CSI драйвером

Jenkins через Helm (namespace jenkins)

Argo CD (namespace argocd) + App-of-Apps

## Перевірка в Argo CD

1. Отримати адресу Argo CD:
kubectl get svc -n argocd argocd-server -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'
2. Пароль admin:
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d && echo
3. Увійти у веб-інтерфейс:
https://<ARGOCD_LB_HOSTNAME>

Username: admin

Password: (з кроку 2)

У UI Argo CD ви побачите:

застосунок app-of-apps

піддодатки (наприклад, Jenkins) зі статусами Synced, Healthy.

✅
# Результат

Jenkins запущений у EKS з доступом через LoadBalancer.

Можна створювати та запускати Jenkins jobs.

В Argo CD видно Jenkins як Helm-реліз.