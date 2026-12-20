<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:template name="generalStyle">
		<style>
		body {@@language_related_body_css@@ background-color:#fff}
		.messageArea {margin-top:20px}
		.listing td {border-bottom: 1px solid #eee}
		.listing tr:hover td {background-color:#eee}
		.listing th {background-color:#f5f5f5 }
		h1 {font-size: 1.3rem;}
		h2 {font-size: 1.2rem;}
		h3 {font-size: 1.1rem;}
		h4 {font-size: 1.0rem;}
		h5 {font-size: .9rem;}
		h6 {font-size: .8rem;}
		</style>
	</xsl:template>
	<xsl:template name="bodyStyleCss">
	font-family: "Lucida Sans", "Lucida Grande", "Lucida Sans Unicode", sans-serif; color:#333; margin:0; padding:0em; font-size:90% 
	</xsl:template>
	<xsl:template name="listStyleCss">
	list-style: none; margin:0 0 0 0em; padding:0
	</xsl:template>
	<xsl:template name="mainTableStyleCss">
	width:100%; text-align:left
	</xsl:template>
	<xsl:template name="headerLogoStyleCss">
	background-color:#ffffff;  width:100%;
	</xsl:template>
	<xsl:template name="headerTableStyleCss">
	background-color:#e9e9e9;  width:100%; text-shadow:1px 1px 1px #fff;
	</xsl:template>
	<xsl:template name="footerTableStyleCss">
	background-color:#444;  width:100%; text-shadow:1px 1px 1px #333; color:#fff; margin-top:1em;  font-weight:700; line-height:2em; font-size:125%;
	</xsl:template>
</xsl:stylesheet>
