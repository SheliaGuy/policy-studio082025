<?xml version="1.0" ?>
<stylesheet xmlns="http://www.w3.org/1999/XSL/Transform" version="1.0" xmlns:es="http://www.vordel.com/2005/06/24/entityStore">
  <template match="comment()|processing-instruction()"><copy /></template>
  <template match="@*|node()"><copy><apply-templates select="@*|node()" /></copy></template>

<!-- Remove wsVersion -->
<template match="/es:entityStoreData/es:entityType[@name='WsUsernameInsertFilter']/es:field[@name='wsVersion']"/>
<template match="/es:entityStoreData/es:entity[@type='WsUsernameInsertFilter']/es:fval[@name='wsVersion']"/>

<!-- Remove specifyInclusiveNamespaces -->
<template match="/es:entityStoreData/es:entityType[@name='WsUsernameInsertFilter']/es:field[@name='specifyInclusiveNamespaces']"/>
<template match="/es:entityStoreData/es:entity[@type='WsUsernameInsertFilter']/es:fval[@name='specifyInclusiveNamespaces']"/>

<!-- Remove itemsToSign -->
<template match="/es:entityStoreData/es:entityType[@name='WsUsernameInsertFilter']/es:field[@name='itemsToSign']"/>
<template match="/es:entityStoreData/es:entity[@type='WsUsernameInsertFilter']/es:fval[@name='itemsToSign']"/>

<!-- Remove signingCert -->
<template match="/es:entityStoreData/es:entityType[@name='WsUsernameInsertFilter']/es:field[@name='signingCert']"/>
<template match="/es:entityStoreData/es:entity[@type='WsUsernameInsertFilter']/es:fval[@name='signingCert']"/>
    
</stylesheet>