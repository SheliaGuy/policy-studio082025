<?xml version="1.0" ?>

<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:es="http://www.vordel.com/2005/06/24/entityStore"
    xmlns="http://www.vordel.com/2005/06/24/entityStore">

    <xsl:output method="xml" version="1.0" encoding="utf-8" cdata-section-elements="es:realizedTypes"
        omit-xml-declaration="yes" />

    <!-- STYLESHEET PARAMETERS -->

    <!-- Identifies the entity whose configuration value is to be edited, e.g. 'PortalConfiguration'. -->
    <xsl:param name="entity_type" />

    <!-- Identifies the fval within the entity, e.g. 'adminName'. -->
    <xsl:param name="fval_name" />

    <!-- The configuration value to add or update the existing one with. -->
    <xsl:param name="fval_value" />

    <!-- TEMPLATES -->

    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()" />
        </xsl:copy>
    </xsl:template>

    <!-- Either 'Template 1' or 'Template 2' matches. -->

    <!-- Template 1. Edit an existing value. -->
    <xsl:template match="//es:entity[@type = $entity_type]/es:fval[@name = $fval_name]/es:value">
        <xsl:copy>
            <xsl:apply-templates select="@*" />
            <xsl:value-of select="$fval_value" />
        </xsl:copy>
    </xsl:template>

    <!-- Template 2. Insert a new value. -->
    <xsl:template match="//es:entity[@type = $entity_type and not(es:fval[@name = $fval_name])]">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()" />
            <xsl:text>&#009;</xsl:text>
            <xsl:element name="fval">
                <xsl:attribute name="name"><xsl:value-of select="$fval_name" /></xsl:attribute>
                <xsl:element name="value">
                    <xsl:value-of select="$fval_value" />
                </xsl:element>
            </xsl:element>
        </xsl:copy>
    </xsl:template>
</xsl:stylesheet>