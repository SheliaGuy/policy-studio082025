<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0" 
  xmlns:es="http://www.vordel.com/2005/06/24/entityStore">
  <xsl:template match="comment()|processing-instruction()"><xsl:copy /></xsl:template>
  <xsl:template match="@*|node()"><xsl:copy><xsl:apply-templates select="@*|node()" /></xsl:copy></xsl:template>

  <!-- Add field to entityType -->
  <xsl:template match="/es:entityStoreData/es:entityType[@name='WsUsernameTokenFilter']">
    <xsl:copy>
      <xsl:apply-templates select="@*|node()"/>
      <field xmlns="http://www.vordel.com/2005/06/24/entityStore" name="nonceRequired" type="boolean" cardinality="1" default="1"/>
    </xsl:copy>
  </xsl:template>
  
  <!-- Add field with non-default value to instances -->
  <xsl:template match="/es:entityStoreData/es:entity[@type='WsUsernameTokenFilter']">
    <xsl:copy>
      <xsl:apply-templates select="@*|node()"/>
      <fval xmlns="http://www.vordel.com/2005/06/24/entityStore" name="nonceRequired"><value>0</value></fval> 
    </xsl:copy>  
  </xsl:template>

</xsl:stylesheet>

