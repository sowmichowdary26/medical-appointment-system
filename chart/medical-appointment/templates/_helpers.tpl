{{- /*
Common template helpers
*/ -}}
{{- define "med.fullname" -}}
{{- printf "%s-%s" .Release.Name .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
