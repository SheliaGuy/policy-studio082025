<?xml version="1.0" ?>
<stylesheet xmlns="http://www.w3.org/1999/XSL/Transform" xmlns:es="http://www.vordel.com/2005/06/24/entityStore" version="1.0">
  <template match="comment()|processing-instruction()">
    <copy />
  </template>
  <template match="@*|node()">
    <copy>
      <apply-templates select="@*|node()"/>
    </copy>
  </template>
  <template match="/es:entityStoreData/es:entityType[@name='MaximumNumberMsgsFilter']/es:field[@name='timePeriodMillis']"></template>
  <template match="/es:entityStoreData/es:entity[@type='MaximumNumberMsgsFilter']/es:fval[@name='timePeriodMillis']"></template>
  <template match="/es:entityStoreData/es:entityType[@name='MaximumNumberMsgsFilter']/es:field[@name='trackPerClient']"></template>
  <template match="/es:entityStoreData/es:entity[@type='MaximumNumberMsgsFilter']/es:fval[@name='trackPerClient']"></template>
  <template match="/es:entityStoreData/es:entityType[@name='MaximumNumberMsgsFilter']/es:field[@name='trackAttribute']"></template>
  <template match="/es:entityStoreData/es:entity[@type='MaximumNumberMsgsFilter']/es:fval[@name='trackAttribute']"></template>
</stylesheet>

