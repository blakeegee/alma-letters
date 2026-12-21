<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:template name="salutation">

</xsl:template>
	<xsl:template name="lastFooter">
		<!--<xsl:if test="notification_data/phys_item_display/owning_library_details/postal_code = '99164-5610'">-->
		<p style="margin:20 0 10px 0;">
			<strong>The WSU Libraries' goal is to provide excellent customer service. Let us know how we are doing by responding to this short survey: <a href="https://libraries.wsu.edu/access_services_survey">https://libraries.wsu.edu/access_services_survey</a>.</strong>
		</p>
		<!--</xsl:if>-->
		<!-- Dark footer bar -->
		<div>
			<xsl:attribute name="style">
				<xsl:call-template name="footerTableStyleCss"/>
				<!-- style.xsl -->
			</xsl:attribute>
			<xsl:for-each select="notification_data/organization_unit">
				<div style="text-align:center; padding:5px;">Access Services | <a href="https://libraries.wsu.edu/access-services" style="color: #fff">Contact Us</a> | <a href="https://libraries.wsu.edu/my-accounts" style="color: #fff">My Library Accounts</a>
				</div>
			</xsl:for-each>
		</div>
	</xsl:template>
	<xsl:template name="contactUs">
		<div style="text-align:left;">
			<a href="@@email_contact_us@@">@@contact_us@@</a>
		</div>
	</xsl:template>
	<xsl:template name="myAccount">
		<div style="text-align:right;">
			<a href="@@email_my_account@@">@@my_account@@</a>
		</div>
	</xsl:template>
</xsl:stylesheet>
