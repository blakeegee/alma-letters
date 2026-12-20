<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:template name="salutation">

</xsl:template>
	<xsl:template name="lastFooter">
		<table cellspacing="0" cellpadding="5" border="0" width="100%">
			<tr>
				<td>
					<!--<xsl:if test="notification_data/phys_item_display/owning_library_details/postal_code = '99164-5610'">-->
					<xsl:value-of select="user_address_list/user_address/city"/>
					<strong>The WSU Libraries' goal is to provide excellent customer service. Let us know how we are doing by responding to this short survey: <a href="https://libraries.wsu.edu/access_services_survey">https://libraries.wsu.edu/access_services_survey</a>.</strong>
					<!--</xsl:if>-->
				</td>
			</tr>
		</table>
		<br/>
		<table>
			<xsl:attribute name="style">
				<xsl:call-template name="footerTableStyleCss"/>
				<!-- style.xsl -->
			</xsl:attribute>
			<tr>
				<xsl:for-each select="notification_data/organization_unit">
					<xsl:attribute name="style">
						<xsl:call-template name="listStyleCss"/>
						<!-- style.xsl -->
					</xsl:attribute>
					<td align="center">Access Services | <a href="https://libraries.wsu.edu/access-services" style="color: #fff">Contact Us</a> | <a href="https://libraries.wsu.edu/my-accounts" style="color: #fff">My Library Accounts</a>
					</td>
				</xsl:for-each>
			</tr>
		</table>
	</xsl:template>
	<xsl:template name="contactUs">
		<table align="left">
			<tr>
				<td align="left">
					<a>
						<xsl:attribute name="href">
                          @@email_contact_us@@
                        </xsl:attribute>
						@@contact_us@@
					</a>
				</td>
			</tr>
		</table>
	</xsl:template>
	<xsl:template name="myAccount">
		<table align="right">
			<tr>
				<td align="right">
					<a>
						<xsl:attribute name="href">
                          @@email_my_account@@
                        </xsl:attribute>
						@@my_account@@
					</a>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>
