---
name: cloud-profile-isolation
description: >-
  Use for AWS, Google Cloud, Kubernetes, Helm, Terraform, or related cloud commands when multiple
  accounts, projects, clusters, or profiles exist. Resolve the shared-config mapping, then bind
  every command to an explicit profile or context.
---

# Cloud profile isolation

Use the existing shared configuration files. A session is isolated by selecting a named entry on
every command; `default`, `current`, or a previously activated entry is never an operation target.

## Resolve the mapping

Discover entries read-only, then confirm the account, project, cluster, and namespace mapping. Names
that look alike are not evidence that entries are related.

```sh
aws configure list-profiles
gcloud config configurations list
kubectl --kubeconfig "$HOME/.kube/config" config get-contexts -o name
```

Record the selected non-secret inputs:

```text
AWS profile: <profile>             account/role: <verified identity>
gcloud configuration: <name>      project/account: <verified target>
kubeconfig: ~/.kube/config         context: <verified context>
namespace: <explicit namespace>
```

For GKE or EKS, confirm the selected gcloud configuration or AWS profile is the one consumed by the
Kubernetes authentication plugin. Ask for the exact mapping when it is missing or ambiguous.

## Bind every command

Repeat the selection on every command, including checks, previews, state-changing operations, and
child commands:

```sh
aws --profile <aws-profile> <subcommand> ...
gcloud --configuration <gcloud-configuration> <subcommand> ...
kubectl --kubeconfig "$HOME/.kube/config" --context <context> --namespace <namespace> <subcommand> ...
helm --kubeconfig "$HOME/.kube/config" --kube-context <context> --namespace <namespace> <subcommand> ...
```

For tools without a profile flag, pass the provider's profile/account/region settings explicitly in
the environment or run configuration, including to authentication plugins. Terraform provider and
backend profile/workspace settings are part of this mapping; do not inherit ambient cloud state.

Never mutate shared active/current state to bind a session. During routine work, do not run these
commands or their equivalents:

```text
gcloud config configurations activate
gcloud config set
kubectl config use-context
kubectl config set-context
aws configure set
```

Profile, credential, and context edits are separate setup changes requiring explicit user
authorization.

## Missing or expired entries

If an entry is missing, do not fall back to `default` or `current`; provide the setup command below.
These commands write shared credentials or configuration and must be treated as separately
authorized setup actions:

```sh
# AWS profile
aws configure --profile <aws-profile>
aws configure sso --profile <aws-profile>       # IAM Identity Center

# gcloud configuration and CLI authorization
gcloud config configurations create <gcloud-configuration> --no-activate
gcloud auth login --configuration <gcloud-configuration>
gcloud config set project <project-id> --configuration <gcloud-configuration>
```

When gcloud authorization expires, renew the named configuration, not the active one:

```sh
gcloud auth list --configuration <gcloud-configuration>
gcloud auth login --configuration <gcloud-configuration>
```

Use `--no-launch-browser` for a browserless session and follow the printed device/URL flow. Do not
substitute `gcloud auth application-default login`; ADC is a separate credential store and must be
requested explicitly.

GKE/EKS kubeconfig contexts normally persist; their auth plugins obtain fresh credentials at
`kubectl` runtime. Bootstrap or rebuild a context only when it is missing, the endpoint/CA changed,
or the user explicitly requests kubeconfig repair:

```sh
gcloud container clusters get-credentials <cluster> \
  --location <location> --project <project-id> \
  --configuration <gcloud-configuration> --account <gcloud-account>

aws eks update-kubeconfig --name <cluster> --region <region> \
  --profile <aws-profile> --alias <context> \
  --kubeconfig "$HOME/.kube/config"
```

These provider commands write the shared kubeconfig and may set `current-context`; they are not
reauthorization commands. After any setup or reauthorization, rediscover and verify the mapping.

## Pin a gcloud account per GKE context

`get-credentials` selects an account for setup. Later, kubectl and Helm run the authentication
plugin for the user referenced by `contexts[].context.user`. Recheck that binding after every
regeneration because the generated entry can overwrite manual edits.

For authorized setup with multiple gcloud accounts, give each account its own kubeconfig user. For
two accounts on one cluster, use two contexts pointing to the same cluster and different users.
Follow the target context to its user before editing. For `gke-gcloud-auth-plugin` in gcloud mode,
manually add or update one `--account` in `users[].user.exec.args` using the verified login email.
Preserve the other arguments and generated fields. `kubectl config set-credentials --exec-arg`
replaces the entire argument list. If ADC or impersonation is configured, confirm the intended
identity separately before proceeding.

```yaml
# Fragment of the selected user's exec block
command: gke-gcloud-auth-plugin
args:
  - --account
  - <gcloud-account-email>
```

Verify the identity the cluster sees for each context. Stop if it differs from the expected
principal or cannot be verified. The active gcloud account alone cannot establish that identity.

```sh
kubectl --kubeconfig "$HOME/.kube/config" --context "$context" --namespace "$namespace" \
  auth whoami -o jsonpath='{.status.userInfo.username}'
```

## Verify before impact

Before apply, deploy, delete, exec, or other state-changing work, verify with the same explicit
selections used for the operation:

```sh
aws --profile <aws-profile> sts get-caller-identity
gcloud --configuration <gcloud-configuration> config list
kubectl --kubeconfig "$HOME/.kube/config" --context <context> config get-contexts <context>
```

Stop when the target is ambiguous, a command would resolve through unqualified default/current
state, or a child tool would use another profile or context. Never inspect, print, copy, or include
credential contents. In the final report, name the non-secret profile, configuration, context, and
target used, plus any verification skipped.
