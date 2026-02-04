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
  
  <template match="/es:entityStoreData/es:entity[@type='AggregateMessageCounter']"/>
  <template match="/es:entityStoreData/es:entity[@type='CounterDestination']"/>
  <template match="/es:entityStoreData/es:entity[@type='CounterThreshold']"/>
  <template match="/es:entityStoreData/es:entity[@type='CounterThresholdGroup']"/>
  <template match="/es:entityStoreData/es:entity[@type='CSVFileMessageCounterDestination']"/>
  <template match="/es:entityStoreData/es:entity[@type='DatabaseMessageCounter']"/>
  <template match="/es:entityStoreData/es:entity[@type='DatabaseMessageCounterDestination']"/>
  <template match="/es:entityStoreData/es:entity[@type='DatabaseMessageCounterSource']"/>
  <template match="/es:entityStoreData/es:entity[@type='MessageCounter']"/>
  <template match="/es:entityStoreData/es:entity[@type='MessageCounterGroup']"/>
  <template match="/es:entityStoreData/es:entity[@type='MessageCountSource']"/>
  <template match="/es:entityStoreData/es:entity[@type='ServerMessageCounter']"/>
  
  <template match="/es:entityStoreData/es:entityType[@name='AggregateMessageCounter']"/>
  <template match="/es:entityStoreData/es:entityType[@name='CounterDestination']"/>
  <template match="/es:entityStoreData/es:entityType[@name='CounterThreshold']"/>
  <template match="/es:entityStoreData/es:entityType[@name='CounterThresholdGroup']"/>
  <template match="/es:entityStoreData/es:entityType[@name='DatabaseMessageCounter']"/>
  <template match="/es:entityStoreData/es:entityType[@name='CSVFileMessageCounterDestination']"/>
  <template match="/es:entityStoreData/es:entityType[@name='DatabaseMessageCounterDestination']"/>
  <template match="/es:entityStoreData/es:entityType[@name='DatabaseMessageCounterSource']"/>
  <template match="/es:entityStoreData/es:entityType[@name='MessageCounter']"/>
  <template match="/es:entityStoreData/es:entityType[@name='MessageCounterGroup']"/>
  <template match="/es:entityStoreData/es:entityType[@name='MessageCountSource']"/>
  <template match="/es:entityStoreData/es:entityType[@name='ServerMessageCounter']"/>
</stylesheet>