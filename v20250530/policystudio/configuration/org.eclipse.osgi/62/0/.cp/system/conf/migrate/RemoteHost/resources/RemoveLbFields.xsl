<?xml version="1.0" ?>
<stylesheet xmlns="http://www.w3.org/1999/XSL/Transform" version="1.0" xmlns:es="http://www.vordel.com/2005/06/24/entityStore">
  <template match="comment()|processing-instruction()">
    <copy />
  </template>
  <template match="@*|node()">
    <copy>
      <apply-templates select="@*|node()"/>
    </copy>
  </template>
  
  <template match="/es:entityStoreData/es:entityType[@name='RemoteHost']/es:field[@name='enableLoadBalancing']"/>
  <template match="/es:entityStoreData/es:entityType[@name='RemoteHost']/es:componentType[@name='AddressRank']"/>
  <template match="/es:entityStoreData/es:entity[@type='RemoteHost']/es:fval[@name='enableLoadBalancing']"/>
  <template match="/es:entityStoreData/es:entity[@type='AddressRank']"/>
    
</stylesheet>

