<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:template name="toWhomIsConcerned">
		<!-- Only output the line when there is a name to show, so it never adds an empty gap -->
		<xsl:if test="normalize-space(first_name) or normalize-space(last_name)">
			<p style="margin:0 0 10px 0;">
				<xsl:value-of select="first_name"/>&#160;<xsl:value-of select="last_name"/>
			</p>
		</xsl:if>
	</xsl:template>
</xsl:stylesheet>
