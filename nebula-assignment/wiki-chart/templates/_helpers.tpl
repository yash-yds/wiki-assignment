{{- define "wiki-chart.name" -}}
{{ .Chart.Name }}
{{- end }}

{{- define "wiki-chart.fullname" -}}
{{ include "wiki-chart.name" . }}-{{ .Release.Name }}
{{- end }}

{{- define "wiki-chart.labels" -}}
app.kubernetes.io/name: {{ include "wiki-chart.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
