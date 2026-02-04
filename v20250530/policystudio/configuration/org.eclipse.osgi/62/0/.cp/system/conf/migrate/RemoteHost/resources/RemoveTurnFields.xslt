<?xml version="1.0" ?>
<stylesheet
    xmlns="http://www.w3.org/1999/XSL/Transform" version="1.0"
    xmlns:es="http://www.vordel.com/2005/06/24/entityStore">

    <template match="@*|node()|comment()|processing-instruction()">
      <copy>
        <apply-templates select="@*|node()"/>
      </copy>
    </template>

    <template match="es:entity[@type='RemoteHost']/es:fval[@name='turnMode']"/>
    <template match="es:entity[@type='RemoteHost']/es:fval[@name='turnProtocol']"/>
    <template match="es:entity[@type='RemoteHost']/es:fval[@name='aliasHost']"/>
    <template match="es:entity[@type='RemoteHost']/es:fval[@name='aliasPort']"/>
    <template match="es:entity[@type='RemoteHost']/es:fval[@name='caCerts']"/>
    <template match="es:entity[@type='RemoteHost']/es:fval[@name='sslUsers']"/>
    <template match="es:entityType[@name='RemoteHost']/es:field[@name='turnMode']"/>
    <template match="es:entityType[@name='RemoteHost']/es:field[@name='turnProtocol']"/>
    <template match="es:entityType[@name='RemoteHost']/es:field[@name='aliasHost']"/>
    <template match="es:entityType[@name='RemoteHost']/es:field[@name='aliasPort']"/>
    <template match="es:entityType[@name='RemoteHost']/es:field[@name='caCerts']"/>
    <template match="es:entityType[@name='RemoteHost']/es:field[@name='sslUsers']"/>
    
</stylesheet>

