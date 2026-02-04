<?xml version="1.0" ?>
<stylesheet xmlns="http://www.w3.org/1999/XSL/Transform" version="1.0" xmlns:es="http://www.vordel.com/2005/06/24/entityStore">
  <template match="comment()|processing-instruction()"><copy /></template>
  <template match="@*|node()"><copy><apply-templates select="@*|node()" /></copy></template>

  <!-- Removing type VerifySignatureFilter -->
  <template match="/es:entityStoreData/es:entityType[@name='VerifySignatureFilter']"/>
  <!-- Removing entity of type VerifySignatureXPathFilter -->
  <template match="/es:entityStoreData/es:entityType[@name='VerifySignatureXPathFilter']"/>
  
  <!-- Remove other filters that may extend from this base class too.
       These filters have their own upgrade steps which perform the following steps.
       However we cannot control the order in which filters are upgraded,
       so we repeat these steps here so that this upgrade step can happen 
       in isolation.
  -->
       
  <template match="/es:entityStoreData/es:entityType[@name='WsVerifySignatureFilter']" />
  <template match="/es:entityStoreData/es:entity[@type='WsVerifySignatureFilter']" />
  
  <template match="/es:entityStoreData/es:entityType[@name='AuthnVerifySignatureFilter']" />
  <template match="/es:entityStoreData/es:entity[@type='AuthnVerifySignatureFilter']" />
  
  <template match="/es:entityStoreData/es:entityType[@name='SamlAuthNVerifySignatureFilter']" />
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthNVerifySignatureFilter']" />
  
  <template match="/es:entityStoreData/es:entityType[@name='SamlAuthZVerifySignatureFilter']" />
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthZVerifySignatureFilter']" />
  
  <template match="/es:entityStoreData/es:entityType[@name='SamlVerifySignatureFilter']" />
  
  <template match="/es:entityStoreData/es:entityType[@name='SamlPdpResponseVerifySignatureFilter']" />
  <template match="/es:entityStoreData/es:entity[@type='SamlPdpResponseVerifySignatureFilter']" />

</stylesheet>