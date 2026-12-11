{{/*
The k8s provider of the cluster, eks or aks. Any other value fails the render.
*/}}
{{- define "exabot-k8s.provider" -}}
{{- $provider := .Values.exabotK8s.provider | default "eks" -}}
{{- if not (has $provider (list "eks" "aks")) -}}
{{- fail (printf "exabotK8s.provider must be eks or aks, not %q." $provider) -}}
{{- end -}}
{{- $provider -}}
{{- end -}}

{{/*
The AWS region of the queue: exabotK8s.env.awsRegion, or else the region in exabotK8s.env.queueUrl.
*/}}
{{- define "exabot-k8s.awsRegion" -}}
{{- $region := .Values.exabotK8s.env.awsRegion -}}
{{- if not $region -}}
{{- $region = regexReplaceAll "^https://sqs\\.([a-z0-9-]+)\\.amazonaws\\.com/.*$" .Values.exabotK8s.env.queueUrl "${1}" -}}
{{- if eq $region .Values.exabotK8s.env.queueUrl -}}
{{- fail "exabotK8s.env.awsRegion is required when exabotK8s.env.queueUrl is not https://sqs.<region>.amazonaws.com/..." -}}
{{- end -}}
{{- end -}}
{{- $region -}}
{{- end -}}
