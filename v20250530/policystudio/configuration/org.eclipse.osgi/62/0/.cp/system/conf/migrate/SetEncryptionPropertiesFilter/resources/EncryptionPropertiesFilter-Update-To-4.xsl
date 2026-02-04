<?xml version="1.0" ?>
<stylesheet xmlns="http://www.w3.org/1999/XSL/Transform" version="1.0" xmlns:es="http://www.vordel.com/2005/06/24/entityStore">
  <template match="comment()|processing-instruction()"><copy /></template>
  <template match="@*|node()"><copy><apply-templates select="@*|node()" /></copy></template>
  <template match="/es:entityStoreData/es:entityType[@name='SetEncryptionPropertiesFilter']/es:field[@name='usePreviousSymmetricKey']"/>
  <template match="/es:entityStoreData/es:entity[@type='SetEncryptionPropertiesFilter']/es:fval[@name='usePreviousSymmetricKey']"/>
  <template match="/es:entityStoreData/es:entityType[@name='SetEncryptionPropertiesFilter']/es:field[@name='encryptNodeType']"/>
  <template match="/es:entityStoreData/es:entity[@type='SetEncryptionPropertiesFilter']/es:fval[@name='encryptNodeType']"/>
  <template match="/es:entityStoreData/es:entityType[@name='SetEncryptionPropertiesFilter']/es:field[@name='overideEncTypeNodeName']"/>
  <template match="/es:entityStoreData/es:entity[@type='SetEncryptionPropertiesFilter']/es:fval[@name='overideEncTypeNodeName']"/>
  <template match="/es:entityStoreData/es:entityType[@name='SetEncryptionPropertiesFilter']/es:field[@name='overideEncTypeNodeNamespace']"/>
  <template match="/es:entityStoreData/es:entity[@type='SetEncryptionPropertiesFilter']/es:fval[@name='overideEncTypeNodeNamespace']"/>
  <template match="/es:entityStoreData/es:entityType[@name='SetEncryptionPropertiesFilter']/es:field[@name='overideEncryptNodeType']"/>
  <template match="/es:entityStoreData/es:entity[@type='SetEncryptionPropertiesFilter']/es:fval[@name='overideEncryptNodeType']"/>
</stylesheet>


