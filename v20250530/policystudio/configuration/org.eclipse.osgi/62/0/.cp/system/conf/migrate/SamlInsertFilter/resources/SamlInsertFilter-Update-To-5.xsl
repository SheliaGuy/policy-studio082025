<?xml version="1.0" ?>
<stylesheet xmlns="http://www.w3.org/1999/XSL/Transform" version="1.0" xmlns:es="http://www.vordel.com/2005/06/24/entityStore">
  <template match="comment()|processing-instruction()"><copy /></template>
  <template match="@*|node()"><copy><apply-templates select="@*|node()" /></copy></template>

  <!-- Remove itemsToSign -->
  <template match="/es:entityStoreData/es:entityType[@name='SamlInsertFilter']/es:field[@name='itemsToSign']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthNInsertFilter']/es:fval[@name='itemsToSign']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAttributeInsertFilter']/es:fval[@name='itemsToSign']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthZInsertFilter']/es:fval[@name='itemsToSign']"/>
  
  <!-- Remove sigLocation -->
  <template match="/es:entityStoreData/es:entityType[@name='SamlInsertFilter']/es:field[@name='sigLocation']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthNInsertFilter']/es:fval[@name='sigLocation']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAttributeInsertFilter']/es:fval[@name='sigLocation']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthZInsertFilter']/es:fval[@name='sigLocation']"/>
  
  <!-- Remove signingCert -->
  <template match="/es:entityStoreData/es:entityType[@name='SamlInsertFilter']/es:field[@name='signingCert']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthNInsertFilter']/es:fval[@name='signingCert']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAttributeInsertFilter']/es:fval[@name='signingCert']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthZInsertFilter']/es:fval[@name='signingCert']"/>
  
  <!-- Remove subjectConfirmationXPath -->
  <template match="/es:entityStoreData/es:entityType[@name='SamlInsertFilter']/es:field[@name='subjectConfirmationXPath']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthNInsertFilter']/es:fval[@name='subjectConfirmationXPath']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAttributeInsertFilter']/es:fval[@name='subjectConfirmationXPath']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthZInsertFilter']/es:fval[@name='subjectConfirmationXPath']"/>
  
  <!-- Remove subjectConfirmationAdditionalItemsToSign -->
  <template match="/es:entityStoreData/es:entityType[@name='SamlInsertFilter']/es:field[@name='subjectConfirmationAdditionalItemsToSign']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthNInsertFilter']/es:fval[@name='subjectConfirmationAdditionalItemsToSign']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAttributeInsertFilter']/es:fval[@name='subjectConfirmationAdditionalItemsToSign']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthZInsertFilter']/es:fval[@name='subjectConfirmationAdditionalItemsToSign']"/>
  
  <!-- Remove subjectConfirmationEnvSig -->
  <template match="/es:entityStoreData/es:entityType[@name='SamlInsertFilter']/es:field[@name='subjectConfirmationEnvSig']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthNInsertFilter']/es:fval[@name='subjectConfirmationEnvSig']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAttributeInsertFilter']/es:fval[@name='subjectConfirmationEnvSig']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthZInsertFilter']/es:fval[@name='subjectConfirmationEnvSig']"/>
  
  <!-- Remove specifyInclusiveNamespaces -->
  <template match="/es:entityStoreData/es:entityType[@name='SamlInsertFilter']/es:field[@name='specifyInclusiveNamespaces']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthNInsertFilter']/es:fval[@name='specifyInclusiveNamespaces']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAttributeInsertFilter']/es:fval[@name='specifyInclusiveNamespaces']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthZInsertFilter']/es:fval[@name='specifyInclusiveNamespaces']"/>
  
  <!-- Remove subjectConfirmationKeyInfo -->
  <template match="/es:entityStoreData/es:entityType[@name='SamlInsertFilter']/es:field[@name='subjectConfirmationKeyInfo']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthNInsertFilter']/es:fval[@name='subjectConfirmationKeyInfo']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAttributeInsertFilter']/es:fval[@name='subjectConfirmationKeyInfo']"/>
  <template match="/es:entityStoreData/es:entity[@type='SamlAuthZInsertFilter']/es:fval[@name='subjectConfirmationKeyInfo']"/>
</stylesheet>