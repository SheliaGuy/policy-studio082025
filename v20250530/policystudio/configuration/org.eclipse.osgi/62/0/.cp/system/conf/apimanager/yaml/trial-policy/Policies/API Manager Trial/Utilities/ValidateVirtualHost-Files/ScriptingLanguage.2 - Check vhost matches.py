def invoke(msg): 
	orgVHostMatches = msg.get("org.vhost.matches")
	return True if orgVHostMatches == None or orgVHostMatches.size() == 0 else False
