from com.vordel.trace import Trace
from org.apache.commons.lang import StringUtils
from java.lang import Integer

def invoke(msg):
	error = ""
	body = msg.get("request.params.body")
	debug = False if not body.has("debug") else body.get("debug")
	orgName = None if not body.has("orgName") else body.get("orgName")
	orgAdminName = None if not body.has("orgAdminName") else body.get("orgAdminName")
	orgAdminEmail = None if not body.has("orgAdminEmail") else body.get("orgAdminEmail")
	orgVHostPrefix = None if not body.has("orgVHostPrefix") else body.get("orgVHostPrefix")
	isTrial = None if not body.has("isTrial") else body.get("isTrial")
	trialDuration = None if not body.has("trialDuration") else body.get("trialDuration")

	# Trim inputs, except password, which could potentially have leading/trailing spaces
	orgName = StringUtils.trim(orgName)
	orgAdminName = StringUtils.trim(orgAdminName)
	orgAdminEmail = StringUtils.trim(orgAdminEmail)
	orgVHostPrefix = StringUtils.trim(orgVHostPrefix)

	if debug:
		Trace.debug("orgName = %s" % orgName)
		Trace.debug("orgAdminName = %s" % orgAdminName)
		Trace.debug("orgVHostPrefix = %s" % orgVHostPrefix)
		Trace.debug("isTrial = %s" % isTrial)
		Trace.debug("trialDuration = %s" % trialDuration)

	if orgName is None or len(orgName) == 0:
		error = "Organization name not specified"
	elif orgAdminName is None or len(orgAdminName) == 0:
		error = "Organization administrator name not specified"
	elif orgAdminEmail is None or len(orgAdminEmail) == 0:
		error = "Organization administrator email not specified"
	elif orgVHostPrefix is None or len(orgVHostPrefix) == 0:
		error = "Organization virtual host prefix not specified"
	elif isTrial is None:
		error = "Trial flag must be specified"
	elif trialDuration is None:
		trialDuration = 30
	elif trialDuration < 1 or trialDuration > Integer.MAX_VALUE:
		error = "Invalid trial duration"

	errorOccurred = len(error) > 0

	if errorOccurred:
		msg.put("stage.error", error)
		return False
	else:
		msg.put("org.name", orgName)
		msg.put("org.trialDuration", trialDuration)
		msg.put("org.vhostPrefix", orgVHostPrefix)
		msg.put("orgAdmin.name", orgAdminName)
		msg.put("orgAdmin.email", orgAdminEmail)

	return True