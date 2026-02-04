<?xml version="1.0" ?>
<stylesheet xmlns="http://www.w3.org/1999/XSL/Transform" version="1.0" xmlns:es="http://www.vordel.com/2005/06/24/entityStore">
  <template match="comment()|processing-instruction()"><copy/></template>
  <template match="@*|node()"><copy><apply-templates select="@*|node()"/></copy></template>
  <template match="/es:entityStoreData/es:entityType[@name='McAfeeVirusCheck']/es:field[@name='signatureDetection']"></template>
  <template match="/es:entityStoreData/es:entity[@type='McAfeeVirusCheck']/es:fval[@name='signatureDetection']"></template>
</stylesheet>