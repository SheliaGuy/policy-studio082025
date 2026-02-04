from org.codehaus.jettison.json import JSONObject, JSONTokener

def invoke(msg):
	b = msg.get("content.body")
	destAttr = msg.get("destination.attr")
	try:
		msg.put(destAttr, JSONObject(JSONTokener(b.getJSON().toString())))
	except:
		return False
	return True
