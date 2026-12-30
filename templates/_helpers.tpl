{{/*
apiVersion of VSHNRedis
*/}}
{{- define "vshnopenwebui.redis.group" }}
{{- print "v0.vshnredis.helmetica-bundles.io" }}
{{- end }}

{{/*
Prefix for secret.
Needs .Release.Name
*/}}
{{- define "vshnopenwebui.redis.secretprefix" }}
    {{- printf "%s-redis-secret" .Release.Name }}
{{- end }}

{{/*
Secret name of redis.
Needs .Release.Name
*/}}
{{- define "vshnopenwebui.redis.targetSecret" -}}
    {{ $hashPart := print (include "vshnopenwebui.redis.group" .) "/Redis" | sha256sum | substr 0 8 }}
    {{- print (include "vshnopenwebui.redis.secretprefix" .) "-" $hashPart }}
{{- end }}
