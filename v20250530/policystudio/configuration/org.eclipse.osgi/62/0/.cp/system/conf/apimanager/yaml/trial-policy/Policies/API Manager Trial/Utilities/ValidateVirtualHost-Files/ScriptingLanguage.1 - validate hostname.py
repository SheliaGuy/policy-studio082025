from java.util.regex import Pattern, Matcher

def invoke(msg):
	REGEXP_DOMAIN_LABEL = "(?:[\\da-zA-Z](?:[-\\da-zA-Z]{0,61}[\\da-zA-Z])?)"
	REGEXP_DOMAIN_NAME = "(?:[a-zA-Z](?:[-\\da-zA-Z]{0,6}[\\da-zA-Z])?)"
	REGEXP_PORT = "(\\:\\d+)?"
	REGEXP_HOST_NAME = "((?:" + REGEXP_DOMAIN_LABEL + "\\.)+" + REGEXP_DOMAIN_NAME + "\\.?)"
	REGEXP_HOST = REGEXP_HOST_NAME + "|localhost|^[^-][a-zA-Z0-9_-]*"
	vhost = msg.get("org.vhost")

	pattern = Pattern.compile(REGEXP_HOST)
	matcher = pattern.matcher(vhost)

	return True if matcher.matches() else False
