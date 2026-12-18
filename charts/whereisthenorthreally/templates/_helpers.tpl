{{/*
Expand the name of the chart.
*/}}
{{- define "whereisthenorthreally.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "whereisthenorthreally.fullname" -}}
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
{{- define "whereisthenorthreally.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "whereisthenorthreally.labels" -}}
helm.sh/chart: {{ include "whereisthenorthreally.chart" . }}
{{ include "whereisthenorthreally.selectorLabels" . }}
{{ include "whereisthenorthreally.partOfLabel" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "whereisthenorthreally.selectorLabels" -}}
app.kubernetes.io/name: {{ include "whereisthenorthreally.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
The app this belongs to, for coven's alerts (see docs/deploying-apps.md in omelette-gay/coven). Not a selector label, as
a Deployment's selector can't change
*/}}
{{- define "whereisthenorthreally.partOf" -}}
whereisthenorthreally
{{- end }}

{{- define "whereisthenorthreally.partOfLabel" -}}
app.kubernetes.io/part-of: {{ include "whereisthenorthreally.partOf" . }}
{{- end }}
