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
  <!-- Remove includeSymmetricKeyInMessage -->
  <template match="/es:entityStoreData/es:entityType[@name='EncryptionRecipient']/es:field[@name='includeSymmetricKeyInMessage']"></template>
  <template match="/es:entityStoreData/es:entity[@type='EncryptionRecipient']/es:fval[@name='includeSymmetricKeyInMessage']"></template>
  <!-- Remove symmetricKeyEmbedMethod -->
  <template match="/es:entityStoreData/es:entityType[@name='EncryptionRecipient']/es:field[@name='symmetricKeyEmbedMethod']"></template>
  <template match="/es:entityStoreData/es:entity[@type='EncryptionRecipient']/es:fval[@name='symmetricKeyEmbedMethod']"></template>
  <!-- Remove component KeyInfoFormat for the EncryptionRecipient -->
  <template match="/es:entityStoreData/es:entity[@type='KeyInfoFormat'][key[@type='EncryptionRecipients']]"></template>
  <template match="/es:entityStoreData/es:entityType[@name='EncryptionRecipient']/es:componentType[@name='KeyInfoFormat']"></template>
</stylesheet>