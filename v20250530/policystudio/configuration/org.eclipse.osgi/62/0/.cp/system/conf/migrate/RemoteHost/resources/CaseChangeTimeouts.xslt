<?xml version="1.0" ?>
<stylesheet
    xmlns="http://www.w3.org/1999/XSL/Transform" version="1.0"
    xmlns:es="http://www.vordel.com/2005/06/24/entityStore">

    <template match="@*|node()|comment()|processing-instruction()">
      <copy>
        <apply-templates select="@*|node()"/>
      </copy>
    </template>

    <template match="es:entity[@type='RemoteHost']/es:fval/@name[.='activeTimeout']">
        <attribute name="name">activetimeout</attribute>
    </template>

    <template match="es:entity[@type='RemoteHost']/es:fval/@name[.='idleTimeout']">
        <attribute name="name">idletimeout</attribute>
    </template>


    <template match="es:entityType[@name='RemoteHost']/es:field/@name[.='activeTimeout']">
        <attribute name="name">activetimeout</attribute>
    </template>

    <template match="es:entityType[@name='RemoteHost']/es:field/@name[.='idleTimeout']">
        <attribute name="name">idletimeout</attribute>
    </template>

</stylesheet>

