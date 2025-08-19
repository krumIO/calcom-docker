{{/*
Expand the name of the chart.
*/}}
{{- define "calcom.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "calcom.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "calcom.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "calcom.labels" -}}
helm.sh/chart: {{ include "calcom.chart" . }}
{{ include "calcom.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "calcom.selectorLabels" -}}
app.kubernetes.io/name: {{ include "calcom.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "calcom.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "calcom.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}


{{- define "calcom.postgresql.databaseUrl" }}
{{- $secretName := printf "%s-%s" .Release.Name "postgresql" -}}
{{- $secret := lookup "v1" "Secret" $.Release.Namespace $secretName -}}
{{- if $secret -}}
  {{- $password := "" -}}
  {{- if hasKey $secret.data "postgres-password" -}}
      {{- $password = index $secret.data "postgresql-password" | b64dec -}}
  {{- end -}}
  {{- $username := "postgres" -}}
  {{- if hasKey $secret.data "username" -}}
      {{- $username = $secret.data.username | b64dec -}}
  {{- end -}}
  {{- $database := "postgres" -}}
  {{- if hasKey $secret.data "database" -}}
      {{- $database = $secret.data.database | b64dec -}}
  {{- end -}}
  {{- $host := include "postgresql.v1.primary.fullname" -}}
  {{- $port := "5432" -}}
  {{- if hasKey $secret.data "port" -}}
      {{- $port = $secret.data.port | b64dec -}}
  {{- end -}}
  {{- printf "postgresql://%s:%s@%s:%s/%s" $username $password $host $port $database -}}
{{- else -}}
  {{- fail "PostgreSQL secret not found. Ensure the Bitnami PostgreSQL chart is deployed and its secret exists." -}}
{{- end -}}
{{- end -}}
