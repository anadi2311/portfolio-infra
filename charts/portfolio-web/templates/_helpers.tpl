{{- define "portfolio-web.name" -}}
{{- .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "portfolio-web.labels" -}}
app.kubernetes.io/name: {{ include "portfolio-web.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end -}}

{{- define "portfolio-web.selectorLabels" -}}
app.kubernetes.io/name: {{ include "portfolio-web.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
