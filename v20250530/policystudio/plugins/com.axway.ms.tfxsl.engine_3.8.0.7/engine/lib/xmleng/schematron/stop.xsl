<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:svrl="http://purl.oclc.org/dsdl/svrl">
	<xsl:output method="text" indent="yes" encoding="UTF-8"/>
	<xsl:param name="errorstop" select="'0'"/>
	<!-- 
	Das Script benutzt als Basis den Output der Schematron-Pruefung. Das ist ggf. zu beruecksichtigen, 
	falls vorher ein besser lesbarer Report erzeugt werden soll. Ein aufbereiteter Report
	kann hier nicht verwendet werden. 
	Im Falle eines Nichtabbruchs wird eine XML-datei als Ziel erzeugt, 
	die lediglich die Protokollmeldung nochmals enthaelt. 
	Im Falle eines Abbruchs wird keine Zieldatei erzeugt.
	-->
	<!-- 
	
	-->
	<xsl:template match="/">
		<!-- Handhabung der eventuell möglichen Zustände -->
		<xsl:choose>
			<xsl:when test="//svrl:failed-assert[not(starts-with(svrl:diagnostic-reference/@diagnostic,'warning')) or not(svrl:diagnostic-reference/@diagnostic)]">
				<!-- ERROR = MELDUNG + ggf. ABBRUCH -->
				<xsl:call-template name="message">
					<xsl:with-param name="text" select="'Schematron Validation: File contains errors'"/>
					<xsl:with-param name="errorstop" select="$errorstop"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:when test="//svrl:failed-assert[starts-with(svrl:diagnostic-reference/@diagnostic,'warning')]">
				<!-- WARNING = MELDUNG + kein ABBRUCH -->
				<xsl:call-template name="message">
					<xsl:with-param name="text" select="'Schematron Validation: File contains warnings'"/>
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<!-- Keine Fehler gefunden -->
				<xsl:call-template name="message">
					<xsl:with-param name="text" select="'Schematron Validation: No errors or warnings found'"/>
				</xsl:call-template>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- 
	
	-->
	<xsl:template name="message">
		<xsl:param name="text"/>
		<xsl:param name="errorstop" select="'0'"/>
		<!-- Meldung für das protfile -->
		<xsl:message select="$text"/>

		<xsl:if test="$errorstop='1'">
			<!-- Abbruch, wenn errorstop=1 -->
			<xsl:message terminate="yes" select="'Execution terminated!'"/>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>