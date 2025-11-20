# simple-web/templates/_helpers.tpl
{{- define "simple-web.name" -}}
{{- .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "simple-web.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "simple-web.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
